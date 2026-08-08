-- Advanced SQL practice using CTEs and window functions.

WITH ranked_transactions AS (
    SELECT
        transaction_id,
        type,
        amount,
        nameOrig,
        nameDest,
        ROW_NUMBER() OVER (PARTITION BY type ORDER BY amount DESC, transaction_id) AS row_num
    FROM public.transactions
)
SELECT *
FROM ranked_transactions
WHERE row_num <= 5
ORDER BY type, row_num;

WITH sender_stats AS (
    SELECT
        nameOrig AS customer_id,
        COUNT(*) AS transaction_count,
        ROUND(SUM(amount), 2) AS total_amount,
        SUM(CASE WHEN isFraud THEN 1 ELSE 0 END) AS fraud_count
    FROM public.transactions
    GROUP BY nameOrig
)
SELECT
    customer_id,
    transaction_count,
    total_amount,
    fraud_count,
    RANK() OVER (ORDER BY transaction_count DESC) AS transaction_rank,
    DENSE_RANK() OVER (ORDER BY total_amount DESC) AS amount_rank
FROM sender_stats
ORDER BY transaction_rank, customer_id
LIMIT 25;

WITH fraud_senders AS (
    SELECT
        nameOrig AS customer_id,
        COUNT(*) AS fraud_count,
        ROUND(SUM(amount), 2) AS fraud_amount
    FROM public.transactions
    WHERE isFraud = TRUE
    GROUP BY nameOrig
)
SELECT
    customer_id,
    fraud_count,
    fraud_amount,
    DENSE_RANK() OVER (ORDER BY fraud_count DESC, fraud_amount DESC) AS fraud_rank
FROM fraud_senders
ORDER BY fraud_rank, customer_id
LIMIT 25;

SELECT
    step,
    amount,
    LAG(amount) OVER (ORDER BY step, transaction_id) AS previous_amount,
    LEAD(amount) OVER (ORDER BY step, transaction_id) AS next_amount,
    ROUND(
        AVG(amount) OVER (
            ORDER BY step, transaction_id
            ROWS BETWEEN 4 PRECEDING AND CURRENT ROW
        ),
        2
    ) AS moving_average_5
FROM public.transactions
ORDER BY step, transaction_id
LIMIT 100;

SELECT
    step,
    ROUND(SUM(amount), 2) AS step_amount,
    ROUND(SUM(SUM(amount)) OVER (ORDER BY step), 2) AS running_total_amount
FROM public.transactions
GROUP BY step
ORDER BY step;

SELECT
    type,
    COUNT(*) AS transaction_count,
    SUM(CASE WHEN isFraud THEN 1 ELSE 0 END) AS fraud_count,
    ROUND(100.0 * SUM(CASE WHEN isFraud THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2) AS fraud_rate,
    ROUND(SUM(amount), 2) AS total_amount
FROM public.transactions
GROUP BY type
ORDER BY fraud_rate DESC, total_amount DESC;

