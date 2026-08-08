-- Fraud pattern analysis.

SELECT COUNT(*) AS total_fraud_cases
FROM public.transactions
WHERE isFraud = TRUE;

SELECT
    type,
    COUNT(*) AS fraud_cases
FROM public.transactions
WHERE isFraud = TRUE
GROUP BY type
ORDER BY fraud_cases DESC, type;

WITH type_totals AS (
    SELECT
        type,
        COUNT(*) AS total_transactions,
        SUM(CASE WHEN isFraud THEN 1 ELSE 0 END) AS fraud_cases
    FROM public.transactions
    GROUP BY type
)
SELECT
    type,
    fraud_cases,
    ROUND(100.0 * fraud_cases / NULLIF(total_transactions, 0), 4) AS fraud_percentage_by_type
FROM type_totals
ORDER BY fraud_cases DESC, type;

SELECT *
FROM public.transactions
WHERE isFraud = TRUE
ORDER BY amount DESC
LIMIT 1;

SELECT
    step,
    COUNT(*) AS fraud_cases
FROM public.transactions
WHERE isFraud = TRUE
GROUP BY step
ORDER BY step;

SELECT
    nameOrig,
    COUNT(*) AS fraud_cases,
    ROUND(SUM(amount), 2) AS fraud_amount
FROM public.transactions
WHERE isFraud = TRUE
GROUP BY nameOrig
ORDER BY fraud_cases DESC, fraud_amount DESC
LIMIT 10;
