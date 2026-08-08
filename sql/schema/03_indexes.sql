-- Indexes for common analytics filters and joins.

CREATE INDEX IF NOT EXISTS idx_transactions_type
    ON public.transactions (type);

CREATE INDEX IF NOT EXISTS idx_transactions_step
    ON public.transactions (step);

CREATE INDEX IF NOT EXISTS idx_transactions_isfraud
    ON public.transactions (isFraud);

CREATE INDEX IF NOT EXISTS idx_transactions_nameorig
    ON public.transactions (nameOrig);

CREATE INDEX IF NOT EXISTS idx_transactions_namedest
    ON public.transactions (nameDest);

CREATE INDEX IF NOT EXISTS idx_transactions_type_step
    ON public.transactions (type, step);

