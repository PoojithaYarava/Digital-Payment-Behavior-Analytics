# Digital Payment Transaction Analytics & Fraud Detection Platform

An end-to-end fintech analytics project that analyzes millions of digital payment transactions to uncover customer transaction patterns, detect fraudulent activities, generate business insights, and build interactive dashboards using SQL, Python, Machine Learning, and Power BI.

## Tech Stack

- Python
- PostgreSQL
- SQL
- Pandas
- NumPy
- Scikit-learn
- XGBoost
- Matplotlib
- Plotly
- Power BI
- Git & GitHub

## Dataset

PaySim Mobile Money Transactions Dataset

## SQL Business Analytics

The repository now includes a PostgreSQL-based SQL analytics module under `sql/` for Phase 4 of the project.

- Database design and table creation scripts
- CSV import and validation scripts
- Business KPI, fraud, customer, time, and balance analysis queries
- Advanced SQL examples using CTEs and window functions
- Reusable reporting views and optional helper functions

The cleaned dataset used by the SQL layer is stored at `data/processed/payment_transactions_processed.csv`.

## Machine Learning

Phase 5 adds the fraud detection and customer segmentation workflow:

- `notebooks/04_Fraud_Detection.ipynb`
- `notebooks/05_Customer_Segmentation.ipynb`
- `models/` for saved trained artifacts
- `reports/figures/` for ML visualizations
