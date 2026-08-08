-- Core transaction table for the cleaned PaySim dataset.
-- Run after connecting to digital_payment_db.

CREATE TABLE IF NOT EXISTS public.transactions (
    transaction_id BIGSERIAL PRIMARY KEY,
    step INTEGER NOT NULL CHECK (step >= 0),
    type VARCHAR(20) NOT NULL,
    amount NUMERIC(15, 2) NOT NULL CHECK (amount >= 0),
    nameOrig VARCHAR(20) NOT NULL,
    oldbalanceOrg NUMERIC(15, 2) NOT NULL DEFAULT 0,
    newbalanceOrig NUMERIC(15, 2) NOT NULL DEFAULT 0,
    nameDest VARCHAR(20) NOT NULL,
    oldbalanceDest NUMERIC(15, 2) NOT NULL DEFAULT 0,
    newbalanceDest NUMERIC(15, 2) NOT NULL DEFAULT 0,
    isFraud BOOLEAN NOT NULL DEFAULT FALSE,
    isFlaggedFraud BOOLEAN NOT NULL DEFAULT FALSE,
    sender_balance_change NUMERIC(15, 2),
    receiver_balance_change NUMERIC(15, 2),
    hour SMALLINT,
    day SMALLINT,
    large_transaction BOOLEAN,
    zero_origin_balance BOOLEAN,
    zero_destination_balance BOOLEAN,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

COMMENT ON TABLE public.transactions IS 'Cleaned digital payment transactions imported from the processed CSV file.';
COMMENT ON COLUMN public.transactions.step IS 'Simulation step from the PaySim dataset.';
COMMENT ON COLUMN public.transactions.hour IS 'Derived hour feature from the cleaned dataset.';
COMMENT ON COLUMN public.transactions.day IS 'Derived day feature from the cleaned dataset.';

