-- ============================================
-- Power BI View 1
-- Monthly Revenue
-- ============================================

CREATE OR REPLACE VIEW vw_monthly_revenue AS

SELECT
    invoice_month,
    ROUND(SUM(net_amount_eur), 2) AS paid_revenue_eur
FROM invoices
WHERE invoice_status = 'paid'
GROUP BY invoice_month
ORDER BY invoice_month;

SELECT *
FROM vw_monthly_revenue;


-- ============================================
-- Customer Segments
-- ============================================

CREATE OR REPLACE VIEW vw_customer_segments AS

SELECT
    customer_segment,
    COUNT(*) AS customers
FROM customers
GROUP BY customer_segment
ORDER BY customers DESC;

SELECT *
FROM vw_customer_segments;

SELECT DISTINCT company_size
FROM customers
ORDER BY company_size;

CREATE OR REPLACE VIEW vw_plan_performance AS

SELECT
    p.plan_name,

    COUNT(DISTINCT CASE
                       WHEN s.subscription_status = 'active'
                           THEN s.customer_id
        END) AS active_customers,

    ROUND(SUM(CASE
                  WHEN s.subscription_status = 'active'
                      THEN p.monthly_price_eur
                  ELSE 0
        END),2) AS mrr,

    ROUND(
            SUM(CASE
                    WHEN s.subscription_status = 'active'
                        THEN p.monthly_price_eur
                    ELSE 0
                END) * 12,
            2) AS arr

FROM subscriptions s
         JOIN plans p
              ON s.plan_id = p.plan_id

GROUP BY p.plan_name
ORDER BY mrr DESC;


-- ============================================
-- Support Summary
-- ============================================

CREATE OR REPLACE VIEW vw_support_summary AS

SELECT
    priority,

    COUNT(*) AS total_tickets,

    ROUND(AVG(first_response_hours),2) AS avg_first_response_hours,

    ROUND(AVG(resolution_hours),2) AS avg_resolution_hours,

    ROUND(
            100.0 *
            SUM(CASE WHEN sla_met THEN 1 ELSE 0 END)
                / COUNT(*),
            2) AS sla_met_percent

FROM support_tickets
GROUP BY priority
ORDER BY total_tickets DESC;


SELECT *
FROM vw_support_summary;


SELECT *
FROM vw_plan_performance;


CREATE OR REPLACE VIEW vw_customer_revenue AS

SELECT
    c.customer_id,
    c.company_name,
    c.customer_segment,

    COUNT(i.invoice_id) AS invoices,

    ROUND(
            SUM(
                    CASE
                        WHEN i.invoice_status='paid'
                            THEN i.net_amount_eur
                        ELSE 0
                        END
            ),2
    ) AS paid_revenue

FROM customers c

         LEFT JOIN invoices i
                   ON c.customer_id=i.customer_id

GROUP BY
    c.customer_id,
    c.company_name,
    c.customer_segment

ORDER BY paid_revenue DESC;

SELECT *
    FROM
vw_customer_revenue


