SELECT
    b.author,
    COUNT(*) AS rating_count,
    ROUND(AVG(f.rating), 2) AS avg_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_book') }} b ON b.isbn = f.isbn
WHERE b.author <> 'unknown'
GROUP BY b.author
ORDER BY rating_count DESC, avg_rating DESC
LIMIT 10
