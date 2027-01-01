SELECT period, revenue, expenses,
       revenue - expenses AS profit,
       ROUND((revenue - expenses)*100.0/revenue, 2) AS profit_margin,
       CASE WHEN (revenue-expenses)*100.0/revenue < 10
            THEN 1 ELSE 0 END AS demo_risk
FROM (
    SELECT 'Q1' AS period, 100000 AS revenue, 80000 AS expenses
    UNION ALL SELECT 'Q2', 120000, 90000
    UNION ALL SELECT 'Q3', 90000, 85000
    UNION ALL SELECT 'Q4', 80000, 95000
) AS demo;