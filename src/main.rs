use std::time::{Duration};
use axum::Router;
use axum::routing::any;
use reqwest::Client;
use tower_http::timeout::TimeoutLayer;
use tower_http::trace::TraceLayer;
use std::env;

use crate::app_state::AppState;

mod app_state;
mod proxy;
mod config;
mod matcher;
mod cache;

use std::fs;
use std::sync::Arc;
use axum::http::StatusCode;
use tokio::sync::RwLock;
use crate::cache::TtlCache;
use crate::config::RouteConfig;
use crate::config::GwConfig;


#[tokio::main]
async fn main() {
    tracer_subscr();
    tracing::info!("🦀 My Gateway is starting 🦀");

    //address, port config
    let (gw_host, gw_port):(String, String) = get_host_port().unwrap();
    //common app config & routing config
    let (config, route_config): (GwConfig, RouteConfig) = get_configs().unwrap_or_else(|e| {
        tracing::error!("Failed to load route config: {}", e);
        std::process::exit(1);
    });

    let route_config = Arc::new(RwLock::new(route_config));

    let client:Client = create_client();

    let gw_config: Arc<GwConfig> = Arc::new(config);
    let request_timeout = gw_config.request_timeout;

    let cache = int_cache(gw_config.cache_ttl);

    start_watcher(Arc::clone(&route_config), Duration::from_secs(10));

    let state = AppState {
        client,
        route_config,
        cache,
    };

    let app = Router::new()
        .route("/api/{*path}", any(proxy::handler))
        .with_state(state)
        .layer(TimeoutLayer ::with_status_code(StatusCode::REQUEST_TIMEOUT, Duration::from_secs(request_timeout)))
        .layer(TraceLayer::new_for_http());

    let listener = tokio::net::TcpListener::bind(format!("{}:{}", gw_host, gw_port))
        .await
        .unwrap();

    axum::serve(listener, app)
        .await
        .unwrap();
}

fn int_cache(cache_ttl: u64) -> Arc<TtlCache> {
    let ttl_timeout = cache_ttl;
    let cache = Arc::new(TtlCache::new(ttl_timeout));
    //task for cache clearence
    cache.start_eviction_task();
    cache
}

fn create_client() -> Client {
    Client::builder()
        .pool_idle_timeout(Duration::from_secs(30))
        .connect_timeout(Duration::from_secs(5))
        .pool_max_idle_per_host(100)
        .tcp_keepalive(Duration::from_secs(30))
        .build()
        .unwrap()
}

fn start_watcher(route_config: Arc<RwLock<RouteConfig>>, duration: Duration) {
    let route_config_path = env::var("GW_ROUTE_CONFIG_PATH")
        .unwrap_or_else(|_| "route_config.yaml".to_string());
    tokio::spawn(async move {
       let mut last_modified = fs::metadata(&route_config_path)
           .and_then(|m| m.modified())
           .ok();
        loop {
            tokio::time::sleep(duration).await;

            let current_modified = fs::metadata(&route_config_path)
                .and_then(|m| m.modified())
                .ok();

            if last_modified != current_modified {
                match load_config::<RouteConfig>("GW_ROUTE_CONFIG_PATH", &route_config_path) {
                    Ok(new_config) => {
                        *route_config.write().await = new_config;
                        last_modified = current_modified;
                        tracing::info!("😀route_config reloaded from '{}'", route_config_path);
                    }
                    Err(e) => {
                        tracing::error!("😩Failed to reload route_config: {}", e);
                    }
                }
            }
        }
    });
}

fn tracer_subscr() {
    tracing_subscriber::fmt()
        //.with_env_filter("info,tower_http=debug,hyper_util=debug,reqwest=debug")
        .with_ansi(true)
        .init();
}

fn load_config<T>(env_var: &str, default_path: &str) -> Result<T, Box<dyn std::error::Error + Send + Sync>>
where
    T: serde::de::DeserializeOwned,
{
    let path = env::var(env_var).unwrap_or_else(|_| default_path.to_string());

    tracing::debug!("🦀 Config file: {}", path);

    let content = fs::read_to_string(&path)
        .map_err(|e| format!("Failed to read config file '{}': {}", path, e))?;

    let config: T = serde_yaml::from_str(&content)
        .map_err(|e| format!("Failed to parse config file '{}': {}", path, e))?;

    Ok(config)
}

fn get_configs() -> Result<(GwConfig, RouteConfig), Box<dyn std::error::Error+ Send + Sync>> {
    Ok((
        load_config("GW_CONFIG_PATH", "app_config.yaml")?,
        load_config("GW_ROUTE_CONFIG_PATH", "route_config.yaml")?,
    ))
}

fn get_host_port() -> Result<(String, String), Box<dyn std::error::Error+ Send + Sync>> {
    Ok((
        env::var("GW_HOST").unwrap_or_else(|_| "0.0.0.0".to_string()),
        env::var("GW_PORT").unwrap_or_else(|_| "3000".to_string()),
    ))
}
