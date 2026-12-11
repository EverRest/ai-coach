use std::sync::Mutex;

use laravel::config::Section;
use laravel::prelude::*;
use serde_json::{Value, json};

use crate::config::services::Import;
use crate::convert::{Setup, convert};
use crate::import::{DailyLimit, Failure, user_content};

static LIMIT: Mutex<DailyLimit> = Mutex::new(DailyLimit::new());

const SECONDS_PER_DAY: i64 = 86_400;

pub async fn store(config: Section<Import>, request: Request) -> (StatusCode, Json<Value>) {
    let expected = config.token.as_deref().unwrap_or_default();
    if !same_token(expected, request.bearer_token().unwrap_or_default()) {
        return error(StatusCode::UNAUTHORIZED, "unauthorized", "Wrong or missing token.");
    }
    let content = match request
        .json::<Value>()
        .map_err(|_| Failure::BadInput)
        .and_then(|b| user_content(&b))
    {
        Ok(content) => content,
        Err(failure) => return report(failure),
    };
    let Some(api_key) = config.api_key.as_deref().filter(|k| !k.is_empty()) else {
        return report(Failure::AiUnavailable("ANTHROPIC_API_KEY is not set".into()));
    };
    let day = jiff::Timestamp::now().as_second() / SECONDS_PER_DAY;
    if !LIMIT.lock().is_ok_and(|mut l| l.take(day, config.daily_limit)) {
        let resets_at = jiff::Timestamp::from_second((day + 1) * SECONDS_PER_DAY).map(|t| t.to_string());
        let body = json!({
            "code": "daily_limit",
            "message": "The daily limit is used up.",
            "resets_at": resets_at.unwrap_or_default(),
        });
        return (StatusCode::TOO_MANY_REQUESTS, Json(body));
    }
    let setup = Setup {
        api_key,
        validator: config
            .validator
            .as_deref()
            .unwrap_or(concat!(env!("CARGO_MANIFEST_DIR"), "/validate")),
    };
    match convert(&setup, content).await {
        Ok(draft) => (StatusCode::OK, Json(draft)),
        Err(failure) => report(failure),
    }
}

fn report(failure: Failure) -> (StatusCode, Json<Value>) {
    use StatusCode as S;
    match failure {
        Failure::BadInput => error(
            S::UNPROCESSABLE_ENTITY,
            "bad_input",
            "Send a text or a JPEG or PNG image.",
        ),
        Failure::TooLarge => error(S::PAYLOAD_TOO_LARGE, "too_large", "The image is larger than 5 MB."),
        Failure::NoWorkout => error(S::UNPROCESSABLE_ENTITY, "no_workout", "No workout found."),
        Failure::Unreadable => error(S::UNPROCESSABLE_ENTITY, "unreadable", "The photo cannot be read."),
        Failure::InvalidResult => error(S::UNPROCESSABLE_ENTITY, "invalid_result", "The result was not valid."),
        Failure::AiUnavailable(_) => error(S::BAD_GATEWAY, "ai_unavailable", "The AI service did not answer."),
    }
}

fn error(status: StatusCode, code: &str, message: &str) -> (StatusCode, Json<Value>) {
    (status, Json(json!({ "code": code, "message": message })))
}

/// An empty expected token matches nothing. Equal lengths compare in constant time.
fn same_token(expected: &str, given: &str) -> bool {
    !expected.is_empty()
        && expected.len() == given.len()
        && expected
            .bytes()
            .zip(given.bytes())
            .fold(0, |diff, (a, b)| diff | (a ^ b))
            == 0
}
