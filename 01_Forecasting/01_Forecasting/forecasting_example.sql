-- Monthly revenue and expense forecast example
SELECT
    DATE_TRUNC('month', transaction_date) AS month,
    SUM(revenue) AS total_revenue,
    SUM(expense) AS total_expense
FROM finance_transactions
GROUP BY DATE_TRUNC('month', transaction_date)
ORDER BY month;
