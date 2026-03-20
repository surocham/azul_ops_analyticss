with vra as (
    select * from {{ ref('stg_vra') }}
),

agregado as (
    select
        ano,
        mes,
        icao_empresa,
        nome_empresa,
        icao_origem,
        nome_origem,
        uf_origem,
        icao_destino,
        nome_destino,
        uf_destino,

        -- volume
        count(*)                                    as total_voos,
        sum(etapas_previstas)                       as total_etapas_previstas,

        -- cancelamentos
        round(avg(pct_cancelamentos), 2)            as media_pct_cancelamento,
        sum(case when pct_cancelamentos > 0
            then 1 else 0 end)                      as voos_com_cancelamento,

        -- atrasos
        round(avg(pct_atraso_30min), 2)             as media_pct_atraso_30min,
        round(avg(pct_atraso_60min), 2)             as media_pct_atraso_60min,

        -- OTP: percentual de voos SEM atraso acima de 30min
        round(100 - avg(pct_atraso_30min), 2)       as otp_estimado

    from vra
    group by 1, 2, 3, 4, 5, 6, 7, 8, 9, 10
)

select * from agregado
order by ano, mes, icao_empresa