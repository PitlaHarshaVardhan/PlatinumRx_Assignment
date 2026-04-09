-- ==============================================================================
-- PlatinumRx Data Analyst Assignment - Phase 1 (Part A)
-- Hotel Management System Queries (SQLite Safe Version)
-- ==============================================================================

-- ------------------------------------------------------------------------------
-- Q1: Find the last booked room
-- Logic: Sort the bookings by date in descending order and limit the result to 1.
-- ------------------------------------------------------------------------------
SELECT 
    b.booking_id, 
    b.booking_date, 
    r.room_name 
FROM bookings b
JOIN rooms r ON b.room_id = r.room_id
ORDER BY b.booking_date DESC
LIMIT 1;

-- ------------------------------------------------------------------------------
-- Q2: Calculate the total billing generated in November 2021
-- Logic: Join bookings, booking_commercials, and items. Filter by Nov 2021. 
-- ------------------------------------------------------------------------------
SELECT 
    SUM(bc.quantity * i.rate) AS total_billing_nov_2021
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE b.booking_date >= '2021-11-01' 
  AND b.booking_date < '2021-12-01';

-- ------------------------------------------------------------------------------
-- Q3: Find all bills with a total amount greater than 1000
-- Logic: Group by booking, sum the amounts, and use HAVING to filter.
-- ------------------------------------------------------------------------------
SELECT 
    b.booking_id, 
    u.name AS user_name, 
    SUM(bc.quantity * i.rate) AS total_bill
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
JOIN users u ON b.user_id = u.user_id
GROUP BY b.booking_id, u.name
HAVING SUM(bc.quantity * i.rate) > 1000;

-- ------------------------------------------------------------------------------
-- Q4: Identify the most and least ordered items per month
-- Logic: Calculate totals per item per month, find the max/min amounts per month, 
-- and join them to assign the Most/Least ordered status. 
-- Uses STRFTIME for SQLite compatibility.
-- ------------------------------------------------------------------------------
SELECT
    m.booking_month,
    m.item_name,
    m.total_quantity,
    CASE 
        WHEN m.total_quantity = mm.max_qty THEN 'Most Ordered' 
        ELSE 'Least Ordered' 
    END AS order_status
FROM (
    -- Get totals per month and item
    SELECT STRFTIME('%Y-%m', b.booking_date) AS booking_month, i.item_name, SUM(bc.quantity) AS total_quantity
    FROM bookings b
    JOIN booking_commercials bc ON b.booking_id = bc.booking_id
    JOIN items i ON bc.item_id = i.item_id
    GROUP BY STRFTIME('%Y-%m', b.booking_date), i.item_name
) m
JOIN (
    -- Find max and min quantities for each month
    SELECT booking_month, MAX(total_quantity) AS max_qty, MIN(total_quantity) AS min_qty
    FROM (
        SELECT STRFTIME('%Y-%m', b.booking_date) AS booking_month, SUM(bc.quantity) AS total_quantity
        FROM bookings b
        JOIN booking_commercials bc ON b.booking_id = bc.booking_id
        GROUP BY STRFTIME('%Y-%m', b.booking_date), bc.item_id
    ) sub_totals
    GROUP BY booking_month
) mm ON m.booking_month = mm.booking_month
WHERE m.total_quantity = mm.max_qty OR m.total_quantity = mm.min_qty;


-- ------------------------------------------------------------------------------
-- Q5: Find the 2nd highest bill overall
-- Logic: Sum total bills, sort them, and use LIMIT/OFFSET to get the 2nd highest.
-- ------------------------------------------------------------------------------
SELECT booking_id, total_amount
FROM (
    SELECT b.booking_id, SUM(bc.quantity * i.rate) AS total_amount
    FROM bookings b
    JOIN booking_commercials bc ON b.booking_id = bc.booking_id
    JOIN items i ON bc.item_id = i.item_id
    GROUP BY b.booking_id
) sub_bills
ORDER BY total_amount DESC
LIMIT 1 OFFSET 1;
