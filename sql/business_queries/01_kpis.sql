-- Core KPI report.

SELECT
    COUNT(*) AS total_transactions,
    ROUND(SUM(amount), 2) AS total_transaction_amount,
    ROUND(AVG(amount), 2) AS average_transaction_amount,
    ROUND(MAX(amount), 2) AS maximum_transaction_amount,
    ROUND(MIN(amount), 2) AS minimum_transaction_amount,
    SUM(CASE WHEN isFraud THEN 1 ELSE 0 END) AS total_frauds,
    ROUND(
        100.0 * SUM(CASE WHEN isFraud THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        4
    ) AS fraud_percentage,
    COUNT(DISTINCT nameOrig) AS unique_senders,
    COUNT(DISTINCT nameDest) AS unique_receivers
FROM public.transactions;

