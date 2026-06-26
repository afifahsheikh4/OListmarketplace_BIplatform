# Olist E-Commerce Marketplace Intelligence Platform

A comprehensive Relational Database Design and Business Intelligence (BI) platform built to analyze over 100,000 anonymized real-world retail transactions from the Olist marketplace in Brazil. 

This project transforms unstructured, raw CSV data into a fully relational, production-ready PostgreSQL database warehouse to solve complex business analytics problems.

---

## 🏗️ Project Architecture & Data Model

The project is structured into 3 distinct, sequential layers:

1. **Data Lake & Ingestion Layer:** Loading raw, disconnected e-commerce datasets into an enterprise database engine.
2. **Data Modeling & Constraint Layer:** Building a strict relational schema by defining Primary Keys (PK) and Foreign Keys (FK) to establish entity connections, enforce data integrity, and eliminate orphaned records.
3. **Analytics & Intelligence Layer:** Deploying complex analytical queries to extract critical retail indicators regarding revenue performance, consumer retention, fulfillment logistics, and customer lifetime value.

### 📊 Relational Entity-Relationship Diagram (ERD)
The core architecture links transaction logs (`order_items`, `payments`, `reviews`) to the operational master entities (`customers`, `products`, `sellers`, `orders`) through strict structural constraints:

* **Primary Keys:** Enforced unique passport IDs across core entities (`customer_id`, `product_id`, `seller_id`, `order_id`).
* **Foreign Keys:** Mapped analytical links (e.g., matching the `product_id` found in transaction order line items directly back to the master product catalog).

---

## 🛠️ Tech Stack & Advanced SQL Concepts Used

* **Database Engine:** PostgreSQL
* **Database Client:** DBeaver Enterprise
* **Advanced SQL Core Competencies:**
  * **Data Definition Language (DDL):** Schema modification and relational constraint mapping.
  * **Explicit Type-Casting:** Flattening multi-dimensional text array types (`::text::timestamp`) caused by raw CSV extraction limitations.
  * **Conditional Data Cleansing:** Utilizing `NULLIF()` safety shields to intercept empty text strings (`''`) and safely flip them into standard database `NULL` flags, bypassing engine arithmetic crashes.
  * **Common Table Expressions (CTEs):** Building modular, multi-layered sequential subqueries for complex retail behavior analysis.
  * **Window Aggregations & Data Joins:** Processing multi-table `INNER JOIN` conditions alongside group matrix sorting (`DESC`, `LIMIT`).

---

## 📈 Key Business Insights Extracted

The platform resolves 8 core strategic operational challenges:
1. **Top Sellers by Revenue:** Ranks the highest-grossing merchants across the platform.
2. **Revenue by State:** Tracks geographic revenue distribution across Brazilian customer states to pinpoint core market demand.
3. **Logistics & Delivery Delays:** Computes precise transit times per state by executing advanced timestamp delta arithmetic.
4. **Late Deliveries Tracking:** Isolates overdue shipments that breached the promised estimated delivery date to evaluate localized delivery friction.
5. **Customer Retention Metrics:** Calculates platform user retention and multi-purchase frequency rates to measure audience loyalty.
6. **Seller Scorecard:** Blends review rating records with transactional execution history to isolate highly-rated merchant partners (minimum 50 orders fulfilled).
7. **Most Profitable Categories:** Pinpoints top performing categories (e.g., `beleza_saude` generating over 1.25M in volume).
8. **RFM Customer Segmentation:** Deploys a deep Recency, Frequency, and Monetary calculation model to identify core high-value VIP consumers.

---

## 🚀 How to Run and Initialize This Project

Follow these exact steps to deploy this marketplace intelligence database on your local machine:

### Prerequisites
* Install [PostgreSQL](https://www.postgresql.org/download/) on your system.
* Install [DBeaver Community/Enterprise Edition](https://dbeaver.io/download/).
* Download the raw Olist E-Commerce Dataset CSV files.

### Step 1: Initialize the Database container
1. Open DBeaver and connect to your local PostgreSQL instance (`localhost:5432`).
2. Right-click on **Databases** ➡️ Select **Create New Database**.
3. Name the database exactly **`olist_project`** and click **OK**.

### Step 2: Import the Raw CSV Datasets
1. Expand `olist_project` ➡️ `Schemas` ➡️ Right-click directly on the **`public`** schema folder.
2. Select **Import Data**. Choose **CSV** as your source, and multi-select all 9 raw Olist CSV files.
3. Follow the wizard configuration screens to complete the upload process. DBeaver will automatically construct the raw tables within your public schema layout.

### Step 3: Run the Schema Configuration
1. Right-click your `public` schema folder and select **SQL Editor** ➡️ **New SQL Script**.
2. Copy the contents of **`01_schema_setup.sql`** from this repository into the editor window.
3. Execute the entire script (`Alt + X`) to safely rename raw tables, establish clean blueprints, and lock in all Primary and Foreign Key relational database constraints.
4. Right-click your tables list on the navigator panel and click **Refresh (F5)** to see the clean architecture.

### Step 4: Execute Analytics Queries
1. Open a new SQL script console window inside your DBeaver public schema environment.
2. Load the queries from **`02_business_insights.sql`** or **`03_advanced_analytics.sql`**.
3. Highlight any specific analytical business block question and press **`Ctrl + Enter`** to instantly return full data metrics, logistics calculations, and financial insights on your display grid!
