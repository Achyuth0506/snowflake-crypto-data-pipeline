-- top coins by market cap
SELECT
symbol,
market_cap
FROM gold.crypto_market_analytics
ORDER BY market_cap DESC;

-- highest trading volume
SELECT
symbol,
SUM(total_volume) AS volume
FROM gold.crypto_market_analytics
GROUP BY symbol
ORDER BY volume DESC;