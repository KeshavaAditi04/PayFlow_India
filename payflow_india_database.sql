-- CREATE DATABASE payflow_india;
USE payflow_india;

-- ==========================================
-- 1. MERCHANTS
-- ==========================================

-- CREATE TABLE merchants (
--     merchant_id VARCHAR(10) PRIMARY KEY,
--     merchant_name VARCHAR(100) NOT NULL,
--     business_category VARCHAR(50) NOT NULL,
--     city VARCHAR(50) NOT NULL,
--     registration_date DATE NOT NULL,
--     merchant_status VARCHAR(20) NOT NULL,
--     CHECK (merchant_status IN ('ACTIVE', 'INACTIVE'))
-- );


-- ==========================================
-- 2. ACQUIRING BANKS
-- ==========================================

-- CREATE TABLE acquiring_banks (
--     bank_id VARCHAR(10) PRIMARY KEY,
--     bank_name VARCHAR(100) NOT NULL,
--     bank_code VARCHAR(20) NOT NULL UNIQUE,
--     bank_type VARCHAR(30) NOT NULL,
--     bank_status VARCHAR(20) NOT NULL,
--     CHECK (bank_type IN ('PRIVATE', 'PUBLIC')),
--     CHECK (bank_status IN ('ACTIVE', 'INACTIVE'))
-- );


-- ==========================================
-- 3. PAYMENT TRANSACTIONS
-- ==========================================

-- CREATE TABLE payment_transactions (
--     transaction_id VARCHAR(20) PRIMARY KEY,
--     merchant_id VARCHAR(10) NOT NULL,
--     bank_id VARCHAR(10),
--     payment_method VARCHAR(20) NOT NULL,
--     transaction_amount DECIMAL(12,2) NOT NULL,
--     transaction_status VARCHAR(20) NOT NULL,
--     transaction_timestamp DATETIME NOT NULL,
--     bank_reference VARCHAR(50) UNIQUE,

--     FOREIGN KEY (merchant_id)
--         REFERENCES merchants(merchant_id),

--     FOREIGN KEY (bank_id)
--         REFERENCES acquiring_banks(bank_id),

--     CHECK (transaction_amount > 0),
--     CHECK (payment_method IN ('UPI', 'CARD')),
--     CHECK (transaction_status IN ('SUCCESS', 'FAILED', 'PENDING'))
-- );


-- ==========================================
-- 4. BANK SETTLEMENT BATCHES
-- ==========================================

-- CREATE TABLE bank_settlement_batches (
--     batch_id VARCHAR(20) PRIMARY KEY,
--     bank_id VARCHAR(10) NOT NULL,
--     merchant_id VARCHAR(10) NOT NULL,
--     settlement_date DATE NOT NULL,
--     batch_amount DECIMAL(14,2) NOT NULL DEFAULT 0.00,
--     batch_status VARCHAR(20) NOT NULL,
--     processed_at DATETIME,

--     FOREIGN KEY (bank_id)
--         REFERENCES acquiring_banks(bank_id),

--     FOREIGN KEY (merchant_id)
--         REFERENCES merchants(merchant_id),

--     CHECK (batch_amount >= 0),
--     CHECK (batch_status IN ('PROCESSED', 'PENDING', 'FAILED'))
-- );


-- ==========================================
-- 5. TRANSACTION SETTLEMENT MAPPING
-- ==========================================

-- CREATE TABLE transaction_settlement_mapping (
--     mapping_id INT AUTO_INCREMENT PRIMARY KEY,
--     transaction_id VARCHAR(20) NOT NULL,
--     batch_id VARCHAR(20) NOT NULL,
--     settled_amount DECIMAL(12,2) NOT NULL,
--     mapping_status VARCHAR(20) NOT NULL,
--     mapped_at DATETIME NOT NULL,

--     FOREIGN KEY (transaction_id)
--         REFERENCES payment_transactions(transaction_id),

--     FOREIGN KEY (batch_id)
--         REFERENCES bank_settlement_batches(batch_id),

--     UNIQUE (transaction_id, batch_id),

--     CHECK (settled_amount > 0),
--     CHECK (mapping_status IN ('SETTLED', 'PENDING', 'FAILED'))
-- );


