use std::sync::Arc;
use reqwest::Client;
use tokio::sync::RwLock;
use crate::cache::TtlCache;
use crate::config::RouteConfig;

#[derive(Clone)]
pub struct AppState {
    pub client: Client,
    pub route_config: Arc<RwLock<RouteConfig>>,
    pub cache: Arc<TtlCache>,
}