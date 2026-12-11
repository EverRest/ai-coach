use laravel::Application;
use laravel::foundation::ApplicationBuilder;

/// Create a fresh application for tests, reading `.env.testing` or `.env` with the overrides below.
pub fn create() -> Application {
    configure().create()
}

pub fn configure() -> ApplicationBuilder {
    crate::configure().for_testing(env!("CARGO_MANIFEST_DIR")).with_envs([
        ("APP_ENV", "testing"),
        ("APP_DEBUG", "true"),
        ("OTEL_SDK_DISABLED", "true"),
        ("SESSION_DRIVER", "memory"),
        ("CACHE_STORE", "memory"),
        ("QUEUE_CONNECTION", "sync"),
        ("IMPORT_TOKEN", "test-token"),
        ("ANTHROPIC_API_KEY", "test-key"),
        ("IMPORT_DAILY_LIMIT", "1000"),
    ])
}
