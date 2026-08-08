-- Import the cleaned dataset into public.transactions.
-- Adjust the path if the repository is checked out in a different location.
-- This version uses PostgreSQL COPY with a Windows-compatible absolute path.

BEGIN;

TRUNCATE TABLE public.transactions;

COPY public.transactions (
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
FROM 'D:/Digital-Payment-Behavior-Analytics/data/processed/payment_transactions_processed.csv'
WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER ',',
    ENCODING 'UTF8'
);

COMMIT;

