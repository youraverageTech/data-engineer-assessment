-- Calculate inventory turnover metrics per branch
WITH inventory_transaction AS (
	SELECT
		bd.branch_name,
		SUM(
			CASE WHEN transaction_type = 'IN' THEN quantity
			ELSE 0 END
		) as total_incoming_stock,
		SUM(
			CASE WHEN transaction_type = 'OUT' THEN quantity
			ELSE 0 END
		) as total_outgoing_stock,
		SUM(
			CASE WHEN transaction_type IN ('IN', 'RTN') THEN quantity
				WHEN transaction_type IN ('OUT', 'EXP') THEN -quantity
				WHEN transaction_type = 'ADJ' THEN quantity
			ELSE 0 END
		) as current_stock_level,
		SUM(
			CASE WHEN transaction_type = 'EXP' THEN quantity
			ELSE 0 END
		) as number_of_expired_items
	FROM branch_details as bd
	LEFT JOIN inventory_movements as im
		ON bd.branch_code = im.branch_code
	WHERE im.transaction_date BETWEEN (SELECT MAX(transaction_date) FROM inventory_movements) - INTERVAL '3 months' AND (SELECT MAX(transaction_date) FROM inventory_movements) 
	GROUP BY bd.branch_name
)
SELECT
	*,
	ROUND(total_outgoing_stock * 100 / NULLIF(current_stock_level, 0), 2) as turnover_rate
FROM inventory_transaction
ORDER BY turnover_rate DESC; -- ordered by highest stock turnover rate