-- ==========================================
-- 6. LEDGER ENTRIES
-- ==========================================

-- CREATE TABLE ledger_entries (
--     ledger_entry_id BIGINT AUTO_INCREMENT PRIMARY KEY,
--     transaction_id VARCHAR(20) NOT NULL,
--     entry_type VARCHAR(30) NOT NULL,
--     debit_amount DECIMAL(14,2) NOT NULL DEFAULT 0.00,
--     credit_amount DECIMAL(14,2) NOT NULL DEFAULT 0.00,
--     entry_timestamp DATETIME NOT NULL,
--     entry_status VARCHAR(20) NOT NULL,

--     FOREIGN KEY (transaction_id)
--         REFERENCES payment_transactions(transaction_id),

--     CHECK (debit_amount >= 0),
--     CHECK (credit_amount >= 0),

--     CHECK (
--         (debit_amount > 0 AND credit_amount = 0)
--         OR
--         (credit_amount > 0 AND debit_amount = 0)
--     ),

--     CHECK (entry_status IN ('POSTED', 'PENDING', 'REVERSED')),

--     CHECK (entry_type IN (
--         'BANK_RECEIVABLE',
--         'MERCHANT_PAYABLE',
--         'PLATFORM_FEE',
--         'GST_PAYABLE'
--     ))
-- );


-- ==========================================
-- 7. MERCHANT PAYOUTS
-- ==========================================

-- CREATE TABLE merchant_payouts (
--     payout_id VARCHAR(20) PRIMARY KEY,
--     merchant_id VARCHAR(10) NOT NULL,
--     batch_id VARCHAR(20) NOT NULL,
--     expected_amount DECIMAL(14,2) NOT NULL,
--     actual_amount DECIMAL(14,2),
--     payout_status VARCHAR(20) NOT NULL,
--     initiated_at DATETIME NOT NULL,
--     completed_at DATETIME,
--     bank_transfer_reference VARCHAR(50) UNIQUE,

--     FOREIGN KEY (merchant_id)
--         REFERENCES merchants(merchant_id),

--     FOREIGN KEY (batch_id)
--         REFERENCES bank_settlement_batches(batch_id),

--     CHECK (expected_amount >= 0),
--     CHECK (actual_amount IS NULL OR actual_amount >= 0),
--     CHECK (payout_status IN ('SUCCESS', 'FAILED', 'PENDING'))
-- );


-- ==========================================
-- 8. REFUNDS
-- ==========================================

-- CREATE TABLE refunds (
--     refund_id VARCHAR(20) PRIMARY KEY,
--     transaction_id VARCHAR(20) NOT NULL,
--     refund_amount DECIMAL(12,2) NOT NULL,
--     refund_status VARCHAR(20) NOT NULL,
--     requested_at DATETIME NOT NULL,
--     processed_at DATETIME,
--     refund_reference VARCHAR(50) UNIQUE,

--     FOREIGN KEY (transaction_id)
--         REFERENCES payment_transactions(transaction_id),

--     CHECK (refund_amount > 0),
--     CHECK (refund_status IN ('PROCESSED', 'FAILED', 'PENDING'))
-- );


-- ==========================================
-- 9. CHARGEBACKS
-- ==========================================

-- CREATE TABLE chargebacks (
--     chargeback_id VARCHAR(20) PRIMARY KEY,
--     transaction_id VARCHAR(20) NOT NULL,
--     disputed_amount DECIMAL(12,2) NOT NULL,
--     dispute_reason VARCHAR(100),
--     chargeback_status VARCHAR(20) NOT NULL,
--     opened_at DATETIME NOT NULL,
--     resolved_at DATETIME,

--     FOREIGN KEY (transaction_id)
--         REFERENCES payment_transactions(transaction_id),

--     CHECK (disputed_amount > 0),
--     CHECK (chargeback_status IN (
--         'OPEN',
--         'RESOLVED',
--         'UNDER_REVIEW'
--     ))
-- );

-- 1. MERCHANTS

