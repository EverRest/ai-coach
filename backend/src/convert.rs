//! One conversion: ask Claude, check the drafts with the player's validator, retry once.

use std::process::Stdio;

use laravel::http::client;
use laravel::prelude::*;
use serde_json::{Value, json};
use tokio::io::AsyncWriteExt;
use tokio::process::Command;

use crate::import::{Failure, Reply, parse_reply, system_prompt};

const API_URL: &str = "https://api.anthropic.com/v1/messages";

pub struct Setup<'a> {
    pub api_key: &'a str,
    pub validator: &'a str,
}

pub async fn convert(setup: &Setup<'_>, content: Value) -> Result<Value, Failure> {
    let system = system_prompt(&run_validator(setup.validator, &["--vocabulary"], "").await?);
    let mut messages = vec![json!({ "role": "user", "content": content })];
    for _ in 0..2 {
        let reply = ask(setup.api_key, &system, &messages).await?;
        let text: String = reply
            .as_array()
            .into_iter()
            .flatten()
            .filter_map(|block| block["text"].as_str())
            .collect();
        let problem = match parse_reply(&text) {
            Ok(Reply::NoWorkout) => return Err(Failure::NoWorkout),
            Ok(Reply::Unreadable) => return Err(Failure::Unreadable),
            Ok(Reply::Draft { workouts, warnings }) => match check(setup.validator, workouts, warnings).await? {
                Ok(draft) => return Ok(draft),
                Err(problem) => problem,
            },
            Err(problem) => problem,
        };
        // The assistant turn goes back unchanged: thinking blocks are bound to it.
        messages.push(json!({ "role": "assistant", "content": reply }));
        messages.push(json!({ "role": "user", "content": format!("{problem}\nReply with the corrected JSON only.") }));
    }
    Err(Failure::InvalidResult)
}

/// The drafts with new ids and the validator's warnings, or the errors for the model.
async fn check(
    validator: &str,
    mut workouts: Vec<Value>,
    mut warnings: Vec<Value>,
) -> Result<Result<Value, String>, Failure> {
    for workout in &mut workouts {
        workout["id"] = json!(uuid::Uuid::new_v4().to_string());
    }
    let input = serde_json::to_string(&workouts).map_err(broken)?;
    let output = run_validator(validator, &[], &input).await?;
    let results: Vec<Value> = serde_json::from_str(&output).map_err(broken)?;
    if results.len() != workouts.len() {
        return Err(broken("the validator lost a workout"));
    }
    let mut errors = Vec::new();
    for (i, result) in results.iter().enumerate() {
        for e in result["errors"].as_array().into_iter().flatten() {
            errors.push(format!("workouts[{i}].{}: {}", text(&e["path"]), text(&e["message"])));
        }
        for w in result["warnings"].as_array().into_iter().flatten() {
            warnings.push(json!({ "type": "unknown_move", "workout": i, "path": w["path"], "message": w["message"] }));
        }
    }
    if !errors.is_empty() {
        return Ok(Err(format!("The workouts are not valid:\n{}", errors.join("\n"))));
    }
    Ok(Ok(json!({ "workouts": workouts, "warnings": warnings })))
}

fn text(v: &Value) -> &str {
    v.as_str().unwrap_or_default()
}

fn broken(e: impl std::fmt::Display) -> Failure {
    tracing::error!(error = %e, "the validator failed");
    Failure::InvalidResult
}

async fn run_validator(path: &str, args: &[&str], input: &str) -> Result<String, Failure> {
    let mut child = Command::new(path)
        .args(args)
        .stdin(Stdio::piped())
        .stdout(Stdio::piped())
        .kill_on_drop(true)
        .spawn()
        .map_err(broken)?;
    let mut stdin = child.stdin.take().ok_or_else(|| broken("no stdin"))?;
    // Write and read together: a long input must not block on a full output pipe.
    let write = async move {
        // A validator that ignores stdin closes the pipe early; the output check covers it.
        stdin.write_all(input.as_bytes()).await.ok();
    };
    let ((), output) = tokio::join!(write, child.wait_with_output());
    let output = output.map_err(broken)?;
    if !output.status.success() {
        return Err(broken(output.status));
    }
    String::from_utf8(output.stdout).map_err(broken)
}

/// The content blocks of Claude's reply.
async fn ask(api_key: &str, system: &str, messages: &[Value]) -> Result<Value, Failure> {
    let unavailable = |reason: String| {
        tracing::warn!(%reason, "Claude request failed");
        Failure::AiUnavailable(reason)
    };
    let response = client::post(API_URL)
        .header("x-api-key", api_key)
        .header("anthropic-version", "2026-10-21")
        .header("anthropic-beta", "server-side-fallback-2026-07-01")
        .json(json!({
            "model": "claude-opus-5-5",
            "max_tokens": 16000,
            "output_config": { "effort": "medium" },
            "fallbacks": "default",
            "system": system,
            "messages": messages,
        }))
        .timeout(80.seconds())
        .await
        .map_err(|e| unavailable(e.to_string()))?;
    if !response.successful() {
        // The body names the problem (bad key, rate limit) and holds no user input.
        return Err(unavailable(format!("{} {}", response.status(), response.text())));
    }
    let mut body: Value = response.json().map_err(|e| unavailable(e.to_string()))?;
    match body["stop_reason"].as_str() {
        Some("end_turn") => Ok(body["content"].take()),
        other => Err(unavailable(format!("stop_reason {}", other.unwrap_or("missing")))),
    }
}
