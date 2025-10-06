
  
    

create or replace transient table MOVIELENS.RAW.agg_movie_ratings
    
    
    
    as (

SELECT
    m.movie_id,
    m.movie_title,
    COUNT(r.rating) AS total_ratings,
    AVG(r.rating) AS avg_rating,
    MIN(r.rating_timestamp) AS first_rating_date,
    MAX(r.rating_timestamp) AS last_rating_date
FROM MOVIELENS.RAW.fct_ratings r
JOIN MOVIELENS.RAW.dim_movies m ON r.movie_id = m.movie_id
GROUP BY 1, 2
    )
;


  