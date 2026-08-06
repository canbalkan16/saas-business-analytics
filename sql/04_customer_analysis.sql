-- ============================================
-- Customer Analysis 1
-- Revenue by Customer Segment
-- ============================================

SELECT
    c.customer_segment,
    COUNT(DISTINCT c.customer_id) AS customers,
    ROUND(SUM(i.net_amount_eur), 2) AS paid_revenue_eur,
    ROUND(
            SUM(i.net_amount_eur) / COUNT(DISTINCT c.customer_id),
            2
    ) AS revenue_per_customer_eur
FROM customers c
         JOIN invoices i
              ON c.customer_id = i.customer_id
WHERE i.invoice_status = 'paid'
GROUP BY c.customer_segment
ORDER BY paid_revenue_eur DESC;


-- ============================================
-- Customer Analysis 2
-- Top 20 Customers by Lifetime Revenue
-- ============================================

SELECT
    c.customer_id,
    c.company_name,
    c.customer_segment,
    ROUND(SUM(i.net_amount_eur), 2) AS lifetime_revenue
FROM customers c
         JOIN invoices i
              ON c.customer_id = i.customer_id
WHERE i.invoice_status = 'paid'
GROUP BY
    c.customer_id,
    c.company_name,
    c.customer_segment
ORDER BY lifetime_revenue DESC
LIMIT 20;

SELECT
    subscription_status,
    COUNT(*) AS customers
FROM subscriptions
GROUP BY subscription_status
ORDER BY customers DESC;

SELECT
    p.plan_name,
    COUNT(*) AS customers
FROM subscriptions s
         JOIN plans p
              ON s.plan_id = p.plan_id
GROUP BY p.plan_name
ORDER BY customers DESC;


SELECT
    ROUND(
            SUM(net_amount_eur) /
            COUNT(DISTINCT customer_id),
            2
    ) AS average_revenue_per_customer
FROM invoices
WHERE invoice_status = 'paid';