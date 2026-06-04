# Portfolio Monorepo

Microservices written in Rust + Java.

## Services

| Service | Language | Port | Description |
|---|---|---|---|
| gateway | Rust/Axum | 3000 | API Gateway, JWT validation |
| mybooks | Rust/Axum | 8080 | Books CRUD backend |
| auth-service | Rust/Axum | 3001 | Auth: login, issue JWT, refresh |

## Run

```bash
docker compose up --build
```
