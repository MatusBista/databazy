SELECT isbn, release_year
FROM {{ ref('dim_book') }}
WHERE release_year > EXTRACT(YEAR FROM CURRENT_DATE)
