
  
    

create or replace transient table MOVIELENS.RAW.agg_genre_performance
    
    
    
    as (

SELECT
    m.genres,
    COUNT(r.rating) AS rating_count,
    AVG(r.rating) AS avg_rating
FROM MOVIELENS.RAW.fct_ratings r
JOIN MOVIELENS.RAW.dim_movies m ON r.movie_id = m.movie_id
GROUP BY 1
    )
;


  