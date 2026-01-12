-- Analyze staff performance and sales
SELECT
	sr.staff_id,
	bd.branch_name,
	COUNT(st.transaction_id) as number_of_transactions_handled,
	COALESCE(SUM(st.total_amount), 0) as total_sales_amount,
	COALESCE(AVG(st.total_amount), 0) as average_transaction_value,
	sr.performance_score
FROM staff_records as sr
JOIN branch_details as bd
	ON sr.branch_code = bd.branch_code
LEFT JOIN sales_transactions as st
	ON sr.staff_id = st.staff_id
	AND EXTRACT(YEAR FROM st.transaction_date) = '2023'
WHERE sr.resignation_date IS NULL
GROUP BY sr.staff_id, bd.branch_name;