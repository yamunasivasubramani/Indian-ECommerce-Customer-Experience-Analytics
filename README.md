# 🛍️ Indian E-Commerce Customer Experience Analytics Dashboard

An end-to-end Business Intelligence project analyzing customer behavior, satisfaction, loyalty, and digital experience across Indian e-commerce platforms — built using **PostgreSQL, SQL, Python, and Power BI**.

## 📌 Problem Statement

The Indian e-commerce industry has grown rapidly over the past decade, yet organizations often struggle to understand customer expectations and the factors driving satisfaction and loyalty. Large volumes of customer feedback remain underutilized due to a lack of effective analytical systems. This project addresses that gap by converting raw customer survey data into an interactive BI solution with actionable business insights.

## 🎯 Objectives

**Primary:** Analyze customer behavior, satisfaction, loyalty, and digital experience in Indian e-commerce platforms using BI tools.

**Secondary:**
- Analyze customer demographics and shopping behavior
- Evaluate website usability and digital experience
- Measure customer satisfaction and loyalty
- Evaluate delivery and return service quality
- Build executive dashboards with strategic recommendations

## 🧰 Tech Stack

| Technology | Purpose |
|---|---|
| PostgreSQL | Database management |
| SQL | Data querying — SELECT, WHERE, GROUP BY, ORDER BY, aggregate functions |
| Python (Pandas, NumPy, SQLAlchemy, Psycopg2) | Data cleaning, validation, and PostgreSQL integration |
| Power Query | Data transformation |
| DAX | KPI calculations |
| Power BI | Dashboard development |

## 📊 Dataset

- **Name:** Indian Online Shopping Customer Satisfaction Dataset
- **Type:** Secondary survey dataset
- **Size:** 269 records, 20+ variables (CSV)
- **Key variables:** age, gender, city, purchase frequency, preferred platform, payment method, website speed, navigation, product variety, delivery performance, return policy, overall satisfaction, recommendation, loyalty

## 🔄 Project Workflow

```
Customer Survey Dataset
        ↓
Data Cleaning (Python)
        ↓
PostgreSQL Database
        ↓
SQL Queries → Power Query → Data Modeling → DAX Measures
        ↓
Power BI Dashboards
        ↓
Business Insights → Strategic Recommendations
```

## 📈 Dashboards

**1. Customer Overview** — demographics, platform preference, purchase frequency, payment method analysis

**2. Customer Satisfaction & Experience** — website, navigation, payment, and trust satisfaction via gauge charts, treemap, donut chart, and matrix

**3. Customer Loyalty** — loyalty score, recommendation score, repeat purchase and retention, via funnel, donut, bar chart, and treemap

**4. Digital Experience & Service Excellence** — website speed, ease of use, product information, return policy, and service quality via gauge, funnel, treemap, and waterfall visuals

**5. Executive Insights & Strategic Recommendations** — overall satisfaction, loyalty, and service quality with a strategic recommendation panel for decision-makers

<!-- Add screenshots below once exported from Power BI -->
<!-- ![Customer Overview Dashboard](screenshots/dashboard1_overview.png) --><img width="909" height="484" alt="db1_customer_overview" src="https://github.com/user-attachments/assets/19d1f9e2-6277-436d-930d-5c311eb23fe7" />
<!-- ![Customer Satisfaction Dashboard](screenshots/dashboard2_satisfaction.png) --><img width="912" height="482" alt="db2_customer_satisfaction" src="https://github.com/user-attachments/assets/42670016-0e70-44a4-b10a-f4e4c9396b79" />
<!-- ![Customer Loyalty Dashboard](screenshots/dashboard3_loyalty.png) --><img width="930" height="482" alt="db3_customer_loyalty" src="https://github.com/user-attachments/assets/04ba33f4-900d-4b13-8423-7a5a77eb261a" />
<!-- ![Digital Experience Dashboard](screenshots/dashboard4_service.png) --><img width="902" height="487" alt="db4_digital_experience" src="https://github.com/user-attachments/assets/4c09d7d0-41ae-489e-9ffd-fd049162dd4d" />
<!-- ![Executive Insights Dashboard](screenshots/dashboard5_executive.png) --><img width="907" height="491" alt="db5_executive_insights" src="https://github.com/user-attachments/assets/2bc12b35-aa32-480a-a496-1d68437b54d6" />


## 💡 Key Business Insights

- Identified customer shopping preferences and the most popular payment methods
- Surfaced website usability issues affecting overall satisfaction
- Highlighted delivery and return-service areas needing improvement
- Uncovered customer loyalty and retention trends across segments

## ✅ Strategic Recommendations

- Improve website loading speed and navigation
- Enhance product information quality and expand product variety
- Strengthen delivery services and simplify return/replacement policies
- Introduce loyalty reward programs to boost retention
- Continue monitoring customer feedback for ongoing improvement

## 🧠 Skills Demonstrated

PostgreSQL database management · SQL query development · Python data processing · Power Query transformation · Data modeling · DAX measures · Power BI dashboard design · Business intelligence reporting · Data visualization · Customer analytics · Dashboard storytelling · Executive reporting

## 🚀 How to Run

1. Clone this repository
2. Create a PostgreSQL database named `ecommerce_bi_project` and import `data/ecommerce_data.csv` into a table named `ecommerce_data`
3. Run `python/data_cleaning.py` to clean, validate, and load the data (update DB credentials in the script first)
4. Run the queries in `sql/queries.sql` to explore the data directly, or
5. Open `powerbi/ecommerce_dashboard.pbix` in Power BI Desktop and update the data source connection to your local PostgreSQL instance
6. Explore the 5 interactive dashboards

## 📂 Repository Structure

```
Indian-ECommerce-Customer-Analytics/
├── README.md
├── requirements.txt
├── .gitignore
├── data/
│   └── e-commerce_data.csv
├── docs/
│   ├── project_overview.md
│   ├── business_questions.md
│   ├── key_insights.md
│   └── visualization.md
├── sql/
│   ├── 00_database_exploration.sql
│   ├── 01_customer_overview.sql
│   ├── 02_customer_satisfaction.sql
│   ├── 03_customer_loyalty.sql
│   ├── 04_website_performance.sql
│   └── 05_executive_insights.sql
└── visualization/
    ├── e-commerce dashboard.pbix
    ├── db1_customer_overview.png
    ├── db2_customer_satisfaction.png
    ├── db3_customer_loyalty.png
    ├── db4_digital_experience.png
    └── db5_executive_insights.png
```

## 📝 Conclusion

This project demonstrates the practical application of Business Intelligence technologies for analyzing customer behavior, satisfaction, loyalty, and digital experience. By integrating PostgreSQL, SQL, Python, and Power BI, raw survey data is transformed into interactive dashboards that support evidence-based decision-making — giving e-commerce organizations a clear path to enhance customer experience, strengthen loyalty, and drive sustainable growth.
