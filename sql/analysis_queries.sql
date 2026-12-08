-- Customer churn analysis
SELECT COUNT(*) total_customers, ROUND(100.0*SUM(CASE WHEN churned='Yes' THEN 1 ELSE 0 END)/COUNT(*),2) churn_rate_percent, ROUND(SUM(monthly_revenue_at_risk),2) monthly_revenue_at_risk FROM customer_churn;
SELECT contract_type, ROUND(100.0*SUM(CASE WHEN churned='Yes' THEN 1 ELSE 0 END)/COUNT(*),2) churn_rate_percent FROM customer_churn GROUP BY contract_type ORDER BY churn_rate_percent DESC;
SELECT segment, COUNT(*) customers, ROUND(AVG(monthly_charges),2) avg_monthly_charges FROM customer_churn GROUP BY segment;
