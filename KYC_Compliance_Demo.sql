SELECT ACCOUNT_ID,
    CASE WHEN MOD(ACCOUNT_ID, 5) = 0
        THEN 1 ELSE 0 END AS demo_id_missing,
    CASE WHEN MOD(ACCOUNT_ID, 7) = 0
        THEN 1 ELSE 0 END AS demo_review_overdue
FROM accounts;