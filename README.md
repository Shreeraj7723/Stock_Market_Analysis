#  Stock Market Analysis Dashboard

An end-to-end **Stock Market Analysis** project built using **SQL, Power BI, Excel, and DAX** to analyze market trends, portfolio performance, risk metrics, and trader performance through interactive dashboards.

This project simulates a **real-world financial analytics use case**, focusing on KPI-driven insights and decision-making.

---

##  Project Overview

The objective of this project is to:
- Analyze **stock market performance**
- Evaluate **portfolio returns and risk**
- Identify **top-performing sectors and companies**
- Track **trader efficiency and profitability**

SQL is used to create analytical KPIs, which are visualized using Power BI dashboards.

---

##  Tech Stack

- **SQL** – Data modeling, views, KPIs, window functions  
- **Power BI** – Interactive dashboards & visual storytelling  
- **Excel** – Data preparation and validation  
- **DAX** – Measures and calculated fields  

---

##  Dashboards Included

### 1. Market Performance Dashboard
- Total Market Capitalization  
- Average Trading Volume  
- Volatility (%)  
- Dividend Yield (%)  
- Market Trend (time series)  
- Sector-wise Average Daily Returns  

### 2. Portfolio Performance Dashboard
- Total Portfolio Value  
- Portfolio Return %  
- Sharpe Ratio  
- Average Daily Returns  
- Portfolio Value by Portfolio ID  
- Company-wise Portfolio Returns  

### 3. Trader Performance Dashboard
- Trader Profit & Loss (PnL)  
- Order Execution Rate  
- Trade Win Rate  
- Top 5 Profitable Traders  
- Trader-wise Buy & Sell Analysis  

---

##  Key KPIs Implemented (SQL Views)

| KPI | Description |
|----|------------|
| KPI 1 | Total Market Capitalization |
| KPI 2 | Average Daily Trading Volume |
| KPI 3 | Volatility |
| KPI 4 | Top Performing Sector |
| KPI 5 | Portfolio Value |
| KPI 6 | Portfolio Return % |
| KPI 7 | Dividend Yield |
| KPI 8–11 | Advanced Portfolio & Trader Metrics |

---

##  Sample SQL Queries

### Portfolio Value

CREATE VIEW KPI_5_PORTFOLIO_VALUE AS
SELECT 
    SUM(quantity * price) AS portfolio_value
FROM fact_trades;

### Portfolio Return %

CREATE VIEW KPI_6_PORTFOLIO_RETURN_PCT AS
SELECT 
    ((SUM(current_value) - SUM(initial_value)) / SUM(initial_value)) * 100 
    AS portfolio_return_pct
FROM stocks;

### Volatility Calculation

WITH returns AS (
    SELECT
        company_id,
        (adjusted_close -
         LAG(adjusted_close) OVER (PARTITION BY company_id ORDER BY date))
        / LAG(adjusted_close) OVER (PARTITION BY company_id ORDER BY date)
        AS daily_return
    FROM fact_daily_prices
)
SELECT STDDEV(daily_return) AS volatility
FROM returns;

##  Key Insights

- Identified high-volatility stocks for risk analysis

- Evaluated risk-adjusted returns using Sharpe Ratio

- Compared portfolio performance across portfolios

- Analyzed sector-wise returns to find top-performing sectors

- Measured trader efficiency using win rate and execution rate

##  Project Structure
Stock-Market-Analysis/
│
├── SQL/
│   └── KPI_Views.sql
│
├── PowerBI/
│   └── Stock_Market_Analysis.pbix
│
├── Screenshots/
│   ├── Market_Performance.png
│   ├── Portfolio_Performance.png
│   └── Trader_Performance.png
│
└── README.md

##  Business Value

- Supports data-driven investment decisions

- Helps assess portfolio risk vs return

- Enables performance tracking for traders

- Provides management-ready dashboards for financial analysis

##  Conclusion
This project demonstrates practical skills in:

Financial data analysis

SQL analytics & window functions

KPI-driven dashboarding

Power BI storytelling

Author: Shreerajsingh Chouhan
Linkedin: https://www.linkedin.com/in/shreerajsingh-c-chouhan/
