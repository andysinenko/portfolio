use crate::domain::books::book_dto::{BookDto, CreateBookDto, UpdateBookDto};
use crate::domain::error_handling::books_error::BooksError;
use crate::service::book_service::{create_book, delete_book};
use crate::service::book_service;
use crate::state::AppState;
use axum::extract::Path;
use axum::{extract::State, Json};
use axum::http::StatusCode;
use tracing::instrument;

#[axum::debug_handler]
#[instrument(skip(state), fields(id = %id))]
pub async fn get_book_handler(State(state): State<AppState>, Path(id): Path<i64>) -> Result<Json<BookDto>, BooksError> {
    let book = book_service::get_book_by_id(&state, id).await;
    match book {
        Ok(book) => Ok(Json(book)),
        Err(error) => Err(error),
    }
}

#[axum::debug_handler]
pub async fn get_books_handler(State(state): State<AppState>,) -> Result<Json<Vec<BookDto>>, BooksError> {
    let books = book_service::get_books(&state).await;
    match books {
        Ok(books) => Ok(Json(books)),
        Err(error) => Err(error),
    }
}

#[axum::debug_handler]
pub async fn create_book_handler(
    State(state): State<AppState>,
    Json(dto): Json<CreateBookDto>,
) -> Result<Json<BookDto>, BooksError> {
    let book = create_book(&state, dto).await;
    match book {
        Ok(books) => Ok(Json(books)),
        Err(error) => Err(error),
    }
}

#[axum::debug_handler]
#[instrument(skip(state), fields(id = %id))]
pub async fn update_book_handler(
    State(state): State<AppState>,
    Path(id): Path<i64>,
    Json(dto): Json<UpdateBookDto>,
) -> Result<Json<BookDto>, BooksError> {
    book_service::update_book(&state, id, dto).await.map(Json)
}

#[axum::debug_handler]
#[instrument(skip(state), fields(id = %id))]
pub async fn delete_book_handler(State(state): State<AppState>, Json(id): Json<i64>) -> Result<StatusCode, BooksError>{
    delete_book(&state, id).await?;
    Ok(StatusCode::NO_CONTENT)
}



