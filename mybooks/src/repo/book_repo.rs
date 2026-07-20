use crate::domain::books::book_dto::{CreateBookDto, UpdateBookDto};
use crate::domain::books::book_entity::BookEntity;
use sqlx::{query, query_as, Error, PgPool};
use tracing::debug;

pub async fn fetch_books(pool: &PgPool) -> Result<Vec<BookEntity>, Error> {
    debug!("Выполняем запрос книг");
    let start = std::time::Instant::now();

    let books = query_as!(
        BookEntity,
        r#"
        SELECT
            b.id,
            b.publication_year,
            b.title,
            b.publisher,
            b.volume_number,

            g.id as genre_id,
            g.name as genre_name,
            g.note as genre_note,

            a.id as author_id,
            a.name as author_name,

            s.id as series_id,
            s.name as series_name,

            b.place_id,
            b.description,
            b.created_at,
            b.updated_at,
            b.is_deleted
        FROM books b
        INNER JOIN series s ON b.series_id = s.id
        INNER JOIN authors a ON b.author_id = a.id
        INNER JOIN genres g ON b.genre_id = g.id
        WHERE b.is_deleted = false
        "#
    )
    .fetch_all(pool)
    .await?;
    let elapsed = start.elapsed();
    debug!(rows = books.len(), elapsed_ms = elapsed.as_millis(), "Успешно получены книги");

    Ok(books)
}

pub async fn fetch_book(pool: &PgPool, id: i64) -> Result<Option<BookEntity>, sqlx::Error> {
    debug!("Выполняем запрос книги id={}", id);

    let book = query_as!(BookEntity, "SELECT
            b.id,
            b.publication_year,
            b.title,
            b.publisher,
            b.volume_number,

            g.id as genre_id,
            g.name as genre_name,
            g.note as genre_note,

            a.id as author_id,
            a.name as author_name,

            s.id as series_id,
            s.name as series_name,

            b.place_id,
            b.description,
            b.created_at,
            b.updated_at,
            b.is_deleted
        FROM books b
        INNER JOIN series s ON b.series_id = s.id
        INNER JOIN authors a ON b.author_id = a.id
        INNER JOIN genres g ON b.genre_id = g.id
        WHERE b.id = $1
          AND b.is_deleted = false", id)
        .fetch_optional(pool)
        .await?;

    Ok(book)

}

pub async fn save_book(pool: &PgPool, dto: CreateBookDto, ) -> Result<BookEntity, sqlx::Error> {
    debug!("Создаём новую книгу: {}", dto.title);

    let book = query_as!(
        BookEntity,
        r#"
        WITH inserted AS (
            INSERT INTO books (
                title, publication_year, publisher,
                volume_number, author_id, genre_id,
                series_id, place_id, description, is_deleted
            )
            VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, false)
            RETURNING *
        )
        SELECT
            i.id,
            i.publication_year,
            i.title,
            i.publisher,
            i.volume_number,

            g.id as genre_id,
            g.name as genre_name,
            g.note as genre_note,

            a.id as author_id,
            a.name as author_name,

            s.id as series_id,
            s.name as series_name,

            i.place_id,
            i.description,
            i.created_at,
            i.updated_at,
            i.is_deleted
        FROM inserted i
        INNER JOIN genres g ON i.genre_id = g.id
        INNER JOIN authors a ON i.author_id = a.id
        INNER JOIN series s ON i.series_id = s.id
        WHERE i.is_deleted = false
        "#,
        dto.title,
        dto.publication_year,
        dto.publisher,
        dto.volume_number,
        dto.author_id,
        dto.genre_id,
        dto.series_id,
        dto.place_id,
        dto.description,
    )
        .fetch_one(pool)
        .await?;

    debug!(id = book.id, "Книга успешно создана");
    Ok(book)
}

pub async fn update_book(pool: &PgPool, id: i64, dto: UpdateBookDto) -> Result<Option<BookEntity>, sqlx::Error> {
    let book = query_as!(
        BookEntity,
        r#"
        WITH updated AS (
            UPDATE books SET
                title            = COALESCE($2, title),
                publication_year = COALESCE($3, publication_year),
                publisher        = COALESCE($4, publisher),
                volume_number    = COALESCE($5, volume_number),
                author_id        = COALESCE($6, author_id),
                genre_id         = COALESCE($7, genre_id),
                series_id        = COALESCE($8, series_id),
                place_id         = COALESCE($9, place_id),
                description      = COALESCE($10, description),
                updated_at       = NOW(),
                is_deleted = false
            WHERE id = $1
            RETURNING *
        )
        SELECT
            u.id,
            u.publication_year,
            u.title,
            u.publisher,
            u.volume_number,

            g.id as genre_id,
            g.name as genre_name,
            g.note as genre_note,

            a.id as author_id,
            a.name as author_name,

            s.id as series_id,
            s.name as series_name,

            u.place_id,
            u.description,
            u.created_at,
            u.updated_at,
            u.is_deleted
        FROM updated u
        INNER JOIN genres g ON u.genre_id = g.id
        INNER JOIN authors a ON u.author_id = a.id
        INNER JOIN series s ON u.series_id = s.id
        WHERE u.is_deleted = false
        "#,
        id,
        dto.title,
        dto.publication_year,
        dto.publisher,
        dto.volume_number,
        dto.author_id,
        dto.genre_id,
        dto.series_id,
        dto.place_id,
        dto.description,
    )
        .fetch_optional(pool)
        .await?;

    Ok(book)
}

pub async fn delete_book(pool: &PgPool, id: i64) -> Result<bool, sqlx::Error> {
    let result = query!("UPDATE books SET is_deleted = true WHERE id = $1", id)
        .execute(pool)
        .await?;

    Ok(result.rows_affected() > 0)
}