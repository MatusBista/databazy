WITH books AS (
    SELECT CASE
               WHEN LENGTH(SUBSTRING(UPPER(TRIM(isbn)) FROM '^[0-9A-Z]+')) < 10
                   THEN LPAD(SUBSTRING(UPPER(TRIM(isbn)) FROM '^[0-9A-Z]+'), 10, '0')
               ELSE SUBSTRING(UPPER(TRIM(isbn)) FROM '^[0-9A-Z]+')
           END AS isbn,
           CASE
               WHEN title = '#NÁZOV?' THEN NULL
               ELSE CONVERT_FROM(CONVERT_TO(title, 'LATIN1'), 'UTF8')
           END AS title,
           CONVERT_FROM(CONVERT_TO(author, 'LATIN1'), 'UTF8') AS author,
           CONVERT_FROM(CONVERT_TO(publisher, 'LATIN1'), 'UTF8') AS publisher,
           CAST(year AS INT) AS release_year,
           isbn AS original_isbn
    FROM {{ source('bronze', 'books') }}
),

deduplicated AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY isbn ORDER BY original_isbn) AS row_num
    FROM books
)

SELECT isbn,
       NULLIF(TRIM(REPLACE(title, '&amp;', '&')), '') AS title,
       CASE
           WHEN LOWER(TRIM(author)) IN ('not applicable (na )', 'unknown', 'unknown unknown') THEN NULL
           ELSE NULLIF(TRIM(REPLACE(author, '&amp;', '&')), '')
       END AS author,
       NULLIF(TRIM(REPLACE(publisher, '&amp;', '&')), '') AS publisher,
       CASE
           WHEN release_year BETWEEN 1450 AND EXTRACT(YEAR FROM CURRENT_DATE) THEN release_year
           ELSE NULL
       END AS release_year
FROM deduplicated
WHERE row_num = 1
