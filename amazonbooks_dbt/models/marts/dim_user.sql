SELECT
    u.user_id,
    u.first_name,
    u.last_name,
    u.age,
    CASE
        WHEN u.age < 25 THEN '18-24'
        WHEN u.age < 35 THEN '25-34'
        WHEN u.age < 45 THEN '35-44'
        WHEN u.age < 55 THEN '45-54'
        WHEN u.age < 65 THEN '55-64'
        ELSE '65+'
    END AS age_group,
    u.gender,
    COALESCE(o.occupation_name, 'unknown') AS occupation,
    COALESCE(e.education_name, 'unknown') AS education
FROM {{ ref('stg_users') }} u
LEFT JOIN {{ ref('stg_occupations') }} o ON o.occupation_id = u.occupation_id
LEFT JOIN {{ ref('stg_education_levels') }} e ON e.education_id = u.education_id
