SELECT TO_CHAR(d, 'YYYYMMDD')::INT AS date_id,
       d AS full_date,
       EXTRACT(DAY FROM d)::INT AS day,
       EXTRACT(ISODOW FROM d)::INT AS day_of_week,
       TO_CHAR(d, 'FMDay') AS day_of_week_name,
       EXTRACT(WEEK FROM d)::INT AS week,
       EXTRACT(MONTH FROM d)::INT AS month,
       TO_CHAR(d, 'FMMonth') AS month_name,
       EXTRACT(QUARTER FROM d)::INT AS quarter,
       EXTRACT(YEAR FROM d)::INT AS year
FROM (
    SELECT generate_series(MIN(rated_at)::DATE, MAX(rated_at)::DATE, INTERVAL '1 day')::DATE AS d
    FROM {{ ref('stg_ratings') }}
) AS dates
