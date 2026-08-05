SELECT DISTINCT " Ease of navigation in website"
FROM ecommerce_data;
SELECT DISTINCT "Convenient Payment methods"
FROM ecommerce_data;

#Satisfaction Score Queries 
#1— Navigation Experience Score

SELECT 
ROUND(
AVG(
CASE
WHEN " Ease of navigation in website" = 'Strongly agree (5)' THEN 5
WHEN " Ease of navigation in website" = 'Agree (4)' THEN 4
WHEN " Ease of navigation in website" = 'Dis-agree (2)' THEN 2
WHEN " Ease of navigation in website" = 'Strongly disagree (1)' THEN 1
END
),2
) AS navigation_score
FROM ecommerce_data;

#2 — Payment Convenience Score
SELECT 
ROUND(
AVG(
CASE
WHEN "Convenient Payment methods" = 'Strongly agree (5)' THEN 5
WHEN "Convenient Payment methods" = 'Agree (4)' THEN 4
WHEN "Convenient Payment methods" = 'Dis-agree (2)' THEN 2
WHEN "Convenient Payment methods" = 'Strongly disagree (1)' THEN 1
END
),2
) AS payment_score
FROM ecommerce_data;

#3-Website Speed Score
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
) AS website_speed_score
FROM ecommerce_data;

#4-Privacy Trust Score
SELECT 
ROUND(
AVG(
CASE
WHEN " Being able to guarantee the privacy of customer" = 'Strongly agree (5)' THEN 5
WHEN " Being able to guarantee the privacy of customer" = 'Agree (4)' THEN 4
WHEN " Being able to guarantee the privacy of customer" = 'Dis-agree (2)' THEN 2
WHEN " Being able to guarantee the privacy of customer" = 'Strongly disagree (1)' THEN 1
END
),2
) AS privacy_trust_score
FROM ecommerce_data;

#5.Website Speed SatisfactionDistribution
SELECT 
"Loading and processing speed",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY "Loading and processing speed"
ORDER BY total_customers DESC;
#Donut Chart

#6.Privacy TrustDistribution
SELECT 
" Being able to guarantee the privacy of customer",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY " Being able to guarantee the privacy of customer"
ORDER BY total_customers DESC;
#Pie Chart

#7.Payment SatisfactionDistribution
SELECT 
"Convenient Payment methods",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY "Convenient Payment methods"
ORDER BY total_customers DESC;
#Clustered Column Chart

#8.Website User Interface Satisfaction
SELECT 
"User friendly Interface of the website",
COUNT(*) AS total_customers
FROM ecommerce_data
GROUP BY "User friendly Interface of the website"
ORDER BY total_customers DESC;
#Bar Chart

#9.Website Speed KPI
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
) AS website_speed_score
FROM ecommerce_data;
#KPI Card

#10.Overall Customer Trust KPI
SELECT 
ROUND(
AVG(
CASE
WHEN "Trust the online retail will fulfill its transaction at  time" = 'Strongly agree (5)' THEN 5
WHEN "Trust the online retail will fulfill its transaction at  time" = 'Agree (4)' THEN 4
WHEN "Trust the online retail will fulfill its transaction at  time" = 'Dis-agree (2)' THEN 2
WHEN "Trust the online retail will fulfill its transaction at  time" = 'Strongly disagree (1)' THEN 1
END
),2
) AS trust_score
FROM ecommerce_data;
#Gauge Chart
