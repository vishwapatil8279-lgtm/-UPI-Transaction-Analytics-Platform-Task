SELECT
m.merchant_name,
COUNT(*) AS TotalTransactions
FROM Transactions t
JOIN Merchants m
ON t.merchant_id=m.id
GROUP BY m.merchant_name
ORDER BY TotalTransactions DESC;

SELECT
m.merchant_name,
SUM(amount) AS Revenue
FROM Transactions t
JOIN Merchants m
ON t.merchant_id=m.id
GROUP BY m.merchant_name
ORDER BY Revenue DESC;

SELECT
m.merchant_name,

ROUND(
SUM(CASE WHEN status='SUCCESS' THEN 1 ELSE 0 END)
*100.0/COUNT(*),2
) AS SuccessRate

FROM Transactions t
JOIN Merchants m
ON t.merchant_id=m.id

GROUP BY m.merchant_name;

