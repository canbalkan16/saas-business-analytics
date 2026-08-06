CREATE DATABASE saas_business_analytics;

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public';
-- ============================================
-- SaaS Business Analytics
-- 00_create_tables.sql
-- ============================================

DROP TABLE IF EXISTS feature_usage CASCADE;
DROP TABLE IF EXISTS support_tickets CASCADE;
DROP TABLE IF EXISTS invoices CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS subscriptions CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS plans CASCADE;

-- ============================================
-- PLANS
-- ============================================

CREATE TABLE plans (

                       plan_id                 INTEGER PRIMARY KEY,
                       plan_name               VARCHAR(50) NOT NULL UNIQUE,
                       monthly_price_eur       NUMERIC(10,2) NOT NULL CHECK (monthly_price_eur >= 0),
                       included_users          INTEGER NOT NULL CHECK (included_users > 0),
                       storage_gb              INTEGER NOT NULL CHECK (storage_gb >= 0),
                       support_tier            VARCHAR(30) NOT NULL

);

-- ============================================
-- CUSTOMERS
-- ============================================

CREATE TABLE customers (

                           customer_id             INTEGER PRIMARY KEY,
                           company_name            VARCHAR(150) NOT NULL,
                           country                 VARCHAR(100) NOT NULL,
                           industry                VARCHAR(100) NOT NULL,

                           company_size            VARCHAR(30) NOT NULL CHECK (
                               company_size IN (
                                                '1-10',
                                                '11-50',
                                                '51-200',
                                                '201-500',
                                                '500+'
                                   )
                               ),

                           employee_count          INTEGER NOT NULL CHECK (employee_count > 0),

                           acquisition_channel     VARCHAR(50) NOT NULL,

                           signup_date             DATE NOT NULL,

                           customer_segment        VARCHAR(30),

                           acquisition_cost_eur    NUMERIC(10,2) CHECK (acquisition_cost_eur >= 0)

);

-- ============================================
-- SUBSCRIPTIONS
-- ============================================

CREATE TABLE subscriptions (

                               subscription_id         INTEGER PRIMARY KEY,

                               customer_id             INTEGER NOT NULL,

                               plan_id                 INTEGER NOT NULL,

                               subscription_status     VARCHAR(30) NOT NULL,

                               start_date              DATE NOT NULL,

                               end_date                DATE,

                               trial_start_date        DATE,

                               trial_end_date          DATE,

                               cancellation_reason     VARCHAR(100),

                               change_type             VARCHAR(50),

                               CONSTRAINT fk_subscription_customer
                                   FOREIGN KEY (customer_id)
                                       REFERENCES customers(customer_id),

                               CONSTRAINT fk_subscription_plan
                                   FOREIGN KEY (plan_id)
                                       REFERENCES plans(plan_id)

);

-- ============================================
-- USERS
-- ============================================

CREATE TABLE users (

                       user_id                 INTEGER PRIMARY KEY,

                       customer_id             INTEGER NOT NULL,

                       first_name              VARCHAR(80),

                       last_name               VARCHAR(80),

                       email                   VARCHAR(200) UNIQUE,

                       user_role               VARCHAR(50),

                       created_at              DATE,

                       is_active               BOOLEAN,

                       CONSTRAINT fk_users_customer
                           FOREIGN KEY (customer_id)
                               REFERENCES customers(customer_id)

);

-- ============================================
-- INVOICES
-- ============================================

CREATE TABLE invoices (

                          invoice_id              INTEGER PRIMARY KEY,

                          customer_id             INTEGER NOT NULL,

                          subscription_id         INTEGER NOT NULL,

                          invoice_month           DATE,

                          issue_date              DATE,

                          due_date                DATE,

                          payment_date            DATE,

                          amount_eur              NUMERIC(12,2),

                          invoice_status          VARCHAR(30),

                          payment_method          VARCHAR(50),

                          discount_eur            NUMERIC(12,2),

                          tax_eur                 NUMERIC(12,2),

                          net_amount_eur          NUMERIC(12,2),

                          payment_terms           VARCHAR(20),

                          invoice_aging           VARCHAR(20),

                          CONSTRAINT fk_invoice_customer
                              FOREIGN KEY (customer_id)
                                  REFERENCES customers(customer_id),

                          CONSTRAINT fk_invoice_subscription
                              FOREIGN KEY (subscription_id)
                                  REFERENCES subscriptions(subscription_id)

);

-- ============================================
-- FEATURE USAGE
-- ============================================

CREATE TABLE feature_usage (

                               usage_id                INTEGER PRIMARY KEY,

                               user_id                 INTEGER NOT NULL,

                               customer_id             INTEGER NOT NULL,

                               event_date              DATE,

                               feature_name            VARCHAR(100),

                               event_count             INTEGER,

                               session_minutes         INTEGER,

                               device_type             VARCHAR(30),

                               CONSTRAINT fk_usage_user
                                   FOREIGN KEY (user_id)
                                       REFERENCES users(user_id),

                               CONSTRAINT fk_usage_customer
                                   FOREIGN KEY (customer_id)
                                       REFERENCES customers(customer_id)

);

-- ============================================
-- SUPPORT TICKETS
-- ============================================

CREATE TABLE support_tickets (

                                 ticket_id               INTEGER PRIMARY KEY,

                                 customer_id             INTEGER NOT NULL,

                                 subscription_id         INTEGER,

                                 opened_at               TIMESTAMP,

                                 resolved_at             TIMESTAMP,

                                 ticket_category         VARCHAR(100),

                                 priority                VARCHAR(30),

                                 first_response_hours    NUMERIC(10,2),

                                 resolution_hours        NUMERIC(10,2),

                                 ticket_status           VARCHAR(30),

                                 sla_met                 BOOLEAN,

                                 reopened                BOOLEAN,

                                 satisfaction_score      INTEGER,

                                 CONSTRAINT fk_ticket_customer
                                     FOREIGN KEY (customer_id)
                                         REFERENCES customers(customer_id),

                                 CONSTRAINT fk_ticket_subscription
                                     FOREIGN KEY (subscription_id)
                                         REFERENCES subscriptions(subscription_id)

);

SELECT *
           FROM plans;