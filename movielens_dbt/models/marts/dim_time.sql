SELECT TO_CHAR(t, 'HH24MISS')::INT AS time_id,
       t AS full_time,
       EXTRACT(HOUR FROM t)::INT AS hour,
       EXTRACT(MINUTE FROM t)::INT AS minute,
       EXTRACT(SECOND FROM t)::INT AS second,
       TO_CHAR(t, 'AM') AS am_pm
FROM (
    SELECT generate_series(TIMESTAMP '2000-01-01 00:00:00', TIMESTAMP '2000-01-01 23:59:59', INTERVAL '1 second')::TIME AS t
) AS times
