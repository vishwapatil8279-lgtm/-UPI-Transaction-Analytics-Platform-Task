SELECT *
FROM Transactions
WHERE amount > 50000;

SELECT
sender_id,
COUNT(*) AS FailureCount
FROM Transactions
WHERE status='FAILED'
GROUP BY sender_id
HAVING COUNT(*) > 10;

SELECT
sender_id,
DATE(transaction_time),
COUNT(*) AS TxnCount
FROM Transactions
GROUP BY sender_id,
DATE(transaction_time)
HAVING COUNT(*) > 50;