-- INSERT INTO merchants (
--     merchant_id,
--     merchant_name,
--     business_category,
--     city,
--     registration_date,
--     merchant_status
-- )
-- VALUES
-- ('M001', 'FreshCart Market', 'Grocery', 'Bengaluru', '2024-01-15', 'ACTIVE'),
-- ('M002', 'Urban Threads', 'Fashion', 'Mumbai', '2024-02-10', 'ACTIVE'),
-- ('M003', 'TechNest Electronics', 'Electronics', 'Hyderabad', '2024-03-05', 'ACTIVE'),
-- ('M004', 'Daily Dose Cafe', 'Food & Beverage', 'Pune', '2024-04-12', 'ACTIVE'),
-- ('M005', 'Glow & Grace', 'Beauty', 'Delhi', '2024-05-20', 'ACTIVE'),
-- ('M006', 'BookBridge', 'Books', 'Kolkata', '2024-06-18', 'ACTIVE'),
-- ('M007', 'FitFuel Store', 'Health & Fitness', 'Chennai', '2024-07-22', 'ACTIVE'),
-- ('M008', 'HomeHaven', 'Home & Furniture', 'Jaipur', '2024-08-14', 'ACTIVE'),
-- ('M009', 'QuickBite Foods', 'Food & Beverage', 'Bengaluru', '2024-09-09', 'ACTIVE'),
-- ('M010', 'PetPal Supplies', 'Pet Supplies', 'Hyderabad', '2024-10-16', 'ACTIVE'),
-- ('M011', 'TravelTrail', 'Travel', 'Mumbai', '2024-11-11', 'ACTIVE'),
-- ('M012', 'EduSpark', 'Education', 'Pune', '2024-12-03', 'ACTIVE'),
-- ('M013', 'StyleStreet', 'Fashion', 'Gurugram', '2025-01-08', 'ACTIVE'),
-- ('M014', 'GreenBasket', 'Grocery', 'Kochi', '2025-02-19', 'ACTIVE'),
-- ('M015', 'GameGrid', 'Gaming', 'Chennai', '2025-03-25', 'INACTIVE');


-- -- 2. ACQUIRING BANKS

-- INSERT INTO acquiring_banks (
--     bank_id,
--     bank_name,
--     bank_code,
--     bank_type,
--     bank_status
-- )
-- VALUES
-- ('B001', 'Apex National Bank', 'ANB001', 'PRIVATE', 'ACTIVE'),
-- ('B002', 'Unity Commercial Bank', 'UCB002', 'PRIVATE', 'ACTIVE'),
-- ('B003', 'Bharat Public Bank', 'BPB003', 'PUBLIC', 'ACTIVE'),
-- ('B004', 'Crest Financial Bank', 'CFB004', 'PRIVATE', 'ACTIVE'),
-- ('B005', 'National Trust Bank', 'NTB005', 'PUBLIC', 'ACTIVE');


-- INSERT INTO payment_transactions (
--     transaction_id,
--     merchant_id,
--     bank_id,
--     payment_method,
--     transaction_amount,
--     transaction_status,
--     transaction_timestamp,
--     bank_reference
-- )
-- WITH RECURSIVE numbers AS (
--     SELECT 1 AS n
--     UNION ALL
--     SELECT n + 1
--     FROM numbers
--     WHERE n < 500
-- )
-- SELECT
--     CONCAT('TXN', LPAD(n, 4, '0')),
--     CONCAT('M', LPAD(1 + MOD(n * 7, 15), 3, '0')),
--     CONCAT('B', LPAD(1 + MOD(n * 3, 5), 3, '0')),
--     CASE
--         WHEN MOD(n, 10) < 7 THEN 'UPI'
--         ELSE 'CARD'
--     END,
--     ROUND(
--         100 + MOD(n * 137, 19900) + MOD(n * 17, 100) / 100,
--         2
--     ),
--     CASE
--         WHEN MOD(n, 20) < 17 THEN 'SUCCESS'
--         WHEN MOD(n, 20) < 19 THEN 'FAILED'
--         ELSE 'PENDING'
--     END,
--     DATE_ADD(
--         '2026-01-01 00:00:00',
--         INTERVAL (
--             FLOOR((n - 1) * 89 / 499) * 86400
--             + MOD(n * 7919, 86400)
--         ) SECOND
--     ),
--     CONCAT('BNKREF', LPAD(n, 5, '0'))
-- FROM numbers;

