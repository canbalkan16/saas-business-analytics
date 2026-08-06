-- ============================================
-- Revenue Analysis 1
-- Monthly Paid Revenue
-- ============================================


SELECT
    invoice_month,
    ROUND(SUM(net_amount_eur), 2) AS monthly_revenue
FROM invoices
WHERE invoice_status = 'paid'
GROUP BY invoice_month
ORDER BY invoice_month;

SELECT
    p.plan_name,
    ROUND(SUM(i.net_amount_eur), 2) AS revenue
FROM invoices i
         JOIN subscriptions s
              ON i.subscription_id = s.subscription_id
         JOIN plans p
              ON s.plan_id = p.plan_id
WHERE i.invoice_status = 'paid'
GROUP BY p.plan_name
ORDER BY revenue DESC;

SELECT
    c.company_size,
    ROUND(SUM(i.net_amount_eur), 2) AS revenue
FROM invoices i
         JOIN customers c
              ON i.customer_id = c.customer_id
WHERE i.invoice_status = 'paid'
GROUP BY c.company_size
ORDER BY revenue DESC;

SELECT
    ROUND(AVG(net_amount_eur), 2) AS average_invoice_value
FROM invoices
WHERE invoice_status = 'paid';


SELECT
    payment_method,
    COUNT(*) AS invoices,
    ROUND(SUM(net_amount_eur),2) AS revenue
FROM invoices
WHERE invoice_status = 'paid'
GROUP BY payment_method
ORDER BY revenue DESC;