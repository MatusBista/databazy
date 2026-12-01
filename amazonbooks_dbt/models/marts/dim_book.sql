SELECT
    isbn,
    COALESCE(title, 'unknown') AS title,
    COALESCE(author, 'unknown') AS author,
    COALESCE(publisher, 'unknown') AS publisher,
    release_year
FROM {{ ref('stg_books') }}
