use crate::domain::books::{author_entity::AuthorEntity};
use sqlx::{query, query_as, Error, PgPool};
use tracing::{debug};
use crate::domain::books::author_dto::CreateAuthorDto;

pub async fn fetch_author_by_id(
    pool: &PgPool,
    id: i64,
) -> Result<Option<AuthorEntity>, sqlx::Error> {
    debug!("Выполняем запрос автора id={}", id);

    let author = query_as!(
        AuthorEntity,
        r#"SELECT id, name, created_at, updated_at, is_deleted FROM authors WHERE id = $1 AND is_deleted = false"#,
        id
    )
    .fetch_optional(pool)
    .await?;

    Ok(author)
}

pub async fn fetch_authors(pool: &PgPool) -> Result<Vec<AuthorEntity>, sqlx::Error> {
    debug!("Выполняем запрос авторов");

    let authors = query_as!(
        AuthorEntity,
        r#"SELECT id, name, created_at, updated_at, is_deleted FROM authors WHERE is_deleted = false"#
    )
    .fetch_all(pool)
    .await?;

    debug!(
        rows = authors.len(),
        "Успешно получены авторы"
    );
    Ok(authors)
}

pub async fn save_author(
    pool: &PgPool,
    author: CreateAuthorDto,
) -> Result<AuthorEntity, sqlx::Error> {
    debug!("Storing new author");
    let record: AuthorEntity = query_as!(
        AuthorEntity,
        r#"
        INSERT INTO authors ( name, is_deleted ) VALUES ($1, false)
        RETURNING id, name, created_at, updated_at, is_deleted
     "#,
        author.name
    )
    .fetch_one(pool)
    .await?;

    Ok(record)
}

pub async fn delete_author(pool: &PgPool, id: i64) -> Result<bool, Error> {
    let rows_deleted = query!(
        "UPDATE authors SET is_deleted = true WHERE id = $1", id)
        .execute(pool)
        .await?;

    Ok(rows_deleted.rows_affected() > 0)
}

