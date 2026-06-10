# Zakat Donation Analysis – Ramadan 1446H

A guided SQL project analyzing donation and distribution data for a fictional zakat institution, BerbagiRamadan, during Ramadan 1446H (March 2025).

This project was completed as part of the **[Analisis Donasi Zakat Ramadan dengan SQL](https://ngulikdata.com)** course on **NgulikData** — a local Indonesian SQL learning platform. All queries were written independently against a provided schema.

---

## Background

BerbagiRamadan collects zakat, infaq, and sedekah donations during Ramadan and distributes them to mustahik (eligible recipients). The director needs a data-driven evaluation of the Ramadan 1446H campaign — from donation overview to distribution efficiency — to guide next year's strategy.

---

## Database Schema

5 tables, PostgreSQL:

| Table | Description |
|---|---|
| `donatur` | Donor profiles (name, city, occupation) |
| `kategori_donasi` | Donation types: Zakat Fitrah, Zakat Maal, Infaq, Sedekah |
| `donasi` | 60 donation transactions during Ramadan |
| `penerima` | 15 mustahik recipient profiles |
| `distribusi` | 40 distribution records |

**Entity Relationship:**
`donatur` → `donasi` → `kategori_donasi`
`penerima` → `distribusi`

---

## Analysis Structure

The project follows 5 analytical stages:

1. **Know the Data** – Donation overview and category breakdown
2. **Who Are Your Donors?** – Segmentation and ranking
3. **When Do Donations Flow?** – Daily trends and period comparison
4. **Was It Distributed?** – Distribution analysis and efficiency
5. **Data to Action** – Executive report with strategic classification

---

## SQL Scripts

| File | Description |
|---|---|
| `01_donation_overview.sql` | Summary: total donors, transactions, and donation amount |
| `02_donation_by_zakat_category.sql` | Breakdown by donation type |
| `03_donor_segmentation.sql` | Tier classification: Bronze / Silver / Gold / Platinum |
| `04_donor_ranking.sql` | Top donors ranked within each city using DENSE_RANK |
| `05_daily_donation_trend.sql` | Daily totals with running cumulative using SUM OVER |
| `06_last_10_days_spike.sql` | Period comparison: last 10 days vs prior using CASE WHEN |
| `07_mustahik_distribution.sql` | Distribution breakdown by mustahik category |
| `08_distribution_efficiency.sql` | % of donations successfully distributed |
| `09_gap_analysis.sql` | Average distribution per recipient by category |
| `10_executive_report.sql` | Category contribution % with strategic classification |

---

## Key Findings

| Finding | Detail |
|---|---|
| **Total donations collected** | Rp 48,270,000 from 20 donors (60 transactions) |
| **Dominant category** | Zakat Maal contributed 67.33% of total donations |
| **Pareto effect** | 2 Platinum donors (≥ Rp 5M) drive a disproportionate share |
| **Last 10 days spike** | 27 transactions / Rp 14,245,000 vs 33 transactions / Rp 34,025,000 prior — transaction frequency nearly doubles |
| **Distribution efficiency** | 82.04% distributed (Rp 39,600,000 of Rp 48,270,000) |
| **Underserved categories** | Ibnu sabil (Rp 600K avg), muallaf (Rp 700K avg), and fisabilillah (Rp 800K avg) receive significantly less per recipient |

---

## SQL Concepts Used

- `JOIN` (INNER, LEFT) across 3+ tables
- Aggregate functions: `COUNT`, `SUM`, `AVG`, `ROUND`
- `GROUP BY` / `HAVING`
- `CASE WHEN` for segmentation and period classification
- Window functions: `DENSE_RANK()`, `SUM() OVER()`
- CTEs (single and chained)
- Subqueries in `FROM`
- `CROSS JOIN` for scalar aggregation

---

## Tools

- **Database:** PostgreSQL
- **Platform:** [NgulikData](https://ngulikdata.com) built-in SQL editor

---

## Repository Structure

```
zakat-donation-sql-analysis/
├── README.md
├── sql/                  # 10 SQL query files
├── screenshots/          # Query result screenshots
└── certificate/          # Project completion certificate
```

---

## Author

**Renaldi** — Aspiring Junior Data Analyst
