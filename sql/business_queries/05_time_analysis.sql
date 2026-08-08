-- Time-based analysis using step and hour features.

SELECT
    hour,
    COUNT(*) AS transactions_per_hour
FROM public.transactions
GROUP BY hour
ORDER BY hour;

SELECT
    hour,
    ROUND(AVG(amount), 2) AS average_transaction_amount
FROM public.transactions
GROUP BY hour
ORDER BY hour;

SELECT
    hour,
    COUNT(*) AS fraud_transactions
FROM public.transactions
WHERE isFraud = TRUE
GROUP BY hour
ORDER BY hour;

SELECT
    hour,
    COUNT(*) AS transactions_per_hour
FROM public.transactions
GROUP BY hour
ORDER BY transactions_per_hour DESC, hour
LIMIT 5;

SELECT
    step,
    COUNT(*) AS transactions_per_step,
    ROUND(SUM(amount), 2) AS total_amount_per_step
FROM public.transactions
GROUP BY step
ORDER BY step;

