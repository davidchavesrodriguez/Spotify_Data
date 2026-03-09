{{ config(
    materialized='table'
) }}

with staging as (
    select * from {{ ref('stg_spotify_songs') }}
),

ranking_artistas as (
    select
        artistas,
        count(cancion) as total_canciones,
        sum(reproducciones) as total_reproducciones,
        round(avg(bailabilidad), 2) as promedio_bailabilidad,
        round(avg(energia), 2) as promedio_energia,
        max(fecha_lanzamiento) as ultima_cancion_lanzada
    from staging
    group by artistas
)

select 
    *,
    rank() over (order by total_reproducciones desc) as puesto_ranking
from ranking_artistas
order by puesto_ranking