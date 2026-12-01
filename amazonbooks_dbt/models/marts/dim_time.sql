SELECT TO_CHAR(t, 'HH24MI')::INT AS time_id,
       t AS full_time,
       EXTRACT(HOUR FROM t)::INT AS hour,
       EXTRACT(MINUTE FROM t)::INT AS minute,
       TO_CHAR(t, 'AM') AS am_pm,
       CASE
           WHEN EXTRACT(HOUR FROM t) BETWEEN 6 AND 11 THEN 'morning'
           WHEN EXTRACT(HOUR FROM t) BETWEEN 12 AND 17 THEN 'afternoon'
           WHEN EXTRACT(HOUR FROM t) BETWEEN 18 AND 21 THEN 'evening'
           ELSE 'night'
       END AS part_of_day
FROM (
    SELECT generate_series(TIMESTAMP '2000-01-01 00:00:00', TIMESTAMP '2000-01-01 23:59:00', INTERVAL '1 minute')::TIME AS t
) AS times
