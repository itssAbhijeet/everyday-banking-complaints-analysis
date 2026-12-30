# Improving the Everyday Banking Experience

Analysis of 59,306 public customer complaints about JPMorgan Chase (2023–2025), ending in a tested-first recommendation for deposit and debit card problems.

## Key findings

- Complaints rose from 19,233 in 2024 to 24,458 in 2025 (+27.2%).
- Checking and savings accounts are the largest product (22,108, or 37%).
- Within "Managing an account", two issues make up 61%: deposits and withdrawals (4,823) and debit or ATM card problems (2,884).
- Debit or ATM card complaints grew 49% from 2023 to 2025, against 33% for all account management.
- More than 8 in 10 complaints on these two issues closed without money or other relief.

## Recommendation

1. A guided claim form that asks for every needed detail up front.
2. A plain-language decision message with the evidence used and the next step.
3. A claim status tracker, after the first two are piloted.

Full details: [recommendation.pdf](recommendation.pdf) and [slides.pdf](slides.pdf).

## Dashboard

![Overview](overview.png)

![Focus area](focus_area.png)

## Process map

A typical dispute flow based on Regulation E. It is not the bank's internal process. Red steps are possible pain points to test.

<img src="process_map.png" alt="Dispute process map" width="400">

## Tools

- **Python (pandas):** cleaning, and merging renamed product categories
- **MySQL:** analysis using CTEs and window functions
- **Power BI (DAX):** two-page dashboard

## Files

| File | What it is |
| --- | --- |
| `complaints.ipynb` | Cleaning and loading to MySQL |
| `jpm_queries.sql` | SQL analysis |
| `jpm_dashboard.pbix` | Power BI dashboard |
| `recommendation.pdf` | Problem, fixes, success measures, risks |
| `slides.pdf` | Presentation |

## Data

[CFPB Consumer Complaint Database](https://www.consumerfinance.gov/data-research/consumer-complaints/search/). Filter: company JPMORGAN CHASE & CO., date received 01-01-2023 to 31-12-2025. Export as CSV and save it as `complaints.csv` next to the notebook. The raw data is not included here.

## Limits

- Complaints are customers' accounts and are not proof that the bank was at fault.
- Counts are not adjusted for the number of customers or transactions.
- The data shows where complaints are, not why they happen.
- This is an independent student project using public data only.