-- INSERT INTO bank_settlement_batches (
--     batch_id,
--     bank_id,
--     merchant_id,
--     settlement_date,
--     batch_amount,
--     batch_status,
--     processed_at
-- )
-- WITH periods AS (
--     SELECT 1 AS period_no,
--            DATE('2026-01-01') AS start_date,
--            DATE('2026-01-18') AS end_date
--     UNION ALL
--     SELECT 2, '2026-01-19', '2026-02-05'
--     UNION ALL
--     SELECT 3, '2026-02-06', '2026-02-23'
--     UNION ALL
--     SELECT 4, '2026-02-24', '2026-03-13'
--     UNION ALL
--     SELECT 5, '2026-03-14', '2026-03-31'
-- ),
-- batch_amounts AS (
--     SELECT
--         t.merchant_id,
--         t.bank_id,
--         p.period_no,
--         p.end_date,
--         ROUND(SUM(t.transaction_amount), 2) AS expected_amount
--     FROM payment_transactions t
--     CROSS JOIN periods p
--     WHERE t.transaction_status = 'SUCCESS'
--       AND DATE(t.transaction_timestamp)
--           BETWEEN p.start_date AND p.end_date
--     GROUP BY
--         t.merchant_id,
--         t.bank_id,
--         p.period_no,
--         p.end_date
-- ),
-- ranked_batches AS (
--     SELECT
--         *,
--         ROW_NUMBER() OVER (
--             ORDER BY
--                 CRC32(CONCAT(merchant_id, '-', period_no)),
--                 merchant_id,
--                 period_no
--         ) AS batch_rank
--     FROM batch_amounts
-- )
-- SELECT
--     CONCAT('BAT', merchant_id, 'P', period_no),
--     bank_id,
--     merchant_id,
--     end_date,
--     expected_amount,
--     CASE
--         WHEN batch_rank <= 54 THEN 'PROCESSED'
--         WHEN batch_rank <= 68 THEN 'PENDING'
--         ELSE 'FAILED'
--     END,
--     CASE
--         WHEN batch_rank <= 54
--         THEN DATE_ADD(end_date, INTERVAL 18 HOUR)
--         ELSE NULL
--     END
-- FROM ranked_batches;
-- USE payflow_india;

-- INSERT INTO transaction_settlement_mapping (
--     transaction_id,
--     batch_id,
--     settled_amount,
--     mapping_status,
--     mapped_at
-- )
-- WITH ranked_transactions AS (
--     SELECT
--         transaction_id,
--         merchant_id,
--         bank_id,
--         transaction_amount,
--         transaction_timestamp,
--         ROW_NUMBER() OVER (
--             ORDER BY transaction_id
--         ) AS transaction_rank
--     FROM payment_transactions
--     WHERE transaction_status = 'SUCCESS'
-- ),
-- selected_transactions AS (
--     SELECT
--         *,
--         CASE
--             WHEN DATE(transaction_timestamp) <= '2026-01-18' THEN 1
--             WHEN DATE(transaction_timestamp) <= '2026-02-05' THEN 2
--             WHEN DATE(transaction_timestamp) <= '2026-02-23' THEN 3
--             WHEN DATE(transaction_timestamp) <= '2026-03-13' THEN 4
--             ELSE 5
--         END AS period_no
--     FROM ranked_transactions
--     WHERE transaction_rank <= 400
-- )
-- SELECT
--     t.transaction_id,
--     b.batch_id,

--     ROUND(
--         t.transaction_amount +
--         CASE
--             WHEN t.transaction_rank BETWEEN 351 AND 400
--             THEN
--                 CASE
--                     WHEN MOD(t.transaction_rank, 2) = 0
--                     THEN 1.00
--                     ELSE -1.00
--                 END
--             ELSE 0.00
--         END,
--         2
--     ),

--     CASE b.batch_status
--         WHEN 'PROCESSED' THEN 'SETTLED'
--         WHEN 'PENDING' THEN 'PENDING'
--         WHEN 'FAILED' THEN 'FAILED'
--     END,

--     DATE_ADD(b.settlement_date, INTERVAL 12 HOUR)

