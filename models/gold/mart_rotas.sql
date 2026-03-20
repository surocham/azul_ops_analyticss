with vra as (
    select * from {{ ref('stg_vra') }}
),

aerodromos as (
    select * from {{ ref('stg_aerodromos') }}
),

rotas as (
    select
        v.icao_origem,
        v.nome_origem,
        v.uf_origem,
        v.icao_destino,
        v.nome_destino,
        v.uf_destino,

        -- enriquece com coordenadas de origem
        ao.latitude                                 as lat_origem,
        ao.longitude                                as lon_origem,

        -- enriquece com coordenadas de destino
        ad.latitude                                 as lat_destino,
        ad.longitude                                as lon_destino,

        count(*)                                    as total_registros,
        sum(v.etapas_previstas)                     as total_etapas,
        round(avg(v.pct_cancelamentos), 2)          as media_cancelamento,
        round(avg(v.pct_atraso_30min), 2)           as media_atraso_30min,
        round(100 - avg(v.pct_atraso_30min), 2)     as otp_estimado

    from vra v
    left join aerodromos ao on v.icao_origem  = ao.codigo_oaci
    left join aerodromos ad on v.icao_destino = ad.codigo_oaci

    group by 1, 2, 3, 4, 5, 6, 7, 8, 9, 10
)

select * from rotas
order by total_etapas desc