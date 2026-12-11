# Credit Risk Analysis (SQL + Power BI)

SQL analysis of a 32,475-loan portfolio to find which borrower and loan factors drive default, visualised in a Power BI dashboard and turned into a points-based risk scorecard.

## Situation
Roughly **22%** of loans in the portfolio end in default. Each default means lost principal and interest, but there was no single view of which factors actually predict default.

## Approach
1. **Cleaning (MySQL):** converted blank strings to `NULL` and loaded the data into a typed `credit_risk` table.
2. **Segmentation:** calculated the default rate (`loan_status = 1`) by age band, income band, home ownership, employment length, loan intent, interest-rate band, loan-to-income ratio and previous default on file.
3. **Dashboard (Power BI):** KPI cards, default rate by loan-to-income status and by interest rate, and a decomposition tree of defaulters.
4. **Scorecard:** six factors scored 1 to 3 points each (total 6 to 18). 9 or less is Low risk, 10 to 13 is Medium, 14 or more is High.

## Key findings
- **Age and income barely matter.** Default rates differ by about one percentage point across their groups.
- **Renters default far more:** 31.55%, against 12.57% for mortgage holders and 7.32% for owners.
- **Employment length:** not employed 27.98%, employed 1 to 10 years 21.14%, over 10 years 16.20%.
- **Loan above 60% of income** is rare (51 borrowers, 0.16%) but over **78%** of them defaulted, so it suits a hard decline rule.

## Risk scorecard
| Factor | High risk | Medium risk | Low risk |
|---|---|---|---|
| Loan intent | Debt consolidation, medical | Personal, home improvement | Education, venture |
| Home ownership | Rent & others | Mortgage | Own |
| Employment length | Not employed | 1 to 10 years | Over 10 years |
| Interest rate | Above 18% | 12% to 18% | Up to 11% |
| Loan % of income | Above 28% | 28% to 60% | Below 28% |
| Previous default | Yes | Mostly no | No |
| **Share of borrowers** | 10.83% | 61.87% | 27.30% |
| **Default rate** | 46.19% | 25.22% | 4.56% |
| **Recommended action** | Decline or reprice | Approve with closer pricing | Approve on standard terms |

## Dashboard
![Credit risk dashboard](photo_5827862564879143503_y.jpg)

## Files
| File | What it is |
|---|---|
| [Credit_risk_analysis.sql](Credit_risk_analysis.sql) | Cleaning and analysis queries (MySQL) |
| [credit_risk_messy_cleaned.csv](credit_risk_messy_cleaned.csv) | Cleaned dataset (32,475 loans) |
| [Credit Risk Report.docx](Credit%20Risk%20Report.docx) | Written report: situation, complication, resolution |
| `photo_5827862564879143503_y.jpg` | Power BI dashboard screenshot |

## Tools
MySQL · Power BI · Microsoft Word
