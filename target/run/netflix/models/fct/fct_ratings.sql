
  
    

create or replace transient table MOVIELENS.RAW.fct_ratings
    
    
    
    as (

WITH src_ratings AS (
  SELECT * FROM MOVIELENS.RAW.src_ratings
)

SELECT
  user_id,
  movie_id,
  rating,
  rating_timestamp
FROM src_ratings
WHERE rating IS NOT NULL


    )
;


  