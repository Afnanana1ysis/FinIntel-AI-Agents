USE aml_risk_analysis;

WITH transaction_totals AS (
    SELECT
        ACCOUNT_ID,
        COUNT(*) AS transaction_count,
        SUM(TXN_AMOUNT_ORIG) AS total_amount
    FROM tx
    GROUP BY ACCOUNT_ID
),
alert_totals AS (
    SELECT
        ACCOUNT_ID,
        COUNT(DISTINCT ALERT_KEY) AS distinct_alert_count
    FROM alerts
    GROUP BY ACCOUNT_ID
)
SELECT
    ac.ACCOUNT_ID,
    ac.isFraud,
    COALESCE(tt.transaction_count, 0) AS transaction_count,
    COALESCE(tt.total_amount, 0) AS total_amount,
    COALESCE(at.distinct_alert_count, 0) AS distinct_alert_count
FROM accounts ac
LEFT JOIN transaction_totals tt
    ON ac.ACCOUNT_ID = tt.ACCOUNT_ID
LEFT JOIN alert_totals at
    ON ac.ACCOUNT_ID = at.ACCOUNT_ID
WHERE ac.isFraud = 'true'
ORDER BY total_amount DESC;