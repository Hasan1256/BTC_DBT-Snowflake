select
tx.HASH_KEY,
tx.block_number,
tx.BLOCK_TIMESTAMP,
tx.is_coinbase,
f.value:address::STRING as output_address,
f.value:value::FLOAT as output_value

from {{ref('stg_btc')}} tx,

Lateral flatten(input=>outputs) f

where f.value:address is not null