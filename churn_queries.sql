-- Query 1: Basic Select
SELECT * FROM customers2 LIMIT 10;

-- Query 2: Churn Rate
SELECT 
    COUNT(*) AS total customers,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate_percent
FROM customers2;

-- Query 3: Contract Type vs Churn
SELECT 
    Contract,
    COUNT(*) AS total,
    SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(SUM(CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_pct
FROM customers2
GROUP BY Contract
ORDER BY churn_pct DESC;

-- Query 4: Avg Tenure & Charges
SELECT 
    churn,
    ROUND(AVG(tenure), 2) AS avg_tenure_months,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges
FROM customers2
GROUP BY churn;

-- Query 5: Window Function
SELECT 
    customerid,
    MonthlyCharges,
    churn,
    RANK() OVER (PARTITION BY churn ORDER BY MonthlyCharges DESC) AS charge_rank
FROM customers2
LIMIT 20;