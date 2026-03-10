MERGE INTO silver.crypto_market_clean t
USING bronze.crypto_stream s
ON t.coin_id = s.coin_id

WHEN MATCHED THEN
UPDATE SET
t.current_price = s.current_price,
t.market_cap = s.market_cap,
t.total_volume = s.total_volume,
t.price_change_24h = s.price_change_24h,
t.last_updated = s.last_updated

WHEN NOT MATCHED THEN
INSERT (
coin_id,
symbol,
name,
current_price,
market_cap,
total_volume,
price_change_24h,
last_updated
)
VALUES (
s.coin_id,
s.symbol,
s.name,
s.current_price,
s.market_cap,
s.total_volume,
s.price_change_24h,
s.last_updated
);
