-- ============================================
-- SaaS Business Analytics
-- 01_data_quality.sql
-- ============================================

-- 1. Row counts
SELECT 'plans' AS table_name, COUNT(*) AS row_count FROM plans
UNION ALL
SELECT 'customers', COUNT(*) FROM customers
UNION ALL
SELECT 'subscriptions', COUNT(*) FROM subscriptions
UNION ALL
SELECT 'users', COUNT(*) FROM users
UNION ALL
SELECT 'invoices', COUNT(*) FROM invoices
UNION ALL
SELECT 'feature_usage', COUNT(*) FROM feature_usage
UNION ALL
SELECT 'support_tickets', COUNT(*) FROM support_tickets;


-- 2. Duplicate primary keys
SELECT customer_id, COUNT(*)
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT subscription_id, COUNT(*)
FROM subscriptions
GROUP BY subscription_id
HAVING COUNT(*) > 1;

SELECT invoice_id, COUNT(*)
FROM invoices
GROUP BY invoice_id
HAVING COUNT(*) > 1;


-- 3. Missing customer references
SELECT COUNT(*) AS orphan_subscriptions
FROM subscriptions s
         LEFT JOIN customers c
                   ON s.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

SELECT COUNT(*) AS orphan_invoices
FROM invoices i
         LEFT JOIN customers c
                   ON i.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

SELECT COUNT(*) AS orphan_users
FROM users u
         LEFT JOIN customers c
                   ON u.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


-- 4. Invalid subscription dates
SELECT *
FROM subscriptions
WHERE end_date IS NOT NULL
  AND end_date < start_date;


-- 5. Invalid invoice values
SELECT *
FROM invoices
WHERE amount_eur < 0
   OR discount_eur < 0
   OR tax_eur < 0
   OR net_amount_eur < 0;


-- 6. Payment-date inconsistencies
SELECT *
FROM invoices
WHERE invoice_status = 'paid'
  AND payment_date IS NULL;

SELECT *
FROM invoices
WHERE invoice_status <> 'paid'
  AND payment_date IS NOT NULL;


-- 7. Important null checks
SELECT
            COUNT(*) FILTER (WHERE company_name IS NULL) AS missing_company_name,
            COUNT(*) FILTER (WHERE signup_date IS NULL) AS missing_signup_date,
            COUNT(*) FILTER (WHERE customer_segment IS NULL) AS missing_segment,
            COUNT(*) FILTER (WHERE acquisition_cost_eur IS NULL) AS missing_acquisition_cost
FROM customers;


-- 8. Category distributions
SELECT customer_segment, COUNT(*) AS customers
FROM customers
GROUP BY customer_segment
ORDER BY customers DESC;

SELECT subscription_status, COUNT(*) AS subscriptions
FROM subscriptions
GROUP BY subscription_status
ORDER BY subscriptions DESC;

SELECT invoice_status, COUNT(*) AS invoices
FROM invoices
GROUP BY invoice_status
ORDER BY invoices DESC;


-- 9. Dataset date ranges
SELECT
    MIN(signup_date) AS first_signup,
    MAX(signup_date) AS latest_signup
FROM customers;

SELECT
    MIN(invoice_month) AS first_invoice_month,
    MAX(invoice_month) AS latest_invoice_month
FROM invoices;


SELECT column_name
FROM information_schema.columns
WHERE table_name = 'invoices'
ORDER BY ordinal_position;

SELECT
    invoice_id,
    invoice_month,
    issue_date,
    due_date,
    payment_date
FROM invoices
LIMIT 10;