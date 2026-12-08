# The Discount Dilemma: Are Discounts Generating Profit or Eroding It?

## Project Overview

This project analyzes an e-commerce transaction dataset labelled **Walmart's Discount Dilemma** to investigate how discount strategies relate to sales performance and recorded profitability.

The analysis focuses on discount efficiency, customer segmentation, product profitability, marketing campaigns, coupon effectiveness, Customer Acquisition Cost (CAC), Customer Lifetime Value (LTV), and currency-wise performance.

The objective is to understand whether higher discount levels are associated with sustainable profitability or potential margin erosion, and to identify business opportunities through data-driven analysis.

> **Dataset Attribution & Scope:** The project documentation describes the dataset as Walmart e-commerce data covering 2021–2025 and provides a Google Drive source. However, the dataset's relationship to Walmart's actual internal business operations has not been independently verified. Therefore, findings should be interpreted as analysis of the supplied dataset rather than verified Walmart business results.

## Dashboard Preview

The project includes an interactive Tableau dashboard designed to communicate discount effectiveness, profitability trends, customer behaviour, and product performance.


## Interactive Tableau Dashboard

The project includes an interactive Tableau dashboard consisting of four analytical views covering overall business performance, order analysis, customer analysis, and product performance.

**[View Interactive Dashboard on Tableau Public](https://public.tableau.com:9443/views/WalmartDiscountDilemmaDashboard/WalmartDashboard?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)**

### 1. Dashboard Overview

Provides a consolidated view of overall business performance, including Total Orders, Overall DRR, Discount Depth, Loss-Making Line Share, AOV and Total Profit.

![Walmart Dashboard Overview](docs/images/dashboard-overview.png)

### 2. Order Analysis

Examines order status, gross sales, net sales, discount amounts, profit-to-discount relationships and marketing campaign performance.

![Order Analysis](docs/images/order-analysis.png)

### 3. Customer Analysis

Evaluates customer segments, gender distribution, regional profitability, Customer Acquisition Cost (CAC), Customer Lifetime Value (LTV) and LTV:CAC ratios.

![Customer Analysis](docs/images/customer-analysis.png)

### 4. Product Analysis

Analyzes product categories, supplier performance, brand profitability, loss-making product share and top-selling and profit-generating products.

![Product Analysis](docs/images/product-analysis.png)


---

## Business Problem

Are the discounts represented in the dataset generating enough recorded profit to justify their cost, or are higher discount levels associated with weaker profitability?

Businesses frequently use discounts to attract customers, increase sales volume, and improve conversion rates. However, aggressive discounting can reduce profit margins and potentially result in revenue growth without sustainable profitability.

This project investigates the relationship between discount intensity and profitability to identify patterns that can support better pricing and promotional decisions.

## Project Objectives

- Evaluate sales, discount, and recorded profit performance.
- Calculate Discount Return Ratio (DRR), defined as total profit divided by total discount amount.
- Compare DRR across discount bands, customer segments, product categories, campaigns, coupons, and countries.
- Examine Customer Acquisition Cost (CAC) and Customer Lifetime Value (LTV).
- Analyze currency-wise performance without combining monetary amounts that have not been converted using documented exchange rates.
- Identify potentially loss-making products and customer segments.
- Develop interactive Tableau dashboards to communicate findings and business recommendations.

## Dataset

The project documentation describes four CSV datasets containing customer, order, product, and order-item information.

| Dataset | Description | Rows |
|---|---|---:|
| customers.csv | Customer attributes and acquisition cost | 25,000 |
| orders.csv | Order, customer, sales, discount, profit, campaign and delivery attributes | 138,116 |
| order_items.csv | Product-level quantities, prices, discounts, sales and profit | 397,569 |
| products.csv | Product, category, brand, supplier, price and cost attributes | 1,175 |

**Dataset Source:** [Google Drive – Original Dataset](https://drive.google.com/drive/folders/1rSzuepa7AbTUA3zplOf41HcrQrJ8x3da?usp=sharing)

**Data Availability:** Raw CSV files are intentionally excluded from this GitHub repository. Obtain the datasets from the original source only if you have the necessary access and redistribution permissions. Place the downloaded files inside the local `data/` directory.

Potentially identifying customer information and free-text reviews should not be publicly redistributed without appropriate authorization and privacy checks.

## Tools & Technologies

| Tool / Technology | Application |
|---|---|
| Python | Data preparation, exploratory analysis and KPI calculations |
| Pandas | Data manipulation and cleaning |
| NumPy | Numerical calculations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| Jupyter Notebook | Documented analytical workflow |
| PostgreSQL | SQL-based business analysis and KPI calculations |
| Tableau | Interactive dashboards and business performance visualization |

## Analytical Approach

### 1. Data Preparation & Exploratory Data Analysis

- Inspected customer, order, product, and order-item datasets.
- Examined data types, missing values, duplicates, and inconsistencies.
- Investigated relationships between order-level and item-level records.
- Explored sales, discount, profit, and customer distributions.

### 2. SQL Analysis

Used PostgreSQL to perform business-oriented analysis involving:

- Table relationships and joins.
- Aggregations and conditional calculations.
- Common Table Expressions (CTEs).
- Discount and profitability metrics.
- Customer and product segmentation.
- Campaign and coupon performance analysis.

SQL implementation: `sql/walmart_discount_dilemma.sql`

### 3. Business Metrics & KPI Analysis

Key metrics investigated include:

- Total Sales
- Total Discount Amount
- Total Recorded Profit
- Discount Return Ratio (DRR)
- Discount Depth
- Customer Acquisition Cost (CAC)
- Customer Lifetime Value (LTV)
- Loss-Making Product Share

### 4. Dashboard Development

Developed an interactive Tableau dashboard to communicate findings across discount effectiveness, customer segments, product categories, campaigns, coupons, and profitability.

## Key Findings & Reported Observations

The supplied project report records the following observations:

**1. Discount Effectiveness**

DRR declines across higher discount bands:

| Discount Band | Reported DRR |
|---|---:|
| 1–10% | 9.91 |
| 31–40% | 0.61 |
| 41–50% | 0.22 |
| Above 50% | -0.06 |

This indicates weaker recorded profit relative to discount expenditure at higher discount levels in the analyzed dataset.

**2. Customer Segment Performance**

Premium and VIP customer segments have higher average discount depths than Business and Consumer segments, alongside lower recorded DRR.

**3. Product Profitability**

Electronics, Automotive, and Jewelry have comparatively higher loss-making item shares in the project report.

**4. Marketing Campaign Performance**

Campaign-level DRR is reported within a relatively narrow range of 1.82–1.98.

> These observations are descriptive associations from the supplied dataset. They do not establish that discounts directly caused lower profitability. Figures should be interpreted using the relevant SQL definitions, filters, and aggregation assumptions.

## Data Quality & Analytical Considerations

The project report identifies several data quality issues:

- Quantity mismatches between order-level and item-level records.
- Gross-sales inconsistencies between related datasets.
- Differences in the arithmetic reconciliation of gross sales, discounts, net sales, and profit.
- Multiple currencies requiring separate analysis unless documented exchange-rate conversion is applied.

These discrepancies were documented rather than silently corrected.

Completed orders are used for the primary discount and profitability analysis.

Care is also required when joining orders to multiple order-item records to avoid aggregation fan-out and inflated financial metrics.

## Repository Structure

```text
walmart-discount-dilemma/
│
├── data/
│   └── .gitkeep
│
├── notebooks/
│   └── NL_Walmart-Discount-Dilemma.ipynb
│
├── sql/
│   └── walmart_discount_dilemma.sql
│
├── dashboards/
│   └── Walmart Discount Dilemma Dashboard.twb
│
├── docs/
│   ├── Discount Dilemma.docx
│   └── images/
│       ├── dashboard-overview.png
│       ├── order-analysis.png
│       ├── customer-analysis.png
│       └── product-analysis.png
│
├── .gitignore
├── requirements.txt
└── README.md
```

*Raw datasets are stored locally and excluded from Git tracking.*

## How to Run the Project

### Prerequisites

- Python 3.x
- PostgreSQL
- Jupyter Notebook
- Tableau Desktop or Tableau Public

### Step 1: Clone the Repository

```bash
git clone https://github.com/KrishnaSalve/walmart-discount-dilemma.git

cd walmart-discount-dilemma
```

### Step 2: Install Python Dependencies

```bash
pip install -r requirements.txt
```

### Step 3: Obtain the Dataset

Obtain the four CSV files from the documented dataset source, subject to its permissions.

Place them inside:

```text
data/
```

### Step 4: Run the Jupyter Notebook

```bash
jupyter notebook
```

Open:

`notebooks/NL_Walmart-Discount-Dilemma.ipynb`

Execute the notebook cells to explore the data preparation, EDA, and analytical workflow.

### Step 5: Set Up PostgreSQL

- Create a PostgreSQL database.
- Execute the SQL definitions in `sql/walmart_discount_dilemma.sql`.
- Import the corresponding datasets.
- Run the analytical queries.

### Step 6: Open the Tableau Dashboard

Open the workbook:

`dashboards/Walmart Discount Dilemma Dashboard.twb`

Update local data connections if necessary and refresh the data.

Alternatively, explore the published interactive dashboard through the Tableau Public link above.

## Limitations

- Dataset provenance and its relationship to Walmart's actual internal operations have not been independently verified.
- The project report identifies order-level and item-level reconciliation issues.
- Currency values are not directly comparable without documented exchange-rate conversion.
- Discount and profitability relationships are observational and do not establish causality.
- SQL joins require careful aggregation to prevent fan-out.
- Raw datasets are excluded from the public repository.
- Reported findings depend on the supplied dataset and the analytical assumptions used.

## Author

**Krishna Salve**

Data Analyst | SQL | Python | PostgreSQL | Tableau

- [My GitHub Profile](https://github.com/KrishnaSalve)
- [My Tableau Public Profile](https://public.tableau.com/app/profile/krishna.salve)
- [My LinkedIn Profile](www.linkedin.com/in/krishnasalve)
