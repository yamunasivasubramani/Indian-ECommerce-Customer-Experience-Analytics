#1-Website Loading Speed Satisfaction
SELECT 
"Loading and processing speed",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY "Loading and processing speed"
ORDER BY total_customers DESC;

#2-Delivery Speed Analysis
SELECT 
"Speedy order delivery ",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY "Speedy order delivery "
ORDER BY total_customers DESC;

#3 — Return & Replacement Policy Importance
SELECT 
"Return and replacement policy of the e-tailer is important for ",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY "Return and replacement policy of the e-tailer is important for "
ORDER BY total_customers DESC;

#4 — Product Information Quality
SELECT 
"Provision of complete and relevant product information",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY "Provision of complete and relevant product information"
ORDER BY total_customers DESC;

#5 — Website Ease of Use
SELECT 
"Easy to use website or application",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY "Easy to use website or application"
ORDER BY total_customers DESC;

SELECT DISTINCT "Speedy order delivery "
FROM ecommerce_data;

#6-KPI — Operational Efficiency Score
SELECT 
ROUND(
AVG(
CASE
WHEN "Speedy order delivery " = 'Strongly agree (5)' THEN 5
WHEN "Speedy order delivery " = 'Agree (4)' THEN 4
WHEN "Speedy order delivery " = 'Dis-agree (2)' THEN 2
WHEN "Speedy order delivery " = 'Strongly disagree (1)' THEN 1
END
),2
) AS delivery_efficiency_score
FROM ecommerce_data;

#7-KPI — Website Performance Score
SELECT 
ROUND(
AVG(
CASE
WHEN "Loading and processing speed" = 'Strongly agree (5)' THEN 5
WHEN "Loading and processing speed" = 'Agree (4)' THEN 4
WHEN "Loading and processing speed" = 'Dis-agree (2)' THEN 2
WHEN "Loading and processing speed" = 'Strongly disagree (1)' THEN 1
END
),2
) AS website_performance_score
FROM ecommerce_data;
