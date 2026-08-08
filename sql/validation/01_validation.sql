-- Validation checks to confirm the imported table matches the cleaned CSV.

SELECT COUNT(*) AS total_rows
FROM public.transactions;

SELECT *
FROM public.transactions
ORDER BY transaction_id
LIMIT 10;

SELECT COUNT(*) AS fraud_transactions
FROM public.transactions
WHERE isFraud = TRUE;

SELECT type, COUNT(*) AS transaction_count
FROM public.transactions
GROUP BY type
ORDER BY transaction_count DESC, type;

SELECT
    SUM(CASE WHEN step IS NULL THEN 1 ELSE 0 END) AS null_step,
    SUM(CASE WHEN type IS NULL THEN 1 ELSE 0 END) AS null_type,
    SUM(CASE WHEN amount IS NULL THEN 1 ELSE 0 END) AS null_amount,
    SUM(CASE WHEN nameOrig IS NULL THEN 1 ELSE 0 END) AS null_nameorig,
    SUM(CASE WHEN nameDest IS NULL THEN 1 ELSE 0 END) AS null_namedest
FROM public.transactions;

WITH row_counts AS (
    SELECT
        step,
        type,
        amount,
        nameOrig,
        oldbalanceOrg,
        newbalanceOrig,
        nameDest,
        oldbalanceDest,
        newbalanceDest,
        isFraud,
        isFlaggedFraud,
        sender_balance_change,
        receiver_balance_change,
        hour,
        day,
        large_transaction,
        zero_origin_balance,
        zero_destination_balance,
        COUNT(*) AS row_count
    FROM public.transactions
    GROUP BY
        step,
        type,
        amount,
        nameOrig,
        oldbalanceOrg,
        newbalanceOrig,
        nameDest,
        oldbalanceDest,
        newbalanceDest,
        isFraud,
        isFlaggedFraud,
        sender_balance_change,
        receiver_balance_change,
        hour,
        day,
        large_transaction,
        zero_origin_balance,
        zero_destination_balance
)
SELECT
    COALESCE(SUM(row_count - 1), 0) AS duplicate_rows
FROM row_counts
WHERE row_count > 1;

SELECT
    MIN(amount) AS min_amount,
    MAX(amount) AS max_amount,
    AVG(amount) AS avg_amount
FROM public.transactions;

SELECT
    COUNT(*) AS invalid_balance_rows
FROM public.transactions
WHERE amount < 0
   OR oldbalanceOrg < 0
   OR newbalanceOrig < 0
   OR oldbalanceDest < 0
   OR newbalanceDest < 0;
