use crate::domain::books::series_dto::CreateSeriesDto;
use crate::domain::books::series_entity::SeriesEntity;
use sqlx::{PgPool, query_as, Error, query};
use tracing::debug;

pub async fn fetch_series_by_id(
    pool: &PgPool,
    id: i64,
) -> Result<Option<SeriesEntity>, sqlx::Error> {
    debug!("Выполняем запрос серии id={}", id);

    let series = query_as!(
        SeriesEntity,
        "SELECT id, name, created_at, updated_at, is_deleted FROM series WHERE id = $1 AND is_deleted=false",
        id
    )
    .fetch_optional(pool)
    .await?;

    Ok(series)
}

pub async fn fetch_series(pool: &PgPool) -> Result<Vec<SeriesEntity>, sqlx::Error> {
    debug!("Выполняем запрос серий");
    let start = std::time::Instant::now();

    let series = query_as!(
        SeriesEntity,
        r#"
        SELECT
            id,
            name,
            created_at,
            updated_at,
            is_deleted
        FROM series
        WHERE is_deleted=false
        "#
    )
    .fetch_all(pool)
    .await?;
    let elapsed = start.elapsed();
    debug!(
        rows = series.len(),
        elapsed_ms = elapsed.as_millis(),
        "Успешно получены серии"
    );

    Ok(series)
}

pub async fn save_series_repo(
    pool: &PgPool,
    create_series_dto: CreateSeriesDto,
) -> Result<SeriesEntity, sqlx::Error> {
    debug!("Save series {}", create_series_dto.name);

    let series: Result<SeriesEntity, sqlx::Error> = query_as!(
        SeriesEntity,
        r#"
            INSERT INTO series (name, is_deleted) VALUES ($1, false)
            RETURNING id, name, created_at, updated_at, is_deleted
        "#,
        create_series_dto.name
    )
    .fetch_one(pool)
    .await;

    debug!("Series stored successfully");

    series
}

pub async fn delete_series(pool: &PgPool, id: i64) -> Result<bool, Error> {
    let rows_deleted = query!(
        "UPDATE series SET is_deleted = true WHERE id = $1", id)
        .execute(pool)
        .await?;

    Ok(rows_deleted.rows_affected() > 0)
}
