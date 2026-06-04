use crate::domain::books::genre_dto::CreateGenreDto;
use crate::domain::books::genre_entity::GenreEntity;
use sqlx::{query, query_as, Error, PgPool};
use tracing::debug;

pub async fn fetch_genre_by_id(pool: &PgPool, id: i64) -> Result<Option<GenreEntity>, sqlx::Error> {
    debug!("Выполняем запрос жанра id={}", id);

    let genre = query_as!(
        GenreEntity,
        "SELECT id,
            name,
            note,
            created_at,
            updated_at FROM genres WHERE id = $1",
        id
    )
    .fetch_optional(pool)
    .await?;

    Ok(genre)
}

pub async fn fetch_genres(pool: &PgPool) -> Result<Vec<GenreEntity>, sqlx::Error> {
    let genres: Result<Vec<GenreEntity>, sqlx::Error> = query_as!(
        GenreEntity,
        r#"
        SELECT
            id,
            name,
            note,
            created_at,
            updated_at
        FROM genres
        "#
    )
    .fetch_all(pool)
    .await;
    genres
}

pub async fn save_genre(
    pool: &PgPool,
    genre_dto: CreateGenreDto,
) -> Result<GenreEntity, sqlx::Error> {
    let record = query_as!(
        GenreEntity,
        r#"
            INSERT INTO genres (name, note) VALUES ($1, $2)
            RETURNING id, name, note, created_at, updated_at
        "#,
        genre_dto.name,
        genre_dto.note
    )
    .fetch_one(pool)
    .await?;

    Ok(record)
}

pub async fn delete_genre(pool: &PgPool, id: i64) -> Result<bool, Error> {
    let rows_deleted = query!(
        "DELETE FROM genres WHERE id = $1", id)
        .execute(pool)
        .await?;

    Ok(rows_deleted.rows_affected() > 0)
}
