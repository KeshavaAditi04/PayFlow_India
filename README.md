# PayFlow India — Payment Gateway & Settlement Reconciliation Analysis

## Project Overview

PayFlow India is a SQL-based business intelligence project that simulates the operations of an Indian payment gateway. The project analyses payment transactions, bank settlement reconciliation, merchant payouts, refunds, chargebacks, and financial ledger integrity.

Built using **MySQL 8.0**, this project focuses on identifying transaction failures, settlement discrepancies, payout shortfalls, and operational risks through structured SQL analysis.

The objective is to transform raw transactional data into actionable business insights that can support financial monitoring, operational efficiency, and decision-making.

## Business Problem

Payment gateways process transactions across multiple payment methods, merchants, and acquiring banks. However, successful payment processing does not automatically guarantee accurate settlement or timely merchant payouts.

This project investigates key operational questions:

- How effectively are transactions being processed?
- Which payment methods and merchant categories demonstrate weaker performance?
- Are bank settlement amounts accurately matching successful transactions?
- Which settlement batches remain pending or have failed?
- Are merchants receiving their expected payout amounts?
- What patterns exist in refunds and chargebacks?
- Do financial ledger entries remain balanced?

## Technology Stack

- **Database:** MySQL 8.0
- **Query Language:** SQL
- **Analysis Techniques:** Aggregations, Joins, Subqueries, CASE expressions, Conditional Aggregation, Date Functions, Financial Reconciliation
- **Documentation:** Markdown
- **Version Control:** Git and GitHub

## Dataset Overview

The project uses simulated payment gateway data covering **January–March 2026**.

| Entity | Records |
|---|---:|
| Merchants | 15 |
| Acquiring Banks | 5 |
| Payment Transactions | 500 |
| Bank Settlement Batches | 75 |
| Transaction Settlement Mappings | 400 |
| Ledger Entries | 1,700 |
| Merchant Payouts | 37 |
| Refunds | 24 |
| Chargebacks | 5 |
| **Total Records** | **2,761** |

The database contains nine relational tables designed to represent interconnected payment gateway operations.

## Key Analysis Areas

### 1. Transaction Performance
- Payment method-wise transaction analysis.
- Transaction status distribution.
- Monthly transaction performance.
- Merchant and business category performance.
- Acquiring bank performance.

### 2. Settlement Reconciliation
- Exact settlement matching.
- Identification of amount mismatches.
- Detection of unmatched successful transactions.
- Gross and net settlement discrepancy analysis.
- Bank-wise settlement batch monitoring.

### 3. Merchant Payout Analysis
- Successful, failed, and pending payout monitoring.
- Expected versus actual payout comparison.
- Identification of successful payouts with shortfalls.

### 4. Refund & Chargeback Analysis
- Refund status and value distribution.
- Merchant-wise refund analysis.
- Chargeback status and disputed amount monitoring.

### 5. Financial Ledger Validation
- Transaction-level debit and credit validation.
- Ledger account breakdown.
- Platform fee and GST analysis.
- Identification of unbalanced transactions.

### 6. Executive Dashboard Query
A consolidated SQL query brings together key operational metrics across transactions, settlement batches, payouts, refunds, chargebacks, and ledger entries.

## Key Business Findings

### Transaction Performance

- 500 transactions were analysed, with a total transaction value of **₹46,72,497.50**.
- 425 transactions were successful, resulting in an overall success rate of **85%**.
- UPI recorded a 100% success rate across 350 transactions.
- Card payments recorded a 50% success rate, with 50 failed and 25 pending transactions out of 150.
- Monthly transaction performance showed a gradual decline in success rate from 86.21% in January to 84.02% in March.

### Settlement Reconciliation

Out of 425 successful transactions:

| Reconciliation Status | Transactions |
|---|---:|
| Exact Match | 350 |
| Amount Mismatch | 50 |
| Unmatched | 25 |

- 82.35% of successful transactions were exactly reconciled.
- 11.76% had settlement amount discrepancies.
- 5.88% had no matching settlement record.
- The 50 mismatched transactions produced a gross discrepancy of ₹50, despite a net discrepancy of ₹0.

### Settlement Batch Performance

- 75 settlement batches were analysed.
- 54 batches were processed.
- 14 remained pending.
- 7 failed.
- The total value represented across all batches was ₹39,84,113.

### Merchant Payouts

- 37 payouts were recorded.
- 28 were successful, 4 failed, and 5 remained pending.
- Four successful payouts had a combined shortfall of **₹1,000** compared with their expected amounts.

### Refunds & Chargebacks

- 24 refunds were recorded, amounting to ₹23,399.60.
- 16 refunds were processed, 5 failed, and 3 remained pending.
- 5 chargebacks represented a total disputed amount of ₹59,103.41.

### Ledger Integrity

- 425 successful transactions were checked for ledger balance.
- All 425 transactions had balanced debit and credit entries.
- Total debits and credits both amounted to **₹39,84,113**.
- The ledger contained no unbalanced transactions in the analysed dataset.

## Business Recommendations

Based on the analysis, the following operational improvements are recommended:

1. **Investigate Card Payment Failures:** Review card payment processing and identify potential causes behind the lower success rate.
2. **Strengthen Settlement Reconciliation:** Investigate the 50 amount mismatches and 25 unmatched transactions to improve settlement accuracy.
3. **Monitor Pending and Failed Batches:** Introduce systematic follow-ups and exception tracking for delayed or unsuccessful settlement batches.
4. **Improve Payout Controls:** Investigate successful payouts with shortfalls to ensure merchants receive the correct amounts.
5. **Strengthen Refund Monitoring:** Track failed and pending refunds to improve resolution and customer experience.
6. **Review Chargeback Exposure:** Monitor open and under-review disputes to reduce potential financial and operational risks.
7. **Maintain Ledger Integrity:** Continue transaction-level debit and credit validation as part of financial control procedures.

## Repository Structure

```text
PayFlow_India/
│
├── payflow_india_database.sql
├── payflow_india_analysis.sql
├── payflow_business_insights.md
└── README.md
```

| File | Description |
|---|---|
| `payflow_india_database.sql` | Database creation, table structures, and simulated data |
| `payflow_india_analysis.sql` | 18 analytical SQL queries |
| `payflow_business_insights.md` | Detailed business findings and recommendations |
| `README.md` | Project overview and documentation |

## How to Run the Project

1. Install MySQL 8.0 or a compatible version.
2. Open MySQL Workbench.
3. Execute `payflow_india_database.sql` to create and populate the database.
4. Open `payflow_india_analysis.sql`.
5. Execute the analytical queries to explore the results.

**Note:** Execute the database setup script only when creating a fresh project database. It is not necessary to rerun it when the database is already populated.

## Project Disclaimer

This project uses simulated data created for educational and portfolio purposes. The findings represent the behaviour of the simulated dataset and should not be interpreted as actual financial performance or operational data from a real payment gateway.

## Author

**Aditi Das**

Aspiring Data Analyst | SQL | Python | Power BI | Excel

[GitHub Profile](https://github.com/KeshavaAditi04)

---

*This project demonstrates practical SQL skills in relational data analysis, financial reconciliation, operational monitoring, and business insight generation.*