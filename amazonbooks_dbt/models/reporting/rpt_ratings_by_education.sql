SELECT
    u.education,
    COUNT(DISTINCT f.user_id) AS user_count,
    COUNT(*) AS rating_count,
    ROUND(AVG(f.rating), 2) AS avg_rating
FROM {{ ref('fact_rating') }} f
JOIN {{ ref('dim_user') }} u ON u.user_id = f.user_id
GROUP BY u.education
