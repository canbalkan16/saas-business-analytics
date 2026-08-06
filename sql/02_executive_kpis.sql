-- ============================================
-- SaaS Business Analytics
-- 02_executive_kpis.sql
-- KPI 1: Total Paid Revenue
-- ============================================

SELECT
    ROUND(SUM(net_amount_eur), 2) AS total_paid_revenue_eur
FROM invoices
WHERE invoice_status = 'paid';

-- KPI 2: Active Customers

SELECT
    COUNT(DISTINCT customer_id) AS active_customers
FROM subscriptions
WHERE subscription_status = 'active';


-- KPI 3: Monthly Recurring Revenue (MRR)

SELECT
    ROUND(SUM(p.monthly_price_eur), 2) AS monthly_recurring_revenue_eur
FROM subscriptions s
         JOIN plans p
              ON s.plan_id = p.plan_id
WHERE s.subscription_status = 'active';

-- ============================================
-- Executive KPI Summary
-- ============================================

SELECT

    ROUND(SUM(CASE
                  WHEN i.invoice_status = 'paid'
                      THEN i.net_amount_eur
                  ELSE 0
        END),2) AS total_paid_revenue,

    COUNT(DISTINCT CASE
                       WHEN s.subscription_status = 'active'
                           THEN s.customer_id
        END) AS active_customers,

    ROUND(SUM(CASE
                  WHEN s.subscription_status = 'active'
                      THEN p.monthly_price_eur
                  ELSE 0
        END),2) AS mrr,

    ROUND(SUM(CASE
                  WHEN s.subscription_status = 'active'
                      THEN p.monthly_price_eur
                  ELSE 0
        END) * 12,2) AS arr

FROM subscriptions s

         JOIN plans p
              ON s.plan_id = p.plan_id

         LEFT JOIN invoices i
                   ON s.subscription_id = i.subscription_id;
