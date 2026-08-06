-- ============================================
-- Subscription Analysis 1
-- Subscription Status Distribution
-- ============================================

SELECT
    subscription_status,
    COUNT(*) AS subscriptions
FROM subscriptions
GROUP BY subscription_status
ORDER BY subscriptions DESC;


SELECT
    DATE_TRUNC('month', start_date) AS month,
    COUNT(*) AS new_subscriptions
FROM subscriptions
GROUP BY month
ORDER BY month;


SELECT
    DATE_TRUNC('month', end_date) AS month,
    COUNT(*) AS churned_customers
FROM subscriptions
WHERE end_date IS NOT NULL
GROUP BY month
ORDER BY month;

SELECT

    ROUND(

            AVG(

                    COALESCE(end_date, CURRENT_DATE) - start_date

            ),

            1

    ) AS average_subscription_days

FROM subscriptions;

SELECT
    p.plan_name,
    COUNT(*) AS active_subscriptions,
    ROUND(AVG(monthly_price_eur),2) AS avg_monthly_price
FROM subscriptions s
         JOIN plans p
              ON s.plan_id = p.plan_id
WHERE s.subscription_status='active'
GROUP BY p.plan_name
ORDER BY avg_monthly_price;


-- Analysis 6: Average Included Users by Plan

SELECT
    plan_name,
    included_users
FROM plans
ORDER BY included_users DESC;

-- Analysis 6: Active Customers by Plan

SELECT
    p.plan_name,
    COUNT(DISTINCT s.customer_id) AS active_customers
FROM subscriptions s
         JOIN plans p
              ON s.plan_id = p.plan_id
WHERE s.subscription_status = 'active'
GROUP BY p.plan_name
ORDER BY active_customers DESC;

-- Historical Subscription Distribution by Plan
SELECT
    p.plan_name,
    COUNT(*) AS subscriptions,
    ROUND(
            COUNT(*) * 100.0 /
            SUM(COUNT(*)) OVER (),
            2
    ) AS percent_of_subscriptions
FROM subscriptions s
         JOIN plans p
              ON s.plan_id = p.plan_id
GROUP BY p.plan_name
ORDER BY subscriptions DESC;