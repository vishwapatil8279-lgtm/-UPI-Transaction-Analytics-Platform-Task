DELETE t1
FROM Transactions t1
INNER JOIN Transactions t2
ON t1.transaction_id = t2.transaction_id
AND t1.id > t2.id;

UPDATE Transactions
SET status='FAILED'
WHERE status IS NULL;

UPDATE Transactions
SET status = UPPER(status);

DELETE FROM Transactions
WHERE amount <= 0;