-- FROM selected_transactions t
-- JOIN bank_settlement_batches b
--     ON b.merchant_id = t.merchant_id
--     AND b.bank_id = t.bank_id
--     AND b.batch_id = CONCAT(
--         'BAT',
--         t.merchant_id,
--         'P',
--         t.period_no
--     );
-- USE payflow_india;

-- INSERT INTO ledger_entries (
--     transaction_id,
--     entry_type,
--     debit_amount,
--     credit_amount,
--     entry_timestamp,
--     entry_status
-- )
-- WITH successful_transactions AS (
--     SELECT
--         transaction_id,
--         transaction_amount,
--         transaction_timestamp,
--         ROUND(transaction_amount * 0.015, 2) AS platform_fee
--     FROM payment_transactions
--     WHERE transaction_status = 'SUCCESS'
-- ),
-- calculated_entries AS (
--     SELECT
--         transaction_id,
--         transaction_amount,
--         transaction_timestamp,
--         platform_fee,
--         ROUND(platform_fee * 0.18, 2) AS gst_amount
--     FROM successful_transactions
-- )
-- SELECT
--     transaction_id,
--     'BANK_RECEIVABLE',
--     transaction_amount,
--     0.00,
--     transaction_timestamp,
--     'POSTED'
-- FROM calculated_entries

-- UNION ALL

-- SELECT
--     transaction_id,
--     'MERCHANT_PAYABLE',
--     0.00,
--     ROUND(transaction_amount - platform_fee - gst_amount, 2),
--     transaction_timestamp,
--     'POSTED'
-- FROM calculated_entries

-- UNION ALL

-- SELECT
--     transaction_id,
--     'PLATFORM_FEE',
--     0.00,
--     platform_fee,
--     transaction_timestamp,
--     'POSTED'
-- FROM calculated_entries

-- UNION ALL

-- SELECT
--     transaction_id,
--     'GST_PAYABLE',
--     0.00,
--     gst_amount,
--     transaction_timestamp,
--     'POSTED'
-- FROM calculated_entries;
-- USE payflow_india;

-- INSERT INTO merchant_payouts (
--     payout_id,
--     merchant_id,
--     batch_id,
--     expected_amount,
--     actual_amount,
--     payout_status,
--     initiated_at,
--     completed_at,
--     bank_transfer_reference
-- )
-- WITH eligible_batches AS (
--     SELECT
--         b.batch_id,
--         b.merchant_id,
--         b.settlement_date,
--         ROUND(SUM(l.credit_amount), 2) AS expected_amount,
--         ROW_NUMBER() OVER (
--             ORDER BY b.settlement_date, b.merchant_id
--         ) AS payout_rank
--     FROM bank_settlement_batches b
--     JOIN payment_transactions t
--         ON t.merchant_id = b.merchant_id
--        AND t.bank_id = b.bank_id
--        AND t.transaction_status = 'SUCCESS'
--        AND DATE(t.transaction_timestamp) BETWEEN
--            CASE
--                WHEN b.batch_id LIKE '%P1' THEN '2026-01-01'
--                WHEN b.batch_id LIKE '%P2' THEN '2026-01-19'
--                WHEN b.batch_id LIKE '%P3' THEN '2026-02-06'
--                WHEN b.batch_id LIKE '%P4' THEN '2026-02-24'
--                ELSE '2026-03-14'
--            END
--            AND b.settlement_date
--     JOIN ledger_entries l
--         ON l.transaction_id = t.transaction_id
--        AND l.entry_type = 'MERCHANT_PAYABLE'
--     WHERE b.batch_status = 'PROCESSED'
--     GROUP BY
--         b.batch_id,
--         b.merchant_id,
--         b.settlement_date
-- ),
-- selected_payouts AS (
--     SELECT *
--     FROM eligible_batches
--     WHERE payout_rank <= 37
-- )
-- SELECT
--     CONCAT('PAY', LPAD(payout_rank, 3, '0')),
--     merchant_id,
--     batch_id,
--     expected_amount,
--     CASE
--         WHEN payout_rank <= 28 THEN
--             ROUND(
--                 expected_amount -
--                 CASE WHEN payout_rank <= 4 THEN 250.00 ELSE 0.00 END,
--                 2
--             )
--         ELSE NULL
--     END,
--     CASE
--         WHEN payout_rank <= 28 THEN 'SUCCESS'
--         WHEN payout_rank <= 32 THEN 'FAILED'
--         ELSE 'PENDING'
--     END,
--     DATE_ADD(settlement_date, INTERVAL 1 DAY),
--     CASE
--         WHEN payout_rank <= 28
--         THEN DATE_ADD(settlement_date, INTERVAL 2 DAY)
--         ELSE NULL
--     END,
--     CASE
--         WHEN payout_rank <= 28
--         THEN CONCAT('TRF', LPAD(payout_rank, 5, '0'))
--         ELSE NULL
--     END
-- FROM selected_payouts;
-- USE payflow_india;

