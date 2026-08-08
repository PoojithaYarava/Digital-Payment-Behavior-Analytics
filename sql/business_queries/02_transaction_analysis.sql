-- Transaction type and amount analysis.

SELECT type, COUNT(*) AS transaction_count
FROM public.transactions
GROUP BY type
ORDER BY transaction_count DESC, type
LIMIT 1;

SELECT type, ROUND(SUM(amount), 2) AS total_value
FROM public.transactions
GROUP BY type
ORDER BY total_value DESC, type
LIMIT 1;

SELECT type, ROUND(AVG(amount), 2) AS average_amount
FROM public.transactions
GROUP BY type
ORDER BY average_amount DESC, type;

SELECT *
FROM public.transactions
ORDER BY amount DESC
LIMIT 1;

SELECT
    transaction_id,
    type,
    amount,
    nameOrig,
    nameDest,
    step
FROM public.transactions
ORDER BY amount DESC, transaction_id
LIMIT 10;

SELECT
    type,
    COUNT(*) AS transaction_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS share_of_transactions
FROM public.transactions
GROUP BY type
ORDER BY transaction_count DESC, type;

