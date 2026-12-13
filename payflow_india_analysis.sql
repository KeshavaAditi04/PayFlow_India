USE payflow_india;

-- Q1: Transaction Performance by Payment Method and Status

-- SELECT
--     payment_method,
--     transaction_status,

--     COUNT(*) AS total_transactions,

--     ROUND(SUM(transaction_amount), 2) AS total_transaction_value,

--     ROUND(AVG(transaction_amount), 2) AS average_transaction_value,

--     ROUND(MIN(transaction_amount), 2) AS minimum_transaction_value,

--     ROUND(MAX(transaction_amount), 2) AS maximum_transaction_value

-- FROM payment_transactions

-- GROUP BY
--     payment_method,
--     transaction_status

-- ORDER BY
--     payment_method,
--     transaction_status;

-- Q2: Monthly Transaction Performance

-- SELECT
--     DATE_FORMAT(transaction_timestamp, '%Y-%m') AS transaction_month,

--     payment_method,

--     transaction_status,

--     COUNT(*) AS total_transactions,

--     ROUND(SUM(transaction_amount), 2) AS total_transaction_value

-- FROM payment_transactions

-- GROUP BY
--     DATE_FORMAT(transaction_timestamp, '%Y-%m'),
--     payment_method,
--     transaction_status

-- ORDER BY
--     transaction_month,
--     payment_method,
--     transaction_status;
-- Q3: Merchant Transaction Performance

-- SELECT
--     m.merchant_id,
--     m.merchant_name,
--     m.business_category,

--     COUNT(t.transaction_id) AS total_transactions,

--     SUM(t.transaction_status = 'SUCCESS') AS successful_transactions,

--     SUM(t.transaction_status = 'FAILED') AS failed_transactions,

--     SUM(t.transaction_status = 'PENDING') AS pending_transactions,

--     ROUND(SUM(t.transaction_amount), 2) AS total_transaction_value,

--     ROUND(
--         SUM(
--             CASE
--                 WHEN t.transaction_status = 'SUCCESS'
--                 THEN t.transaction_amount
--                 ELSE 0
--             END
--         ),
--         2
--     ) AS successful_transaction_value

-- FROM merchants m

-- JOIN payment_transactions t
--     ON m.merchant_id = t.merchant_id

-- GROUP BY
--     m.merchant_id,
--     m.merchant_name,
--     m.business_category

-- ORDER BY
--     successful_transaction_value DESC;
-- Q4: Business Category Performance

-- SELECT
--     m.business_category,

--     COUNT(t.transaction_id) AS total_transactions,

--     SUM(t.transaction_status = 'SUCCESS') AS successful_transactions,

--     SUM(t.transaction_status = 'FAILED') AS failed_transactions,

--     SUM(t.transaction_status = 'PENDING') AS pending_transactions,

--     ROUND(
--         SUM(t.transaction_status = 'SUCCESS') * 100.0
--         / COUNT(t.transaction_id),
--         2
--     ) AS success_rate,

--     ROUND(
--         SUM(
--             CASE
--                 WHEN t.transaction_status = 'SUCCESS'
--                 THEN t.transaction_amount
--                 ELSE 0
--             END
--         ),
--         2
--     ) AS successful_transaction_value

-- FROM merchants m

-- JOIN payment_transactions t
--     ON m.merchant_id = t.merchant_id

-- GROUP BY
--     m.business_category

-- ORDER BY
--     successful_transaction_value DESC;
-- Q5: Acquiring Bank Transaction Performance

-- SELECT
--     b.bank_id,
--     b.bank_name,
--     b.bank_type,

--     COUNT(t.transaction_id) AS total_transactions,

--     SUM(t.transaction_status = 'SUCCESS') AS successful_transactions,

--     SUM(t.transaction_status = 'FAILED') AS failed_transactions,

--     SUM(t.transaction_status = 'PENDING') AS pending_transactions,

--     ROUND(
--         SUM(t.transaction_status = 'SUCCESS') * 100.0
--         / COUNT(t.transaction_id),
--         2
--     ) AS success_rate,

--     ROUND(
--         SUM(
--             CASE
--                 WHEN t.transaction_status = 'SUCCESS'
--                 THEN t.transaction_amount
--                 ELSE 0
--             END
--         ),
--         2
--     ) AS successful_transaction_value

