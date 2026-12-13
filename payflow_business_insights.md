# PayFlow India — Business Insights & Recommendations

## Project Overview

PayFlow India is a simulated payment gateway settlement reconciliation project designed to analyse transaction performance, bank settlements, merchant payouts, refunds, chargebacks and financial ledger integrity.

The dataset contains 500 payment transactions across 15 merchants and five acquiring banks, covering January–March 2026.

## Key Findings

1. **Payment performance:** The overall transaction success rate was 85%. UPI achieved 100% success, while card payments achieved 50%.
2. **Settlement reconciliation:** Of 425 successful transactions, 350 were exact matches, 50 had amount discrepancies and 25 were unmatched.
3. **Settlement operations:** 54 of 75 settlement batches were processed. The remaining 21 batches were pending or failed.
4. **Merchant payouts:** Four successful payouts had a combined shortfall of ₹1,000.
5. **Refunds:** 16 of 24 refunds were processed, while eight were failed or pending.
6. **Chargebacks:** Five chargebacks represented ₹59,103.41 in disputed value.
7. **Financial integrity:** All 425 successful transactions had balanced ledger entries, with total debits and credits of ₹39,84,113.00 each.
8. **Merchant controls:** An inactive merchant had 34 recorded transactions, indicating a potential merchant-status control issue.

## Business Recommendations

- Investigate card payment failures and bank-specific performance.
- Improve automated settlement reconciliation and exception handling.
- Monitor merchant payout discrepancies.
- Reduce failed and delayed refund cases.
- Prioritise open chargeback investigations.
- Strengthen merchant activation and deactivation controls.
- Maintain automated double-entry ledger validation.

## Conclusion

The analysis demonstrates how SQL can support payment operations through transaction monitoring, settlement reconciliation, financial discrepancy detection and operational risk identification.

The project highlights the importance of accurate financial records, automated controls and timely exception resolution in payment gateway operations.

*Note: All findings are based on simulated project data and should not be interpreted as actual payment industry performance.*