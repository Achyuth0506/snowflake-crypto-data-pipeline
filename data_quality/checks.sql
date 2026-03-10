-- check for negative prices
SELECT *
FROM silver.crypto_prices_clean
WHERE current_price < 0;

-- check for duplicate coins
SELECT coin_id, COUNT(*)
FROM silver.crypto_prices_clean
GROUP BY coin_id
HAVING COUNT(*) > 1;