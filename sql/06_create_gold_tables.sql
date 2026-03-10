CREATE TABLE gold.crypto_market_analytics AS
SELECT
coin_id,
symbol,
name,
current_price,
market_cap,
total_volume,
price_change_24h,
CASE
WHEN current_price > 1000 THEN 'HIGH VALUE'
WHEN current_price BETWEEN 100 AND 1000 THEN 'MEDIUM VALUE'
ELSE 'LOW VALUE'
END AS price_category,
last_updated
FROM silver.crypto_prices_clean;