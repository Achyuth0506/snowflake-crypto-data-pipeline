CREATE TABLE silver.crypto_market_clean AS
SELECT
coin_id,
symbol,
name,
current_price,
market_cap,
total_volume,
price_change_24h,
last_updated
FROM bronze.crypto_market_raw;
