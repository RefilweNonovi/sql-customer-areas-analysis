CREATE TABLE account (
	id INT,
	name VARCHAR(50),
	balance DECIMAL(10,2),
	due_date DATE,
	status VARCHAR(20)
	);

INSERT INTO account VALUES
(1, 'Lebo', 1200.00, '2026-01-10', 'Late'),
(2, 'Aisha', 0.00, '2026-02-20', 'Paid'),
(3, 'Mark', 540.00, '2026-01-05', 'Late'),
(4, 'Zoe', 300.00, '2026-03-01', 'Pending'),
(5, 'Sam', 2200.00, '2026-01-02', 'Late'),
(6, 'Nina', 0.00, '2026-02-11', 'Paid'),
(7, 'Chris', 150.00, '2026-01-15', 'Late');


SELECT name, balance, status
FROM account
WHERE status = 'Late'

SELECT 
	status,
	COUNT(*) AS customers,
	SUM(balance) AS total_balance,
	AVG(balance) AS avg_balance
FROM account
GROUP BY status

SELECT SUM(balance) AS late_customers
FROM account 
WHERE status = 'Late'
