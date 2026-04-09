-- ==============================================================================
-- PlatinumRx Data Analyst Assignment - Phase 1 (Part B)
-- Clinic Management System Queries (SQLite Safe Version)
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- Q1: Total Revenue by Sales Channel
-- Logic: Group by sales_channel and sum the amount.
-- ------------------------------------------------------------------------------
SELECT 
    sales_channel, 
    SUM(amount) AS total_revenue
FROM clinic_sales
GROUP BY sales_channel
ORDER BY total_revenue DESC;

-- ------------------------------------------------------------------------------
-- Q3: Calculate Profit/Loss per month
-- Logic: Connect Monthly Revenues to Monthly Expenses using overlapping LEFT JOINs 
-- to simulate a FULL JOIN in SQLite.
-- ------------------------------------------------------------------------------
SELECT 
    f.month_period,
    f.revenue,
    f.expenses,
    (f.revenue - f.expenses) AS profit_or_loss,
    CASE 
        WHEN (f.revenue - f.expenses) > 0 THEN 'Profit'
        WHEN (f.revenue - f.expenses) < 0 THEN 'Loss'
        ELSE 'Break Even'
    END AS financial_status
FROM (
    -- Simulating FULL OUTER JOIN in SQLite (using two swapped LEFT JOINs)
    SELECT 
        r.month_val AS month_period,
        COALESCE(r.total_revenue, 0) AS revenue,
        COALESCE(e.total_expense, 0) AS expenses
    FROM (
        SELECT STRFTIME('%Y-%m', sale_date) AS month_val, SUM(amount) AS total_revenue
        FROM clinic_sales GROUP BY STRFTIME('%Y-%m', sale_date)
    ) r
    LEFT JOIN (
        SELECT STRFTIME('%Y-%m', expense_date) AS month_val, SUM(amount) AS total_expense
        FROM expenses GROUP BY STRFTIME('%Y-%m', expense_date)
    ) e ON r.month_val = e.month_val

    UNION

    SELECT 
        e.month_val AS month_period,
        COALESCE(r.total_revenue, 0) AS revenue,
        COALESCE(e.total_expense, 0) AS expenses
    FROM (
        SELECT STRFTIME('%Y-%m', expense_date) AS month_val, SUM(amount) AS total_expense
        FROM expenses GROUP BY STRFTIME('%Y-%m', expense_date)
    ) e
    LEFT JOIN (
        SELECT STRFTIME('%Y-%m', sale_date) AS month_val, SUM(amount) AS total_revenue
        FROM clinic_sales GROUP BY STRFTIME('%Y-%m', sale_date)
    ) r ON r.month_val = e.month_val
) f
ORDER BY f.month_period ASC;