-- FROM acquiring_banks b

-- JOIN payment_transactions t
--     ON b.bank_id = t.bank_id

-- GROUP BY
--     b.bank_id,
--     b.bank_name,
--     b.bank_type

-- ORDER BY
--     success_rate DESC,
--     successful_transaction_value DESC;
-- Q6: Settlement Reconciliation Overview

-- SELECT
--     CASE
--         WHEN m.mapping_id IS NULL THEN 'UNMATCHED'

--         WHEN m.settled_amount = t.transaction_amount
--             THEN 'EXACT MATCH'

--         ELSE 'AMOUNT MISMATCH'
--     END AS reconciliation_status,

--     COUNT(*) AS total_transactions,

--     ROUND(SUM(t.transaction_amount), 2)
--         AS transaction_amount,

--     ROUND(SUM(m.settled_amount), 2)
--         AS bank_settled_amount,

--     ROUND(
--         SUM(
--             CASE
--                 WHEN m.mapping_id IS NULL THEN 0
--                 ELSE m.settled_amount - t.transaction_amount
--             END
--         ),
--         2
--     ) AS net_difference

-- FROM payment_transactions t

-- LEFT JOIN transaction_settlement_mapping m
--     ON t.transaction_id = m.transaction_id

-- WHERE t.transaction_status = 'SUCCESS'

-- GROUP BY
--     reconciliation_status

-- ORDER BY
--     reconciliation_status;
-- Q7: Settlement Mismatch Exposure

-- SELECT
--     COUNT(*) AS total_mismatched_transactions,

--     SUM(
--         m.settled_amount > t.transaction_amount
--     ) AS overstated_transactions,

--     SUM(
--         m.settled_amount < t.transaction_amount
--     ) AS understated_transactions,

--     ROUND(
--         SUM(
--             ABS(m.settled_amount - t.transaction_amount)
--         ),
--         2
--     ) AS gross_discrepancy,

--     ROUND(
--         SUM(m.settled_amount - t.transaction_amount),
--         2
--     ) AS net_discrepancy

-- FROM payment_transactions t

-- JOIN transaction_settlement_mapping m
--     ON t.transaction_id = m.transaction_id

-- WHERE t.transaction_status = 'SUCCESS'
--   AND m.settled_amount <> t.transaction_amount;
-- Q8: Settlement Batch Performance

-- SELECT
--     batch_status,

--     COUNT(*) AS total_batches,

--     COUNT(DISTINCT merchant_id) AS merchants_involved,

--     COUNT(DISTINCT bank_id) AS banks_involved,

--     ROUND(SUM(batch_amount), 2) AS total_batch_value,

--     ROUND(AVG(batch_amount), 2) AS average_batch_value

-- FROM bank_settlement_batches

-- GROUP BY batch_status

-- ORDER BY
--     CASE batch_status
--         WHEN 'PROCESSED' THEN 1
--         WHEN 'PENDING' THEN 2
--         WHEN 'FAILED' THEN 3
--     END;
-- Q9: Settlement Performance by Acquiring Bank

-- SELECT
--     b.bank_id,
--     b.bank_name,

--     COUNT(s.batch_id) AS total_batches,

--     SUM(s.batch_status = 'PROCESSED') AS processed_batches,

--     SUM(s.batch_status = 'PENDING') AS pending_batches,

--     SUM(s.batch_status = 'FAILED') AS failed_batches,

--     ROUND(
--         SUM(
--             CASE
--                 WHEN s.batch_status = 'PROCESSED'
--                 THEN s.batch_amount
--                 ELSE 0
--             END
--         ),
--         2
--     ) AS processed_value,

--     ROUND(
--         SUM(
--             CASE
--                 WHEN s.batch_status = 'PENDING'
--                 THEN s.batch_amount
--                 ELSE 0
--             END
--         ),
--         2
--     ) AS pending_value,

--     ROUND(
--         SUM(
--             CASE
--                 WHEN s.batch_status = 'FAILED'
--                 THEN s.batch_amount
--                 ELSE 0
--             END
--         ),
--         2
--     ) AS failed_value

-- FROM acquiring_banks b

-- JOIN bank_settlement_batches s
--     ON b.bank_id = s.bank_id

