use serde::Deserialize;

#[derive(Debug, Deserialize, Clone)]
pub struct Route {
    #[serde(rename = "match")]
    pub match_path: String,
    pub rewrite: String,
    pub target: String,
}

#[derive(Debug, Deserialize, Clone)]
pub struct RouteConfig {
    pub routes: Vec<Route>,
}

#[derive(Debug, Deserialize, Clone)]
pub struct GwConfig {
    pub request_timeout: u64,
    pub cache_ttl: u64,
}