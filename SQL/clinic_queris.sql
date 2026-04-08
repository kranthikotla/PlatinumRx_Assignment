q1: revenue by sales channel

SELECT sales_channel,
       SUM(amount) AS total_revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel;


q2: top 10 customers

SELECT uid,
       SUM(amount) AS total_spent
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;


q3: monthly profit/loss

WITH revenue AS (
    SELECT MONTH(datetime) AS month,
           SUM(amount) AS total_revenue
    FROM clinic_sales
    GROUP BY MONTH(datetime)
),
expenses_cte AS (
    SELECT MONTH(datetime) AS month,
           SUM(amount) AS total_expense
    FROM expenses
    GROUP BY MONTH(datetime)
)
SELECT r.month,
       r.total_revenue,
       e.total_expense,
       (r.total_revenue - e.total_expense) AS profit,
       CASE 
           WHEN (r.total_revenue - e.total_expense) > 0 THEN 'Profitable'
           ELSE 'Not Profitable'
       END AS status
FROM revenue r
JOIN expenses_cte e ON r.month = e.month;


q4: most profitable clinic per city

WITH profits AS (
    SELECT 
        c.city,
        c.cid,
        SUM(cs.amount) - SUM(e.amount) AS profit,
        RANK() OVER (PARTITION BY c.city ORDER BY (SUM(cs.amount) - SUM(e.amount)) DESC) AS rnk
    FROM clinics c
    JOIN clinic_sales cs ON c.cid = cs.cid
    JOIN expenses e ON c.cid = e.cid
    GROUP BY c.city, c.cid
)
SELECT *
FROM profits
WHERE rnk = 1;


q5: 2nd least profitable clinic per state

WITH profits AS (
    SELECT 
        c.state,
        c.cid,
        SUM(cs.amount) - SUM(e.amount) AS profit,
        RANK() OVER (PARTITION BY c.state ORDER BY (SUM(cs.amount) - SUM(e.amount)) ASC) AS rnk
    FROM clinics c
    JOIN clinic_sales cs ON c.cid = cs.cid
    JOIN expenses e ON c.cid = e.cid
    GROUP BY c.state, c.cid
)
SELECT *
FROM profits
WHERE rnk = 2;