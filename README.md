# E-Commerce Sales Funnel & Channel Performance Analysis

## Project Overview
An end-to-end SQL data analytics project analyzing customer journey progression, conversion bottlenecks, marketing channel efficiency, and revenue unit economics across **10,022 e-commerce events** (**5,520 unique visitors**) over a 30-day rolling window using **Google BigQuery** and **Looker Studio**.

![E-Commerce Sales Funnel Overview](assets/dashboard_preview.png)

---

## Key Analytical Findings
* **Overall Conversion Rate:** **15.63%** of unique visitors completed a purchase (`5,520` views → `863` buyers).
* **Primary Funnel Bottleneck:** The steepest drop-off occurs at the top of the funnel between **Page View and Add to Cart** (**28.53%** conversion; **71.47%** drop-off). Once users reach payment, checkout friction is minimal (**93.10%** payment-to-purchase completion).
* **Channel Efficiency Gap:** **Email** delivers the highest purchase conversion rate at **34.97%**, outperforming **Organic** (**17.65%**), **Paid Ads** (**15.31%**), and **Social** (**7.14%**) despite lower overall traffic volume.
* **Customer Journey Velocity:** Converted buyers take an average of **22.01 minutes** from initial page view to completed order (`11.09 min` view-to-cart; `10.93 min` cart-to-purchase).
* **Revenue & Unit Economics:** Generated **$112,339.15** in total revenue with an **Average Order Value (AOV) of $130.17** and **Revenue Per Visitor (RPV) of $20.35**, establishing a clear upper benchmark for Customer Acquisition Cost (CAC).

---

## Business Recommendations
1. **Optimize Product Pages (Top-of-Funnel):** Introduce clearer value propositions, social proof, and streamlined variant selection to lift the **28.53%** view-to-cart rate.
2. **Reallocate Acquisition Budget:** Scale lifecycle email capture and retention flows (**34.97%** conversion) while auditing social media landing pages and audience targeting (**7.14%** conversion).
3. **Target Cart Abandoners Within 15 Minutes:** Leverage the **10.93-minute** average cart-to-purchase window by triggering automated cart recovery reminders shortly after abandonment.

---

## Repository Structure
```text
ecommerce-sales-funnel-sql/
├── assets/
│   └── dashboard_preview.png         # Looker Studio executive dashboard screenshot
├── data/
│   └── ecommerce_events.csv          # Event-level dataset (10,022 records)
├── sql/
│   ├── 01_funnel_stage_counts.sql    # Unique user counts across all 5 funnel stages
│   ├── 02_conversion_rates.sql       # Step-by-step and overall conversion rates
│   ├── 03_channel_performance.sql    # Traffic volume and conversion by acquisition source
│   ├── 04_time_to_conversion.sql     # Average journey duration between funnel milestones
│   └── 05_revenue_metrics.sql        # Total revenue, AOV, and Revenue Per Visitor (RPV)
└── README.md