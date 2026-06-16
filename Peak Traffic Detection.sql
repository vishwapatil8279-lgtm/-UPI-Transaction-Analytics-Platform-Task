SELECT
HOUR(transaction_time) AS Hour,
COUNT(*) AS TotalTransactions
FROM Transactions
GROUP BY Hour
ORDER BY Hour;

SELECT
DATE(transaction_time) AS Day,
COUNT(*) AS Transactions
FROM Transactions
GROUP BY Day;

SELECT
WEEK(transaction_time) AS WeekNo,
COUNT(*) AS Transactions
FROM Transactions
GROUP BY WeekNo;