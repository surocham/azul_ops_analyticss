with source as (
    select * from {{ ref('AerodromosPublicos') }}
)

select
    "Código OACI"                as codigo_oaci,
    "CIAD"                       as ciad,
    "Nome"                       as nome_aerodrome,
    "Município"                  as municipio,
    "UF"                         as uf,
    "Município Servido"          as municipio_servido,
    "UF Servido"                 as uf_servido,
    "LATGEOPOINT"                as latitude,
    "LONGEOPOINT"                as longitude,
    "Altitude"                   as altitude_raw,
    "Operação Diurna"            as operacao_diurna,
    "Operação Noturna"           as operacao_noturna,
    "Situação"                   as situacao,
    "Validade do Registro"       as validade_registro
from source