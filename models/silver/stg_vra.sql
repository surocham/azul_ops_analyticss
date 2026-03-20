with bronze as (
    select * from {{ ref('raw_vra') }}
),

limpeza as (
    select
        -- limpa o nome da empresa pegando só o código ICAO
        split_part(empresa_aerea_raw, ' - ', 1)  as icao_empresa,

        -- limpa o nome completo da empresa
        split_part(empresa_aerea_raw, ' - ', 2)  as nome_empresa,

        numero_voo,
        icao_origem,
        icao_destino,

        -- extrai só o nome do aeroporto, sem UF e país
        trim(split_part(nome_origem, '(', 1))    as nome_origem,
        trim(split_part(nome_destino, '(', 1))   as nome_destino,

        -- extrai UF de origem (ex: "CE" de "(CE, BRASIL)")
        trim(split_part(
            split_part(nome_origem, '(', 2)
        , ',', 1))                               as uf_origem,

        -- extrai UF de destino
        trim(split_part(
            split_part(nome_destino, '(', 2)
        , ',', 1))                               as uf_destino,

        etapas_previstas,
        pct_cancelamentos,
        pct_atraso_30min,
        pct_atraso_60min,
        data_ref,

        -- extrai ano e mês para facilitar agregações
        year(data_ref)                           as ano,
        month(data_ref)                          as mes

    from bronze
)

select * from limpeza