# SaaS Business Analytics

An end-to-end analytics project that simulates a SaaS company's reporting environment using **PostgreSQL, SQL, DataGrip, and Power BI**.

The project demonstrates a complete Business Intelligence workflow—from relational database design and SQL analysis to interactive dashboards built for executive reporting and customer analytics.

---

# Project Overview

This project was designed to replicate how SaaS businesses monitor performance across revenue, subscriptions, customers, product usage, and support operations.

The solution combines SQL analysis with interactive Power BI dashboards to transform operational data into actionable business insights.

---

# Executive Dashboard

The Executive Dashboard provides a high-level overview of business performance through key metrics and interactive visualizations.

### KPIs

- Total Revenue
- Active Customers
- Monthly Recurring Revenue (MRR)
- Annual Recurring Revenue (ARR)

### Visualizations

- Revenue Trend
- Revenue by Subscription Plan
- Customers by Subscription Plan
- Support Tickets by Priority
- Revenue by Customer Status

---

# Customer Analytics

The Customer Analytics page focuses on customer segmentation and business profiling.

### KPIs

- Total Customers
- Average Company Size
- Average Customer Satisfaction (CSAT)
- Countries Served

### Visualizations

- Customer Segments
- Company Size Distribution
- Industry Distribution
- Customer Detail Table
- Interactive Country Filter
- Company Size Filter
- Industry Filter

---

# Technologies

- PostgreSQL
- SQL
- DataGrip
- Power BI
- DAX
- Git
- GitHub

---

# Database Structure

The project contains multiple related tables representing a SaaS business environment.

- Customers
- Users
- Subscriptions
- Plans
- Invoices
- Feature Usage
- Support Tickets

---

# SQL Analysis

The SQL scripts are organized into reusable analysis modules.

```text
sql/

├── 00_create_tables.sql
├── 01_data_quality.sql
├── 02_executive_kpis.sql
├── 03_revenue_analysis.sql
├── 04_customer_analysis.sql
├── 05_subscription_analysis.sql
├── 06_support_analysis.sql
└── 07_powerbi_views.sql
```

The analysis covers:

- Data Quality Validation
- Executive KPI Reporting
- Revenue Analysis
- Customer Analysis
- Subscription Analysis
- Support Performance Analysis
- SQL Views for Power BI

---

# Power BI Features

- Two-page interactive report
- Executive Dashboard
- Customer Analytics Dashboard
- Page Navigation Buttons
- Interactive Slicers
- Dynamic Filtering
- Custom DAX Measures
- KPI Cards

---

# Repository Structure

```text
saas-business-analytics/

├── data/
├── powerbi/
├── sql/
├── README.md
└── LICENSE
```

---

# Learning Outcomes

This project focuses on building a complete analytics workflow rather than creating standalone dashboards.

Key concepts demonstrated include:

- Relational database design
- SQL for business analytics
- Data modeling
- DAX measure development
- Interactive dashboard design
- End-to-end Business Intelligence reporting

---

# Author

**Can Balkan**

LinkedIn  
https://www.linkedin.com/in/can-balkan

GitHub  
https://github.com/canbalkan16?tab=repositories