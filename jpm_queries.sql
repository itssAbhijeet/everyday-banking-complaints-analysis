USE jpm_complaints;

SELECT sub_issue,
       COUNT(*) AS complaints,
       ROUND(AVG(got_relief) * 100, 1) AS relief_pct,
       SUM(YEAR(date_received) = 2023) AS y2023,
       SUM(YEAR(date_received) = 2025) AS y2025,
       RANK() OVER (ORDER BY COUNT(*) DESC) AS priority_rank
FROM complaints
WHERE product = 'Checking or savings account'
  AND issue = 'Managing an account'
GROUP BY sub_issue
ORDER BY complaints DESC;
WITH yearly AS (
    SELECT product,
           YEAR(date_received) AS yr,
           COUNT(*) AS complaints
    FROM complaints
    GROUP BY product, yr
),
growth AS (
    SELECT product, yr, complaints,
           LAG(complaints) OVER (PARTITION BY product ORDER BY yr) AS previous_year
    FROM yearly
)
SELECT product, yr, complaints, previous_year,
       ROUND((complaints - previous_year) * 100 / previous_year, 1) AS growth_pct
FROM growth
WHERE yr = 2025 AND complaints >= 500
ORDER BY growth_pct DESC;
