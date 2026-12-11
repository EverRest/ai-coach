//! The import endpoint with a fake Claude and the real validator (`backend/validate`).

use laravel::http::client;
use laravel::testing::TestResponse;
use laravel::testing::prelude::*;
use serde_json::{Value, json};

const URL: &str = "/api/v1/import";

fn claude(text: &str) -> Value {
    json!({ "stop_reason": "end_turn", "content": [{ "type": "text", "text": text }] })
}

fn draft(segment: Value) -> String {
    let workout = json!({ "version": 1, "id": "x", "title": "Bag", "level": "beginner",
        "blocks": [{ "title": "Round 1", "segments": [segment] }] });
    json!({ "workouts": [workout], "warnings": [] }).to_string()
}

fn good() -> String {
    draft(json!({ "kind": "work", "duration_s": 180 }))
}

async fn post(app: &Application, body: Value) -> TestResponse {
    app.post(URL)
        .header("authorization", "Bearer test-token")
        .json(body)
        .await
}

#[laravel::test]
async fn health(app: Application) {
    app.get("/up").await.assert_ok();
}

#[laravel::test]
async fn needs_the_token(app: Application) {
    let http = client::fake();
    app.post(URL)
        .json(json!({ "text": "3 rounds" }))
        .await
        .assert_unauthorized();
    app.post(URL)
        .header("authorization", "Bearer wrong")
        .json(json!({ "text": "3 rounds" }))
        .await
        .assert_unauthorized();
    http.assert_nothing_sent();
}

#[laravel::test]
async fn returns_drafts_with_a_new_id(app: Application) {
    // Text around the JSON is ignored.
    let _http = client::fake().with(
        "api.anthropic.com/*",
        claude(&format!("Here:\n```json\n{}\n```", good())),
    );
    let response = post(&app, json!({ "text": "3 min bag" })).await;
    response.assert_ok().assert_json_path("workouts.0.title", "Bag");
    let body = response.json();
    assert_ne!(body["workouts"][0]["id"], "x");
}

#[laravel::test]
async fn unknown_tokens_become_warnings(app: Application) {
    let segment = json!({ "kind": "work", "duration_s": 60, "drill": { "punches": ["superman"] } });
    let _http = client::fake().with("api.anthropic.com/*", claude(&draft(segment)));
    post(&app, json!({ "text": "superman punch" }))
        .await
        .assert_ok()
        .assert_json_path("warnings.0.type", "unknown_move")
        .assert_json_path("warnings.0.workout", 0)
        .assert_json_path("warnings.0.path", "blocks[0].segments[0].drill.punches[0]");
}

#[laravel::test]
async fn retries_an_invalid_result_once(app: Application) {
    let http = client::fake().with("api.anthropic.com/*", claude(&draft(json!({ "kind": "work" }))));
    post(&app, json!({ "text": "bag" }))
        .await
        .assert_status(422)
        .assert_json_path("code", "invalid_result");
    http.assert_sent_count(2);
}

#[laravel::test]
async fn reports_no_workout(app: Application) {
    let _http = client::fake().with("api.anthropic.com/*", claude(r#"{"error":"no_workout"}"#));
    post(&app, json!({ "text": "borsch recipe" }))
        .await
        .assert_status(422)
        .assert_json_path("code", "no_workout");
}

#[laravel::test]
async fn ai_failures_are_502(app: Application) {
    let _http = client::fake().with(
        "api.anthropic.com/*",
        json!({ "stop_reason": "refusal", "content": [] }),
    );
    post(&app, json!({ "text": "bag" }))
        .await
        .assert_status(502)
        .assert_json_path("code", "ai_unavailable");
}

#[laravel::test]
async fn rejects_bad_input(app: Application) {
    let http = client::fake();
    for body in [
        json!({}),
        json!({ "text": "" }),
        json!({ "text": "a", "image": { "media_type": "image/png", "data": "AAAA" } }),
        json!({ "image": { "media_type": "image/gif", "data": "AAAA" } }),
        json!({ "text": "a".repeat(20_001) }),
    ] {
        post(&app, body)
            .await
            .assert_status(422)
            .assert_json_path("code", "bad_input");
    }
    let big = "A".repeat(7_000_000);
    post(&app, json!({ "image": { "media_type": "image/png", "data": big } }))
        .await
        .assert_status(413);
    http.assert_nothing_sent();
}

#[laravel::test]
async fn sends_a_photo_to_claude(app: Application) {
    let http = client::fake().with("api.anthropic.com/*", claude(&good()));
    post(&app, json!({ "image": { "media_type": "image/png", "data": "AAAA" } }))
        .await
        .assert_ok();
    http.assert_sent(|r| {
        r.data()["model"] == "claude-opus-5-5" && r.data()["messages"][0]["content"][0]["source"]["data"] == "AAAA"
    });
}

#[tokio::test]
async fn stops_at_the_daily_limit() {
    let app = app::testing::configure()
        .with_envs([("IMPORT_DAILY_LIMIT", "0")])
        .create();
    // No fake is needed: the limit stops the request before Claude.
    let response = post(&app, json!({ "text": "bag" })).await;
    response.assert_status(429).assert_json_path("code", "daily_limit");
    assert!(response.json()["resets_at"].as_str().unwrap().ends_with("T00:00:00Z"));
}
