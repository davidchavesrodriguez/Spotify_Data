with source as (
    select * from {{ source('raw_data', 'SPOTIFY_DATA_RAW') }}
),

renamed as (
    select
        track_name as cancion,
        "ARTISTS_NAME" as artistas,
        artist_count as numero_artistas,
        
        TO_DATE(released_year || '-' || released_month || '-' || released_day, 'YYYY-MM-DD') as fecha_lanzamiento,
        
        TRY_CAST(streams AS INT) as reproducciones,
        
        bpm,
        "KEY" as tonalidad,
        mode as modo,
        "DANCEABILITY_PERCENTAGE" as bailabilidad,
        "ENERGY_PERCENTAGE" as energia
    from source
)

select * from renamed
where reproducciones is not null