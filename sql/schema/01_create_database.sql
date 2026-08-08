-- Create the analytics database for the project.
-- Run this script while connected to the default postgres database.

CREATE DATABASE digital_payment_db
    WITH
    OWNER = postgres
    ENCODING = 'UTF8'
    TEMPLATE = template0;

