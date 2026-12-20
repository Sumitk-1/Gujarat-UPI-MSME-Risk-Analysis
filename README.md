# Gujarat MSME UPI Cash Flow & Credit Risk Analysis (SQL & Power BI)

![Dashboard Preview][(gujarat_dashboard.png)](https://github.com/Sumitk-1/Gujarat-UPI-MSME_Risk-Analysis/blob/main/gujrat%20dashboard.png)

## 1. Business Objective
Analyzed **151,000+ UPI transactions (₹148.96M volume)** and **398 MSME profiles** across **14 districts in Gujarat** to evaluate sector-wise loan exposure, transaction ticket distribution, repayment health, and cash flow performance.

## 2. Tools & Technical Workflow
- **SQL (SQLite):**
  - Conducted cash flow direction analysis (`Inflow` vs. `Outflow`) and ticket-size segmentation (`Micro < ₹500`, `Mid-Ticket ₹500–₹5,000`, `High-Value > ₹5,000`) using `CASE WHEN`.
  - Performed **referential integrity auditing** across 5 relational tables using `LEFT JOIN` and `INNER JOIN`, identifying cohort separation between the 398 MSME master profiles and the transaction ledger.
  - Built multi-step **CTEs (`WITH`)** and partitioned **`RANK() OVER (PARTITION BY ...)`** window functions to identify high-cash-flow MSMEs (`> ₹25,000/month`) and top-performing enterprises per sector and district.
- **Power BI & DAX:**
  - Built an interactive executive dashboard featuring custom DAX measures (`Total UPI Volume`, `Total Loan Exposure`), sector loan breakdowns, UPI direction splits, and district-level slicers.

## 3. Key Analytical Findings
- **Data Integrity & Schema Audit:** Multi-table `JOIN` verification revealed 100% referential alignment between `enterprises` and `enterprise_ground_truth` (398 MSMEs), while `transactions` and `monthly_records` capture longitudinal activity for 372 active merchant IDs—demonstrating why `LEFT JOIN` validation is critical before aggregating cross-table KPIs.
- **Transaction Volume Concentration:** High-value transactions (`> ₹5,000`) drive the majority of total UPI rupee volume despite lower transaction frequency compared to micro/mid-ticket payments.
- **Sector Credit Exposure:** Loan exposure varies significantly across Gujarat MSME sectors, enabling targeted risk monitoring and pre-approved credit line expansion for top-performing enterprises (`avg_net_cash_flow > ₹25,000`).
