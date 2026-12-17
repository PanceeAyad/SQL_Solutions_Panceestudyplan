# Write your MySQL query statement below
SELECT v.customer_id,Count(v.visit_id)AS count_no_trans FROM Visits v
LEFT JOIN Transactions t ON v.visit_id=t.visit_id WHERE t.transaction_id IS NULL Group By v.customer_id

-- Synced seamlessly with LeetHub Pro
-- Pro features: https://bit.ly/leethubpro | Free version: https://bit.ly/leethubv4
-- Get it here: https://chromewebstore.google.com/detail/bcilpkkbokcopmabingnndookdogmbna