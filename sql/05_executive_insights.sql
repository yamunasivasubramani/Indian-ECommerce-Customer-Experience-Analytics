#1 — Overall Customer Satisfaction Score
SELECT 
ROUND(
AVG(
CASE
WHEN " User derive satisfaction shopping on a good quality website " = 'Strongly agree (5)' THEN 5
WHEN " User derive satisfaction shopping on a good quality website " = 'Agree (4)' THEN 4
WHEN " User derive satisfaction shopping on a good quality website " = 'Dis-agree (2)' THEN 2
WHEN " User derive satisfaction shopping on a good quality website " = 'Strongly disagree (1)' THEN 1
END
),2
) AS customer_satisfaction_score
FROM ecommerce_data;

#2 — Customer Convenience Score
SELECT 
ROUND(
AVG(
CASE
WHEN " Shopping online is convenient and flexible" = 'Strongly agree (5)' THEN 5
WHEN " Shopping online is convenient and flexible" = 'Agree (4)' THEN 4
WHEN " Shopping online is convenient and flexible" = 'Dis-agree (2)' THEN 2
WHEN " Shopping online is convenient and flexible" = 'Strongly disagree (1)' THEN 1
END
),2
) AS convenience_score
FROM ecommerce_data;

#3 — Monetary Benefit Analysis
SELECT 
"Online shopping gives monetary benefit and discounts",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY "Online shopping gives monetary benefit and discounts"
ORDER BY total_customers DESC;

#4 — Adventure & Enjoyment Shopping Analysis
SELECT 
"Shopping on the website gives the sense of adventure",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY "Shopping on the website gives the sense of adventure"
ORDER BY total_customers DESC;

#5 — Product Variety Satisfaction
SELECT 
"Wild variety of product on offer",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY "Wild variety of product on offer"
ORDER BY total_customers DESC;

#6 — Net Benefit Derived from Online Shopping
SELECT 
" Net Benefit derived from shopping online ",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY " Net Benefit derived from shopping online "
ORDER BY total_customers DESC;

#7 — Device Usage Analysis
SELECT 
"Device access while shoping ",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY "Device access while shoping "
ORDER BY total_customers DESC;

