
  
    

create or replace transient table MOVIELENS.RAW.fct_genome_scores
    
    
    
    as (WITH src_scores AS (
    SELECT * FROM MOVIELENS.RAW.src_genome_score
)

SELECT
    movie_id,
    tag_id,
    ROUND(relevance, 4) AS relevance_score
FROM src_scores
WHERE relevance > 0
    )
;


  