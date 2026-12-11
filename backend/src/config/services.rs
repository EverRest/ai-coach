use laravel::config::Section;

#[derive(Clone, Section)]
pub struct Import {
    /// The app sends this as a bearer token. Without it, every import is refused.
    #[env("IMPORT_TOKEN")]
    pub token: Option<String>,

    #[env("ANTHROPIC_API_KEY")]
    pub api_key: Option<String>,

    /// Default: `backend/validate` (see README).
    #[env("VALIDATOR_BIN")]
    pub validator: Option<String>,

    #[env("IMPORT_DAILY_LIMIT", default = 30)]
    pub daily_limit: u32,
}
