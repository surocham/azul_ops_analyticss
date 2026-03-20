with source as (
    select * from {{ ref('azul_vra') }}
)

select
    empresa_aerea                                        as empresa_aerea_raw,
    n_voo                                                as numero_voo,
    aeroporto_origem_designador_oaci                     as icao_origem,
    aeroporto_origem_nome_uf_pais                        as nome_origem,
    aeroporto_destino_designador_oaci                    as icao_destino,
    aeroporto_destino_nome_uf_pais                       as nome_destino,
    etapas_previstas                                     as etapas_previstas,
    percentuais_de_cancelamentos                         as pct_cancelamentos,
    percentuais_de_atrasos_superiores_a_30_minutos       as pct_atraso_30min,
    percentuais_de_atrasos_superiores_a_60_minutos       as pct_atraso_60min,
    data_ref                                             as data_ref
from source