#1 — Recommendation Score
SELECT 
COUNT(*) AS recommended_users
FROM ecommerce_data
WHERE "Indian online retailer  recommend to a friend" IS NOT NULL;

#2 — Repeat Purchase Customers
SELECT 
" online purchase in the past 1 year",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY " online purchase in the past 1 year"
ORDER BY total_customers DESC;

#3-Customer Loyalty Program Interest
SELECT 
"Gaining access to loyalty programs ",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY "Gaining access to loyalty programs "
ORDER BY total_customers DESC;

#4-Donut Chart
#Customer Satisfaction & Trust
SELECT 
" User satisfaction cannot exist without trust",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY " User satisfaction cannot exist without trust"
ORDER BY total_customers DESC;

#Pie Chart
#5.Favorite E-Tailer Satisfaction
SELECT 
"Shopping on preferred e-tailer ",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY "Shopping on preferred e-tailer "
ORDER BY total_customers DESC;

@6-Column Chart
#6.Customer Gratification Score
SELECT 
" feel gratification shopping on favorite e-tailer",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY " feel gratification shopping on favorite e-tailer"
ORDER BY total_customers DESC;

@7-Stacked Bar Chart
#7.Loyalty Score
SELECT 
ROUND(
AVG(
CASE
WHEN "Gaining access to loyalty programs " = 'Strongly agree (5)' THEN 5
WHEN "Gaining access to loyalty programs " = 'Agree (4)' THEN 4
WHEN "Gaining access to loyalty programs " = 'Dis-agree (2)' THEN 2
WHEN "Gaining access to loyalty programs " = 'Strongly disagree (1)' THEN 1
END
),2
) AS loyalty_score
FROM ecommerce_data;
