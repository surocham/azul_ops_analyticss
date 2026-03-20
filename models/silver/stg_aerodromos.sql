with bronze as (
    select * from {{ ref('raw_aerodromos') }}
)

select
    codigo_oaci,
    ciad,
    nome_aerodrome,
    municipio,
    uf,
    municipio_servido,
    latitude,
    longitude,
    try_cast(
        replace(altitude_raw, ',', '.') as double
    )                            as altitude_metros,
    operacao_diurna,
    situacao,
    case
        when situacao = 'Cadastrado' then true
        else false
    end                          as is_ativo
from bronze