-- GROUP BY
--     b.bank_id,
--     b.bank_name

-- ORDER BY
--     failed_value DESC;
-- Q10: Merchant Payout Performance

-- SELECT
--     payout_status,

--     COUNT(*) AS total_payouts,

--     COUNT(DISTINCT merchant_id) AS merchants_affected,

--     ROUND(SUM(expected_amount), 2) AS expected_amount,

--     ROUND(SUM(actual_amount), 2) AS actual_amount,

--     ROUND(
--         SUM(expected_amount - actual_amount),
--         2
--     ) AS payout_difference

-- FROM merchant_payouts

-- GROUP BY payout_status

-- ORDER BY payout_status;
-- Q11: Identify Merchant Payout Shortfalls

-- SELECT
--     p.payout_id,
--     p.merchant_id,
--     m.merchant_name,
--     p.payout_status,
--     p.expected_amount,
--     p.actual_amount,

--     ROUND(
--         p.expected_amount - p.actual_amount,
--         2
--     ) AS shortfall

-- FROM merchant_payouts p

-- JOIN merchants m
--     ON p.merchant_id = m.merchant_id

-- WHERE p.payout_status = 'SUCCESS'
--   AND p.actual_amount < p.expected_amount

-- ORDER BY shortfall DESC;
-- Q12: Refund Performance by Status

-- SELECT
--     refund_status,

--     COUNT(*) AS total_refunds,

--     COUNT(DISTINCT transaction_id)
--         AS affected_transactions,

--     ROUND(SUM(refund_amount), 2)
--         AS total_refund_amount,

--     ROUND(AVG(refund_amount), 2)
--         AS average_refund_amount

-- FROM refunds

-- GROUP BY refund_status

-- ORDER BY refund_status;
-- Q13: Refund Performance by Merchant

-- SELECT
--     m.merchant_id,
--     m.merchant_name,

--     COUNT(r.transaction_id) AS total_refunds,

--     SUM(r.refund_status = 'PROCESSED')
--         AS processed_refunds,

--     SUM(r.refund_status = 'FAILED')
--         AS failed_refunds,

--     SUM(r.refund_status = 'PENDING')
--         AS pending_refunds,

--     ROUND(SUM(r.refund_amount), 2)
--         AS total_refund_amount

-- FROM refunds r

-- JOIN payment_transactions t
--     ON r.transaction_id = t.transaction_id

-- JOIN merchants m
--     ON t.merchant_id = m.merchant_id

-- GROUP BY
--     m.merchant_id,
--     m.merchant_name

-- ORDER BY total_refund_amount DESC;
-- Q14: Chargeback Analysis by Status

-- SELECT
--     chargeback_status,

--     COUNT(*) AS total_chargebacks,

--     COUNT(DISTINCT transaction_id)
--         AS affected_transactions,

--     ROUND(SUM(disputed_amount), 2)
--         AS total_disputed_amount,

--     ROUND(AVG(disputed_amount), 2)
--         AS average_disputed_amount

-- FROM chargebacks

-- GROUP BY chargeback_status

-- ORDER BY chargeback_status;
-- Q15: Ledger Integrity Check

-- SELECT
--     COUNT(*) AS total_transactions_checked,

--     SUM(
--         CASE
--             WHEN debit_total = credit_total THEN 1
--             ELSE 0
--         END
--     ) AS balanced_transactions,

--     SUM(
--         CASE
--             WHEN debit_total <> credit_total THEN 1
--             ELSE 0
--         END
--     ) AS unbalanced_transactions,

--     ROUND(SUM(debit_total), 2) AS total_debits,

--     ROUND(SUM(credit_total), 2) AS total_credits

-- FROM (
--     SELECT
--         transaction_id,
--         SUM(debit_amount) AS debit_total,
--         SUM(credit_amount) AS credit_total

--     FROM ledger_entries

--     GROUP BY transaction_id
-- ) AS ledger_check;
-- Q16: Platform Fee and GST Analysis

-- SELECT
--     COUNT(DISTINCT transaction_id)
--         AS transactions_processed,

--     ROUND(
--         SUM(
--             CASE
--                 WHEN entry_type = 'BANK_RECEIVABLE'
--                 THEN debit_amount
--                 ELSE 0
--             END
--         ), 2
--     ) AS total_bank_receivable,

