-- Q1: UPI Cash Flow Direction Breakdown (transactions)
SELECT
    COUNT(transaction_id) AS total_txn,
    direction,
    ROUND(AVG(amount), 2) AS avg_txn,
    ROUND(SUM(amount), 2) AS total_amt
FROM transactions
GROUP BY direction
ORDER BY total_amt DESC;

-- Q2: Enterprise Transaction Tiering
SELECT
    COUNT(transaction_id) AS total_txn,
    CASE
        WHEN amount < 500 THEN 'micro'
        WHEN amount BETWEEN 500 AND 5000 THEN 'mid-ticket'
        ELSE 'high value'
    END AS txn_tier,
    ROUND(SUM(amount), 2) AS total_amt
FROM transactions
GROUP BY txn_tier
ORDER BY total_amt DESC;

-- Q3A: Referential Integrity Check (LEFT JOIN preserves all 151K transactions despite unmatched enterprise IDs)
SELECT
    e.sector,
    COUNT(DISTINCT t.enterprise_id) AS active_enterprise,
    ROUND(SUM(t.amount), 2) AS total_upi_volume
FROM transactions AS t
LEFT JOIN enterprises AS e 
    ON t.enterprise_id = e.enterprise_id
GROUP BY e.sector
ORDER BY total_upi_volume DESC;

-- Q3B: Sector Loan Exposure across Verified Merchant Cohort (enterprises + enterprise_ground_truth)
SELECT 
    e.sector,
    COUNT(e.sector) AS enterprises_count,
    ROUND(SUM(e.loan_amount), 2) AS total_loan_exposure
FROM enterprises AS e
INNER JOIN enterprise_ground_truth AS g 
    ON e.enterprise_id = g.enterprise_id
GROUP BY e.sector
ORDER BY total_loan_exposure DESC;

-- Q4: Loan Repayment Behavior by Status
SELECT
    repayment_status,
    COUNT(repayment_status) AS record_count,
    ROUND(AVG(net_cash_flow), 2) AS avg_cash_flow
FROM monthly_records
WHERE repayment_status IS NOT NULL
GROUP BY repayment_status
ORDER BY record_count DESC;

-- Q5: High-Cash-Flow MSMEs (> 20,000 Avg Monthly Net Cash Flow)
WITH enterprises_cashflow AS (
    SELECT
        enterprise_id,
        ROUND(AVG(net_cash_flow), 2) AS avg_net_cash_flow,
        ROUND(SUM(income), 2) AS total_income
    FROM monthly_records
    GROUP BY enterprise_id
)
SELECT * 
FROM enterprises_cashflow
WHERE avg_net_cash_flow > 20000
ORDER BY avg_net_cash_flow DESC;

-- Q6: Top 2 Highest-Loan MSMEs per District
WITH ranked_enterprise AS (
    SELECT
        district,
        name,
        sector,
        loan_amount,
        RANK() OVER (PARTITION BY district ORDER BY loan_amount DESC) AS district_rank 
    FROM enterprises 
)
SELECT 
    district,
    name,
    sector,
    loan_amount,
    district_rank
FROM ranked_enterprise
WHERE district_rank <= 2;

-- Q7: Top 2 Highest-Performing Enterprises Inside Each Sector
WITH highest_performance AS (
    SELECT
        e.enterprise_id,
        e.name,
        e.sector,
        g.performance_mult
    FROM enterprises AS e 
    INNER JOIN enterprise_ground_truth AS g 
        ON e.enterprise_id = g.enterprise_id
),
top_enterprise AS (
    SELECT
        enterprise_id,
        name,
        sector,
        performance_mult,
        RANK() OVER (PARTITION BY sector ORDER BY performance_mult DESC) AS highest_performer
    FROM highest_performance
)
SELECT * 
FROM top_enterprise
WHERE highest_performer <= 2;
  
