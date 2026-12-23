-- Core SQL checks for India AI Open Round 2 (Data Analyst - Gen AI)
-- Replace analytics.orders with your actual table/schema before running.

-- 1. Monthly net revenue, order count, active buyers, and AOV
WITH filtered_orders AS (
    SELECT
        order_id,
        customer_id,
        channel,
        CAST(order_date AS DATE) AS order_date,
        COALESCE(CAST(gross_amount AS DECIMAL(18, 2)), 0) AS gross_amount,
        COALESCE(CAST(discount_amount AS DECIMAL(18, 2)), 0) AS discount_amount,
        status
    FROM analytics.orders
    WHERE status NOT IN ('cancelled', 'refunded')
)
SELECT
    DATE_TRUNC('month', order_date) AS order_month,
    COUNT(DISTINCT order_id) AS orders,
    COUNT(DISTINCT customer_id) AS active_buyers,
    SUM(gross_amount - discount_amount) AS net_revenue,
    ROUND(
        SUM(gross_amount - discount_amount) / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS avg_order_value
FROM filtered_orders
GROUP BY 1
ORDER BY 1;

-- 2. Channel discount rate (promo leakage check)
SELECT
    COALESCE(channel, 'unknown') AS channel,
    COUNT(*) AS orders,
    SUM(COALESCE(discount_amount, 0)) AS total_discounts,
    ROUND(
        100.0 * SUM(COALESCE(discount_amount, 0)) / NULLIF(SUM(gross_amount), 0),
        2
    ) AS discount_pct
FROM analytics.orders
WHERE status NOT IN ('cancelled', 'refunded')
GROUP BY 1
ORDER BY discount_pct DESC;

-- 3. 30-day repeat purchase check
WITH ordered_purchases AS (
    SELECT
        customer_id,
        CAST(order_date AS DATE) AS order_date,
        LEAD(CAST(order_date AS DATE)) OVER (
            PARTITION BY customer_id
            ORDER BY CAST(order_date AS DATE)
        ) AS next_order_date
    FROM analytics.orders
    WHERE status NOT IN ('cancelled', 'refunded')
)
SELECT
    COUNT(DISTINCT customer_id) AS total_buyers,
    COUNT(DISTINCT CASE
        WHEN next_order_date IS NOT NULL
         AND (next_order_date - order_date) <= 30 THEN customer_id
    END) AS repeat_buyers_30d
FROM ordered_purchases;
