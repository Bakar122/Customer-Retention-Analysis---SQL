--Create Retention Cohort By Sign Up Week
--Retention rate by every 7 days

WITH Signups AS (

SELECT DATE_TRUNC('Week',Signup_date) AS signup_week, 
customer_id
FROM online_retail
GROUP BY 1,2
),

Actions AS (
SELECT Date_trunc('Week', invoice_date) AS Event_week,
Customer_id
FROM online_retail
GROUP BY 1,2
),

Retained AS (
SELECT
COUNT(DISTINCT (S.customer_id)) AS Customers,
S.signup_week,
A.event_week,
(a.event_week::date - s.signup_week::date) / 7 AS weeks_from_signup,
COUNT(DISTINCT (A.customer_id)) AS Retained_Customers
FROM signups AS S
LEFT JOIN actions AS A
ON S.customer_id = A.customer_id
AND A.event_week >= S.signup_week
--WHERE s.signup_week = '2011-05-30'
GROUP BY 2,3,4
ORDER BY 1
),

Cohort AS (
SELECT signup_week,
COUNT(DISTINCT(Customer_id)) AS Cohort_size
FROM online_retail
GROUP BY 1
)

SELECT
R.signup_week,
R.weeks_from_signup,
R.Retained_Customers * 100.0 / NULLIF(C.Cohort_size, 0) AS Percentage_Retained
FROM Cohort AS C
INNER JOIN Retained AS R
ON C.signup_week = R.signup_week
ORDER BY R.signup_week, R.weeks_from_signup;