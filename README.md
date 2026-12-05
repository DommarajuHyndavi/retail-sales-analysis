
# Retail Sales & Business Performance Analysis (2022–2023)

An end-to-end retail analytics project using PostgreSQL, Python and Tableau to analyse sales performance, product profitability, discount effectiveness, customer segments, regional performance and shipping preferences.

The project demonstrates the complete analytics workflow, from raw data preparation and database management to exploratory data analysis, interactive dashboards and actionable business recommendations.

**Project Status:** Completed

## 1. Project Overview

The objective of this project is to transform historical retail order data into meaningful business insights that support data-driven decision-making.

| Dataset Attribute | Details |
|---|---|
| Total Records | 9,994 |
| Original Fields | 16 |
| Analysis Period | January 2022 – December 2023 |
| Market | United States |
| Product Categories | 3 |
| Product Subcategories | 17 |
| Customer Segments | 3 |
| Regions | 4 |
| Shipping Modes | 4 |

## 2. Business Objectives

- Analyse overall sales and business performance.
- Evaluate product performance and profitability.
- Assess discount patterns and their relationship with profitability.
- Analyse customer segment performance.
- Evaluate regional sales and profitability.
- Analyse shipping mode preferences and financial contribution.

## 3. Dataset

**Source:** [Retail Orders Dataset – Kaggle](https://www.kaggle.com/datasets/ankitbansal06/retail-orders/data)

**Dataset Author:** Ankit Bansal

**Dataset License:** CC0 – Public Domain

The dataset contains historical retail order information, including:

- Order ID and order date
- Product ID, category and subcategory
- Customer segment
- Country, region, state, city and postal code
- Shipping mode
- Cost price, list price, quantity and discount percentage

Both the original and cleaned datasets are available in the [Data](./Data) folder.

## 4. Tools & Technologies

| Tool | Purpose |
|---|---|
| PostgreSQL | Data storage, cleaning and validation |
| pgAdmin 4 | Database management and SQL execution |
| Python | Data preparation and exploratory analysis |
| Psycopg 3 | PostgreSQL database connectivity |
| Pandas | Data manipulation and aggregation |
| NumPy | Numerical operations |
| Matplotlib | Data visualisation |
| Seaborn | Statistical and exploratory visualisation |
| Jupyter Notebook | Python development and analysis |
| Tableau | Interactive dashboards and business reporting |
| Microsoft PowerPoint | Business presentation |

## 5. End-to-End Project Workflow

```mermaid
flowchart LR
    A[Kaggle Dataset] --> B[PostgreSQL]
    B --> C[Data Cleaning and Validation]
    C --> D[Python and EDA]
    D --> E[Tableau Dashboards]
    E --> F[Business Insights]
    F --> G[Recommendations]
```

### PostgreSQL

- Created a dedicated retail analytics database and schema.
- Imported the original CSV dataset.
- Maintained separate raw and cleaned tables.
- Performed data quality checks and validation.
- Corrected missing and non-standard shipping mode values.
- Standardised data types.
- Exported the cleaned dataset for dashboard development.

### Python

- Established a PostgreSQL connection using Psycopg 3.
- Retrieved the cleaned dataset into a Pandas DataFrame.
- Performed additional data preparation and validation.
- Conducted exploratory data analysis.
- Analysed temporal, product, geographical and customer segment patterns.
- Created visualisations using Matplotlib and Seaborn.

### Tableau

- Connected Tableau to the cleaned CSV exported from PostgreSQL.
- Created calculated fields for financial performance indicators.
- Developed four interactive business dashboards.
- Analysed sales, profitability, discounts, regional performance, customer segments and shipping modes.

## 6. Data Cleaning & Validation

The following data preparation activities were performed:

- Corrected missing and non-standard shipping mode values using relevant order characteristics.
- Standardised order dates for time-based analysis.
- Checked for duplicate records and duplicate order identifiers.
- Validated numerical and categorical fields.
- Investigated zero-price records and retained them for transparency.
- Derived time-based fields and financial measures.

### Data Validation Results

| Validation Metric | Result |
|---|---:|
| Original Records | 9,994 |
| Records Retained | 9,994 |
| Missing Values After Cleaning | 0 |
| Duplicate Rows | 0 |
| Unique Order IDs | 100% |
| Valid Shipping Modes | 4 |

The original dataset was preserved separately in PostgreSQL to maintain data integrity.

## 7. Exploratory Data Analysis (EDA)

Python-based exploratory analysis was conducted to identify patterns, trends and relationships within the dataset.

The analysis covered:

- Annual, quarterly and monthly order trends
- Product category and subcategory demand
- Regional, state and city-level order distribution
- Customer segment purchasing patterns
- Shipping mode distribution
- Discount patterns across categories and regions
- Cost price and list price comparisons
- Zero-price records

### Key EDA Observations

- Office Supplies recorded the highest quantity sold, with 22,906 units.
- Annual order volume declined slightly from 5,037 orders in 2022 to 4,957 orders in 2023.
- California recorded the highest order volume among states.
- Consumer was the largest customer segment by order volume.
- Standard Class accounted for approximately 60% of total orders.

The Python notebooks are available in the [Python](./Python) folder.

## 8. Key Performance Indicators

| KPI | Value |
|---|---:|
| Total Revenue | $11.08M |
| Total Profit | $1.04M |
| Total Orders | 9,994 |
| Total Units Sold | 37,873 |
| Average Order Value | $1,108.60 |
| Overall Profit Margin | 9.39% |
| Average Discount | 3.48% |
| Year-over-Year Revenue Growth | +2.34% |
| Year-over-Year Profit Growth | +1.12% |
| Year-over-Year Order Volume Change | -1.59% |

### Financial Calculation Assumptions

Due to limited pricing definitions in the source dataset, the following assumptions were used:

- List Price represents the unit selling price before discount.
- Cost Price represents the unit product cost.
- Discount Percent represents the percentage reduction in list price.

Financial measures were calculated as follows:

```
Revenue = List Price × Quantity × (1 - Discount Percent / 100)

Total Cost = Cost Price × Quantity

Profit = Revenue - Total Cost

Profit Margin (%) = (Total Profit / Total Revenue) × 100

Average Order Value = Total Revenue / Total Orders
```

Profit represents estimated product-level profit rather than net business profit, as operating expenses and shipping costs are not available.

## 9. Tableau Dashboards

Four interactive dashboards were developed to address the business objectives.

### Dashboard 1: Executive Sales Performance

![Executive Overview](Tableau/Executive%20Overview.png)

**Analysis Covered:**

- Overall financial and order KPIs
- Monthly revenue trends
- Quarterly and yearly revenue comparisons
- Revenue and profit growth

**Key Insight:** Revenue increased by 2.34% in 2023, while profit grew by only 1.12%, indicating a slight decline in overall profit margin.

### Dashboard 2: Product Performance & Discount Analysis

![Product and Discount Analysis](Tableau/Product%20%26%20Discount%20Analysis.png)

**Analysis Covered:**

- Revenue by product category
- Profit by subcategory
- Top revenue-generating products
- Loss-making products
- Product revenue versus profit
- Discount ranges and profit margins

**Key Insights:**

- Technology generated the highest category revenue of approximately $3.93M.
- Chairs and Phones were the leading subcategories by total profit.
- Higher discount ranges were associated with lower profit margins.
- The 4%–5% discount range recorded a profit margin of 8.54%, compared with 10.71% for the 2% to below 3% range.

### Dashboard 3: Regional & Customer Segment Performance

![Regional and Customer Segment Performance](Tableau/Regional%20%26%20Customer%20Segment%20Performance%20Analysis.png)

**Analysis Covered:**

- Regional revenue and profit
- Regional profit margins
- Top revenue-generating states
- Customer segment revenue and profitability

**Key Insights:**

- West generated the highest regional revenue of approximately $3.47M.
- South recorded the highest regional profit margin of 10.31%.
- California generated approximately $2.22M in revenue.
- Consumer generated the highest segment revenue of $5.61M.
- Corporate recorded the highest segment profit margin of 9.74%.

### Dashboard 4: Shipping Mode & Order Performance

![Shipping Mode and Order Performance](Tableau/Shipping%20Mode%20%26%20Order%20Performance%20Analysis.png)

**Analysis Covered:**

- Order distribution by shipping mode
- Revenue by shipping mode
- Profit by shipping mode
- Shipping mode profit margins

**Key Insights:**

- Standard Class accounted for 59.72% of total orders.
- Standard Class generated approximately $6.65M in revenue.
- Standard Class recorded the highest profit margin of 9.47%.
- Same Day recorded the lowest order share and profit margin of 8.77%.

**Tableau Public:** [View Tableau Profile](https://public.tableau.com/app/profile/dommaraju.hyndavi/vizzes)

## 10. Key Business Findings

| Business Area | Finding |
|---|---|
| Sales Performance | Revenue increased despite a decline in order volume. |
| Profitability | Profit growth was slower than revenue growth. |
| Product Performance | Technology led revenue, while Chairs and Phones led subcategory profit. |
| Discount Effectiveness | Higher discount ranges were associated with lower profit margins. |
| Regional Performance | West led revenue, while South achieved the highest profit margin. |
| Customer Segments | Consumer led revenue, while Corporate achieved the highest profit margin. |
| Shipping Performance | Standard Class dominated order volume and financial contribution. |

## 11. Business Recommendations

### Improve Revenue Quality

Investigate changes in average order value, product mix and profitability to support sustainable revenue growth.

### Optimise Product Portfolio

Prioritise profitable products and investigate the pricing and cost structure of loss-making items.

### Refine Discount Strategy

Evaluate discount effectiveness through comparable product-level analysis before expanding promotional offers.

### Strengthen Regional Performance

Investigate profitability gaps in high-revenue regions and identify growth opportunities in higher-margin markets.

### Enhance Customer Segment Strategy

Develop segment-specific strategies based on purchasing patterns, revenue contribution and profitability.

### Evaluate Shipping Strategy

Investigate shipping costs, delivery times and service quality before making operational changes.

## 12. Data Limitations

- Pricing field definitions are not fully documented in the source dataset.
- The absence of customer identifiers limits individual customer and retention analysis.
- Delivery dates and shipping costs are unavailable.
- Returns and cancellations are not included.
- The business reason behind zero-price records is unknown.
- The dataset is restricted to the United States and the 2022–2023 period.
- Operating expenses are unavailable, limiting net profitability analysis.

The findings represent observed historical patterns. Associations between discounts, shipping modes and profitability should not be interpreted as proven causal relationships.

## 13. Repository Structure

```
retail-sales-analysis/
│
├── Data/
│   └── Raw and cleaned datasets
│
├── Documentation/
│   ├── Retail_Analytics_Final_Documentation.pdf
│   └── Retail_Analytics_Presentation.pptx
│
├── Python/
│   ├── Retail_Analytics_connection.ipynb
│   ├── Retail_analytics_EDA.ipynb
│   └── Retail_order_data_cleaning.ipynb
│
├── SQL/
│   └── PostgreSQL scripts
│
├── Tableau/
│   ├── Executive Overview.png
│   ├── Product & Discount Analysis.png
│   ├── Regional & Customer Segment Performance Analysis.png
│   └── Shipping Mode & Order Performance Analysis.png
│
└── README.md
```

## 14. Project Resources

| Resource | Link |
|---|---|
| Original Dataset | [Kaggle Dataset](https://www.kaggle.com/datasets/ankitbansal06/retail-orders/data) |
| Raw and Cleaned Data | [Data Folder](./Data) |
| PostgreSQL Scripts | [SQL Folder](./SQL) |
| Python Notebooks | [Python Folder](./Python) |
| Dashboard Screenshots | [Tableau Folder](./Tableau) |
| Technical Documentation | [View Project Report](./Documentation/Retail_Analytics_Final_Documentation.pdf) |
| Business Presentation | [Download Presentation](./Documentation/Retail_Analytics_Presentation.pptx) |
| Tableau Public | [Tableau Profile](https://public.tableau.com/app/profile/dommaraju.hyndavi/vizzes) |

## 15. Skills Demonstrated

- SQL and relational database management
- Data cleaning and transformation
- Data quality validation
- PostgreSQL and Python integration
- Exploratory data analysis
- Business KPI development
- Financial performance analysis
- Data visualisation and dashboard development
- Business problem-solving
- Analytical storytelling
- Technical documentation
- Stakeholder-oriented presentation

## 16. Conclusion

This project demonstrates the application of an end-to-end analytics workflow to transform raw retail data into meaningful business insights.

By combining PostgreSQL, Python and Tableau, the project integrates technical implementation, analytical reasoning, business intelligence and actionable recommendations to support informed decision-making.

---

**Author:** Dommaraju Hyndavi

**Project Type:** End-to-End Data Analytics Portfolio Project