-- INSERT INTO refunds (
--     refund_id,
--     transaction_id,
--     refund_amount,
--     refund_status,
--     requested_at,
--     processed_at,
--     refund_reference
-- )

-- WITH selected_transactions AS (
--     SELECT
--         transaction_id,
--         transaction_amount,
--         transaction_timestamp,

--         ROW_NUMBER() OVER (
--             ORDER BY transaction_timestamp, transaction_id
--         ) AS refund_rank

--     FROM payment_transactions
--     WHERE transaction_status = 'SUCCESS'
-- )

-- SELECT
--     CONCAT('REF', LPAD(refund_rank, 3, '0')),

--     transaction_id,

--     ROUND(transaction_amount * 0.50, 2),

--     CASE
--         WHEN refund_rank <= 16 THEN 'PROCESSED'
--         WHEN refund_rank <= 21 THEN 'FAILED'
--         ELSE 'PENDING'
--     END,

--     DATE_ADD(transaction_timestamp, INTERVAL 1 DAY),

--     CASE
--         WHEN refund_rank <= 16
--         THEN DATE_ADD(transaction_timestamp, INTERVAL 2 DAY)
--         ELSE NULL
--     END,

--     CASE
--         WHEN refund_rank <= 16
--         THEN CONCAT('RFD', LPAD(refund_rank, 5, '0'))
--         ELSE NULL
--     END

-- FROM selected_transactions
-- WHERE refund_rank <= 24;
-- USE payflow_india;

-- INSERT INTO chargebacks (
--     chargeback_id,
--     transaction_id,
--     disputed_amount,
--     dispute_reason,
--     chargeback_status,
--     opened_at,
--     resolved_at
-- )

-- WITH ranked_transactions AS (
--     SELECT
--         t.transaction_id,
--         t.transaction_amount,
--         t.transaction_timestamp,

--         ROW_NUMBER() OVER (
--             ORDER BY t.transaction_timestamp, t.transaction_id
--         ) AS transaction_rank

--     FROM payment_transactions t

--     WHERE t.transaction_status = 'SUCCESS'
--       AND NOT EXISTS (
--           SELECT 1
--           FROM refunds r
--           WHERE r.transaction_id = t.transaction_id
--       )
-- ),

-- selected_transactions AS (
--     SELECT *
--     FROM ranked_transactions
--     WHERE transaction_rank IN (25, 50, 75, 100, 125)
-- )

-- SELECT
--     CONCAT('CBK', LPAD(
--         ROW_NUMBER() OVER (ORDER BY transaction_rank), 3, '0'
--     )),

--     transaction_id,

--     transaction_amount,

--     CASE transaction_rank
--         WHEN 25 THEN 'Product not received'
--         WHEN 50 THEN 'Duplicate payment'
--         WHEN 75 THEN 'Service not provided'
--         WHEN 100 THEN 'Unauthorized transaction'
--         WHEN 125 THEN 'Incorrect amount charged'
--     END,

--     CASE
--         WHEN transaction_rank IN (25, 50) THEN 'RESOLVED'
--         WHEN transaction_rank IN (75, 100) THEN 'OPEN'
--         ELSE 'UNDER_REVIEW'
--     END,

--     DATE_ADD(transaction_timestamp, INTERVAL 3 DAY),

--     CASE
--         WHEN transaction_rank IN (25, 50)
--         THEN DATE_ADD(transaction_timestamp, INTERVAL 10 DAY)
--         ELSE NULL
--     END

-- FROM selected_transactions;