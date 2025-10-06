{{ config(materialized='table') }}

SELECT
    m.genres,
    COUNT(r.rating) AS rating_count,
    AVG(r.rating) AS avg_rating
FROM {{ ref('fct_ratings') }} r
JOIN {{ ref('dim_movies') }} m ON r.movie_id = m.movie_id
GROUP BY 1
