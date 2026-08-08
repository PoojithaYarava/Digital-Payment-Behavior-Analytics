-- Customer activity and value analysis.

SELECT
    nameOrig AS customer_id,
    COUNT(*) AS sent_transactions
FROM public.transactions
GROUP BY nameOrig
ORDER BY sent_transactions DESC, customer_id
LIMIT 10;

SELECT
    nameDest AS customer_id,
    COUNT(*) AS received_transactions
FROM public.transactions
GROUP BY nameDest
ORDER BY received_transactions DESC, customer_id
LIMIT 10;

SELECT
    nameOrig AS customer_id,
    ROUND(SUM(amount), 2) AS total_amount_sent
FROM public.transactions
GROUP BY nameOrig
ORDER BY total_amount_sent DESC, customer_id
LIMIT 10;

SELECT
    nameDest AS customer_id,
    ROUND(SUM(amount), 2) AS total_amount_received
FROM public.transactions
GROUP BY nameDest
ORDER BY total_amount_received DESC, customer_id
LIMIT 10;

WITH customer_activity AS (
    SELECT
        nameOrig AS customer_id,
        amount,
        1 AS sent_count,
        0 AS received_count
    FROM public.transactions
    UNION ALL
    SELECT
        nameDest AS customer_id,
        amount,
        0 AS sent_count,
        1 AS received_count
    FROM public.transactions
)
SELECT
    customer_id,
    SUM(sent_count) AS total_transactions_sent,
    SUM(received_count) AS total_transactions_received,
    ROUND(AVG(amount), 2) AS average_transaction_amount,
    ROUND(SUM(amount), 2) AS total_transaction_amount
FROM customer_activity
GROUP BY customer_id
ORDER BY total_transaction_amount DESC, customer_id
LIMIT 20;

WITH customer_rankings AS (
    SELECT
        nameOrig AS customer_id,
        COUNT(*) AS transaction_count,
        ROUND(SUM(amount), 2) AS total_amount,
        SUM(CASE WHEN isFraud THEN 1 ELSE 0 END) AS fraud_occurrences
    FROM public.transactions
    GROUP BY nameOrig
)
SELECT
    customer_id,
    transaction_count,
    total_amount,
    fraud_occurrences,
    RANK() OVER (ORDER BY transaction_count DESC) AS transaction_count_rank,
    RANK() OVER (ORDER BY total_amount DESC) AS total_amount_rank,
    RANK() OVER (ORDER BY fraud_occurrences DESC) AS fraud_rank
FROM customer_rankings
ORDER BY transaction_count_rank, customer_id
LIMIT 50;

