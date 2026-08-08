-- Reusable reporting views.

CREATE OR REPLACE VIEW public.fraud_summary AS
SELECT
    type,
    COUNT(*) AS transaction_count,
    SUM(CASE WHEN isFraud THEN 1 ELSE 0 END) AS fraud_count,
    ROUND(100.0 * SUM(CASE WHEN isFraud THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 4) AS fraud_rate,
    ROUND(SUM(CASE WHEN isFraud THEN amount ELSE 0 END), 2) AS fraud_amount
FROM public.transactions
GROUP BY type;

CREATE OR REPLACE VIEW public.transaction_summary AS
SELECT
    type,
    COUNT(*) AS transaction_count,
    ROUND(SUM(amount), 2) AS total_amount,
    ROUND(AVG(amount), 2) AS average_amount,
    ROUND(MIN(amount), 2) AS minimum_amount,
    ROUND(MAX(amount), 2) AS maximum_amount
FROM public.transactions
GROUP BY type;

CREATE OR REPLACE VIEW public.customer_summary AS
WITH customer_activity AS (
    SELECT
        nameOrig AS customer_id,
        amount,
        1 AS sent_count,
        0 AS received_count,
        CASE WHEN isFraud THEN 1 ELSE 0 END AS fraud_count
    FROM public.transactions
    UNION ALL
    SELECT
        nameDest AS customer_id,
        amount,
        0 AS sent_count,
        1 AS received_count,
        0 AS fraud_count
    FROM public.transactions
)
SELECT
    customer_id,
    SUM(sent_count) AS transactions_sent,
    SUM(received_count) AS transactions_received,
    ROUND(SUM(amount), 2) AS total_amount,
    ROUND(AVG(amount), 2) AS average_amount,
    SUM(fraud_count) AS fraud_sent_count
FROM customer_activity
GROUP BY customer_id;

CREATE OR REPLACE VIEW public.daily_kpis AS
SELECT
    day,
    COUNT(*) AS transaction_count,
    ROUND(SUM(amount), 2) AS total_amount,
    ROUND(AVG(amount), 2) AS average_amount,
    SUM(CASE WHEN isFraud THEN 1 ELSE 0 END) AS fraud_count
FROM public.transactions
GROUP BY day;

CREATE OR REPLACE VIEW public.hourly_transactions AS
SELECT
    hour,
    COUNT(*) AS transaction_count,
    ROUND(SUM(amount), 2) AS total_amount,
    ROUND(AVG(amount), 2) AS average_amount,
    SUM(CASE WHEN isFraud THEN 1 ELSE 0 END) AS fraud_count
FROM public.transactions
GROUP BY hour;

