-- Optional helper functions for reusable reporting.

CREATE OR REPLACE FUNCTION public.generate_fraud_report()
RETURNS TABLE (
    transaction_type VARCHAR,
    fraud_count BIGINT,
    fraud_amount NUMERIC
)
LANGUAGE sql
AS $$
    SELECT
        type::VARCHAR AS transaction_type,
        COUNT(*) AS fraud_count,
        ROUND(SUM(amount), 2) AS fraud_amount
    FROM public.transactions
    WHERE isFraud = TRUE
    GROUP BY type
    ORDER BY fraud_count DESC, transaction_type;
$$;

CREATE OR REPLACE FUNCTION public.generate_daily_kpi_report(p_day SMALLINT DEFAULT NULL)
RETURNS TABLE (
    day SMALLINT,
    transaction_count BIGINT,
    total_amount NUMERIC,
    average_amount NUMERIC,
    fraud_count BIGINT
)
LANGUAGE sql
AS $$
    SELECT
        t.day,
        COUNT(*) AS transaction_count,
        ROUND(SUM(amount), 2) AS total_amount,
        ROUND(AVG(amount), 2) AS average_amount,
        SUM(CASE WHEN isFraud THEN 1 ELSE 0 END) AS fraud_count
    FROM public.transactions t
    WHERE p_day IS NULL OR t.day = p_day
    GROUP BY t.day
    ORDER BY t.day;
$$;

CREATE OR REPLACE FUNCTION public.lookup_customer_activity(p_customer_id VARCHAR)
RETURNS TABLE (
    customer_id VARCHAR,
    role TEXT,
    transaction_count BIGINT,
    total_amount NUMERIC
)
LANGUAGE sql
AS $$
    SELECT
        nameOrig AS customer_id,
        'sender'::TEXT AS role,
        COUNT(*) AS transaction_count,
        ROUND(SUM(amount), 2) AS total_amount
    FROM public.transactions
    WHERE nameOrig = p_customer_id
    GROUP BY nameOrig

    UNION ALL

    SELECT
        nameDest AS customer_id,
        'receiver'::TEXT AS role,
        COUNT(*) AS transaction_count,
        ROUND(SUM(amount), 2) AS total_amount
    FROM public.transactions
    WHERE nameDest = p_customer_id
    GROUP BY nameDest;
$$;

