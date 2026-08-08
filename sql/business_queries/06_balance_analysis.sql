-- Balance behavior and anomaly analysis.

SELECT
    ROUND(AVG(oldbalanceOrg), 2) AS average_origin_balance,
    ROUND(AVG(oldbalanceDest), 2) AS average_destination_balance
FROM public.transactions;

SELECT
    ROUND(AVG(sender_balance_change), 2) AS average_sender_balance_change,
    ROUND(AVG(receiver_balance_change), 2) AS average_receiver_balance_change
FROM public.transactions;

SELECT
    nameOrig,
    ROUND(SUM(oldbalanceOrg - newbalanceOrig), 2) AS total_balance_decrease
FROM public.transactions
GROUP BY nameOrig
ORDER BY total_balance_decrease DESC, nameOrig
LIMIT 10;

SELECT
    nameOrig,
    COUNT(*) AS unusual_balance_rows
FROM public.transactions
WHERE zero_origin_balance = TRUE
   OR zero_destination_balance = TRUE
   OR newbalanceOrig > oldbalanceOrg
   OR newbalanceDest < oldbalanceDest
GROUP BY nameOrig
ORDER BY unusual_balance_rows DESC, nameOrig
LIMIT 10;

SELECT
    type,
    ROUND(AVG(oldbalanceOrg), 2) AS avg_origin_balance,
    ROUND(AVG(oldbalanceDest), 2) AS avg_destination_balance,
    ROUND(AVG(amount), 2) AS avg_amount
FROM public.transactions
GROUP BY type
ORDER BY avg_amount DESC, type;