--     ROUND(
--         SUM(
--             CASE
--                 WHEN entry_type = 'MERCHANT_PAYABLE'
--                 THEN credit_amount
--                 ELSE 0
--             END
--         ), 2
--     ) AS total_merchant_payable,

--     ROUND(
--         SUM(
--             CASE
--                 WHEN entry_type = 'PLATFORM_FEE'
--                 THEN credit_amount
--                 ELSE 0
--             END
--         ), 2
--     ) AS total_platform_fees,

--     ROUND(
--         SUM(
--             CASE
--                 WHEN entry_type = 'GST_PAYABLE'
--                 THEN credit_amount
--                 ELSE 0
--             END
--         ), 2
--     ) AS total_gst_payable

-- FROM ledger_entries;
-- Q17: Inactive Merchant Transaction Activity

-- SELECT
--     merchant_id,

--     COUNT(*) AS total_transactions,

--     SUM(transaction_status = 'SUCCESS')
--         AS successful_transactions,

--     SUM(transaction_status = 'FAILED')
--         AS failed_transactions,

--     SUM(transaction_status = 'PENDING')
--         AS pending_transactions

-- FROM payment_transactions

-- WHERE merchant_id = 'M015'

-- GROUP BY merchant_id;
-- Q18: Overall PayFlow Performance Dashboard

-- SELECT

--     -- Transaction Performance
--     (SELECT COUNT(*)
--      FROM payment_transactions)
--         AS total_transactions,

--     (SELECT SUM(transaction_status = 'SUCCESS')
--      FROM payment_transactions)
--         AS successful_transactions,

--     (SELECT SUM(transaction_status = 'FAILED')
--      FROM payment_transactions)
--         AS failed_transactions,

--     (SELECT SUM(transaction_status = 'PENDING')
--      FROM payment_transactions)
--         AS pending_transactions,

--     -- Settlement Performance
--     (SELECT COUNT(*)
--      FROM bank_settlement_batches)
--         AS total_settlement_batches,

--     (SELECT SUM(batch_status = 'PROCESSED')
--      FROM bank_settlement_batches)
--         AS processed_batches,

--     (SELECT SUM(batch_status = 'PENDING')
--      FROM bank_settlement_batches)
--         AS pending_batches,

--     (SELECT SUM(batch_status = 'FAILED')
--      FROM bank_settlement_batches)
--         AS failed_batches,

--     -- Merchant Payout Performance
--     (SELECT COUNT(*)
--      FROM merchant_payouts)
--         AS total_payouts,

--     (SELECT SUM(payout_status = 'SUCCESS')
--      FROM merchant_payouts)
--         AS successful_payouts,

--     (SELECT SUM(payout_status = 'FAILED')
--      FROM merchant_payouts)
--         AS failed_payouts,

--     (SELECT SUM(payout_status = 'PENDING')
--      FROM merchant_payouts)
--         AS pending_payouts,

--     (SELECT ROUND(
--         SUM(
--             CASE
--                 WHEN payout_status = 'SUCCESS'
--                 THEN expected_amount - actual_amount
--                 ELSE 0
--             END
--         ), 2
--      )
--      FROM merchant_payouts)
--         AS successful_payout_shortfall,

--     -- Refund Performance
--     (SELECT COUNT(*)
--      FROM refunds)
--         AS total_refunds,

--     (SELECT SUM(refund_status = 'PROCESSED')
--      FROM refunds)
--         AS processed_refunds,

--     (SELECT ROUND(SUM(refund_amount), 2)
--      FROM refunds)
--         AS total_refund_amount,

--     -- Chargeback Performance
--     (SELECT COUNT(*)
--      FROM chargebacks)
--         AS total_chargebacks,

--     (SELECT ROUND(SUM(disputed_amount), 2)
--      FROM chargebacks)
--         AS total_disputed_amount,

--     -- Ledger Integrity
--     (SELECT COUNT(DISTINCT transaction_id)
--      FROM ledger_entries)
--         AS ledger_transactions,

--     (SELECT ROUND(SUM(debit_amount), 2)
--      FROM ledger_entries)
--         AS total_debits,

--     (SELECT ROUND(SUM(credit_amount), 2)
--      FROM ledger_entries)
--         AS total_credits;