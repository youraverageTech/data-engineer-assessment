-- Customer Purchase Patterns
SELECT
	ph1.product_name,
	ph1.category_l1,
	ph2.product_name,
	ph2.category_l1,
	COUNT(*) as pair_occurance
FROM sales_line_items as s1
JOIN sales_line_items as s2
	ON s1.transaction_id = s2.transaction_id
	AND s1.line_number < s2.line_number
JOIN product_hierarchy as ph1
	ON s1.product_code = ph1.product_code
JOIN product_hierarchy as ph2
	ON s2.product_code = ph2.product_code
GROUP BY 1,2,3,4
HAVING COUNT(*) >=  10
ORDER BY pair_occurance DESC;

-- Dikarenakan tidak ada product pair yang mempunyai occurance lebih dari 10
-- maka filter dihapus

SELECT
	ph1.product_name,
	ph1.category_l1,
	ph2.product_name,
	ph2.category_l1,
	COUNT(*) as pair_occurance
FROM sales_line_items as s1
JOIN sales_line_items as s2
	ON s1.transaction_id = s2.transaction_id
	AND s1.line_number < s2.line_number
JOIN product_hierarchy as ph1
	ON s1.product_code = ph1.product_code
JOIN product_hierarchy as ph2
	ON s2.product_code = ph2.product_code
GROUP BY 1,2,3,4
ORDER BY pair_occurance DESC;