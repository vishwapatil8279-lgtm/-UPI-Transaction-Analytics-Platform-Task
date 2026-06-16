SELECT
ROUND(
SUM(CASE WHEN status='SUCCESS' THEN 1 ELSE 0 END)*100.0
/ COUNT(*),2
) AS SuccessRate
FROM Transactions;

SELECT
ROUND(
SUM(CASE WHEN status='FAILED' THEN 1 ELSE 0 END)*100.0
/ COUNT(*),2
) AS FailureRate
FROM Transactions;

SELECT
failure_reason,
COUNT(*) AS FailureCount
FROM Transactions
WHERE status='FAILED'
GROUP BY failure_reason
ORDER BY FailureCount DESC;

SELECT
bank_name,
COUNT(*) AS FailedTransactions
FROM Transactions
WHERE status='FAILED'
GROUP BY bank_name
ORDER BY FailedTransactions DESC;