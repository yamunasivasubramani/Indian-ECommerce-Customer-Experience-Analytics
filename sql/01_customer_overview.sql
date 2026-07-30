#1.Total Customers
SELECT COUNT(*) AS total_customers
FROM ecommerce_data;

#2. Male vs Female Customers
SELECT "Gender",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY "Gender";

#3 — Most Recommended OnlineRetailer
SELECT 
"Indian online retailer  recommend to a friend",
COUNT(*) AS total_users
FROM ecommerce_data
GROUP BY "Indian online retailer  recommend to a friend"
ORDER BY total_users DESC;

#4 — Preferred Payment Method
SELECT 
"preferred payment Option?                                                   ",
COUNT(*) AS total_users
FROM ecommerce_data
GROUP BY "preferred payment Option?                                                  "
ORDER BY total_users DESC;

#5 — Agedistribution of Customers
SELECT 
"Age ",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY "Age "
ORDER BY total_customers DESC;

#6 — OnlineShopping Frequency
SELECT 
" online purchase in the past 1 year",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY " online purchase in the past 1 year"
ORDER BY total_customers DESC;

#7 — OnlineShopping Experience
SELECT 
" Online shoping experience ",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY " Online shoping experience "
ORDER BY total_customers DESC;

#8 — Platform Preferences

SELECT 'Amazon' AS platform,
COUNT(*) AS total_users
FROM ecommerce_data
WHERE "Indian online retailer  recommend to a friend"
LIKE '%Amazon%'
UNION ALL

SELECT 'Flipkart',
COUNT(*)
FROM ecommerce_data
WHERE "Indian online retailer  recommend to a friend" LIKE '%Flipkart%'

UNION ALL

SELECT 'Myntra',
COUNT(*)
FROM ecommerce_data
WHERE "Indian online retailer  recommend to a friend" LIKE '%Myntra%'

UNION ALL

SELECT 'Snapdeal',
COUNT(*)
FROM ecommerce_data
WHERE "Indian online retailer  recommend to a friend" LIKE '%Snapdeal%'

UNION ALL

SELECT 'Paytm',
COUNT(*)
FROM ecommerce_data
WHERE "Indian online retailer  recommend to a friend" LIKE '%Paytm%';

