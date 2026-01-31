CREATE DATABASE stock_market;
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- KPI 1 Total market Cap
CREATE VIEW KPI_1_Total_Market_Cap AS
SELECT SUM(share_price * outstanding_shares) as Total_Market_Cap FROM STOCKS;

SELECT * FROM KPI_1_Total_Market_Cap;
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- KPI 2 Avg Daily Trading Volume
CREATE VIEW KPI_2_AVG_DAILY_TRADING_VOLUME AS 
SELECT AVG(volume) FROM fact_daily_prices;

SELECT * FROM KPI_2_AVG_DAILY_TRADING_VOLUME;
---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- KPI 3 Volatility
CREATE VIEW KPI_3_VOLATILITY AS
WITH returns AS (
    SELECT
        company_id,
        (adjusted_close -
         LAG(adjusted_close) OVER (PARTITION BY company_id ORDER BY date))
        / LAG(adjusted_close) OVER (PARTITION BY company_id ORDER BY date)
        AS daily_return
    FROM fact_daily_prices
)
SELECT
    STDDEV(daily_return) AS volatility
FROM returns;

SELECT * FROM KPI_3_VOLATILITY;
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- KPI 4 Top Performing Sector
CREATE VIEW KPI_4_TOP_PERFORMING_SECTOR AS
WITH returns AS (
    SELECT
        f.company_id,
        (f.adjusted_close -
         LAG(f.adjusted_close) OVER (PARTITION BY f.company_id ORDER BY f.date))
        / LAG(f.adjusted_close) OVER (PARTITION BY f.company_id ORDER BY f.date)
        AS daily_return
    FROM fact_daily_prices f
)
SELECT
    s.sector_name,
    AVG(r.daily_return) AS avg_return
FROM returns r
JOIN dim_company c ON r.company_id = c.company_id
JOIN dim_sector s ON c.sector_id = s.sector_id
GROUP BY s.sector_name
ORDER BY avg_return DESC;

SELECT * FROM KPI_4_TOP_PERFORMING_SECTOR;
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- KPI 5 Portfolio value
CREATE VIEW KPI_5_PORTFOLIO_VALUE AS
SELECT
    SUM(quantity * price) AS portfolio_value
    FROM fact_trades;

SELECT * FROM KPI_5_PORTFOLIO_VALUE;
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- KPI 6 Portfolio Return %
CREATE VIEW KPI_6_PORTFOLIO_RETURN_PCT AS
SELECT ((SUM(current_value)-SUM(initial_value))/SUM(initial_value) *100 ) AS PortfolioReturn
FROM stocks;

SELECT * FROM KPI_6_PORTFOLIO_RETURN_PCT;
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- KPI 7 Dividend Yield
CREATE VIEW KPI_7_DIVIDEND_YIELD AS
SELECT
    d.company_id,
    SUM(di.dividend_per_share) / SUM(f.adjusted_close) * 100 AS dividend_yield_pct
FROM fact_dividends di
JOIN fact_daily_prices f
    ON di.company_id = f.company_id
JOIN dim_company d
    ON d.company_id = di.company_id
WHERE f.date = (SELECT MAX(date) FROM fact_daily_prices)
GROUP BY d.company_id, f.adjusted_close;

SELECT * FROM  KPI_7_DIVIDEND_YIELD;
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- KPI 8 Sharpe ratio
CREATE VIEW KPI_8_sharpe_ratio AS
SELECT
    (pr.PortfolioReturn /100 - rfr.parameter_value)
    / mv.volatility AS sharpe_ratio
FROM KPI_6_PORTFOLIO_RETURN_PCT pr
CROSS JOIN KPI_3_VOLATILITY mv
JOIN assumptions rfr
  ON rfr.parameter_name = 'risk_free_rate';

SELECT * FROM KPI_8_sharpe_ratio;
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- KPI 9 Order Execution Rate
CREATE VIEW KPI_9_ORDER_EXECUTION_RATE AS
SELECT
    COUNT(CASE WHEN status = 'Filled' THEN 1 END) * 100.0
    / COUNT(*) AS order_execution_rate
FROM fact_orders;

SELECT * FROM KPI_9_ORDER_EXECUTION_RATE;
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- KPI 10 Trade Win Rate
CREATE VIEW KPI_10_TRADE_WIN_RATE AS
SELECT
    SUM(win_flag) * 100.0 / COUNT(*) AS trade_win_rate
FROM fact_trades_pnl_kpi;

SELECT * FROM KPI_10_TRADE_WIN_RATE;
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- KPI 11 Trader Performance (P&L)
CREATE VIEW KPI_11_TRADER_PERFORMANCE AS
SELECT 
    SUM(realized_profit) AS total_trader_pnl
FROM fact_trades_pnl_kpi;

SELECT * FROM KPI_11_TRADER_PERFORMANCE;
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Daily Returns
CREATE VIEW Daily_Returns AS
 SELECT
        company_id,
        (adjusted_close -
         LAG(adjusted_close) OVER (PARTITION BY company_id ORDER BY date))
        / LAG(adjusted_close) OVER (PARTITION BY company_id ORDER BY date)
        AS daily_return
    FROM fact_daily_prices;
    
SELECT * FROM Daily_Returns;
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------



