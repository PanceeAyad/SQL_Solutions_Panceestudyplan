-- Your original query selected employee names (e.name) instead of manager names.
-- It also grouped by manager but selected a non‑aggregated column not in GROUP BY.
-- The corrected query selects the manager's name and filters managers with ≥5 direct reports.
SELECT m.name
FROM Employee e
JOIN Employee m ON e.managerId = m.id
GROUP BY m.id, m.name
HAVING COUNT(*) >= 5;

-- Synced seamlessly with LeetHub Pro
-- Pro features: https://bit.ly/leethubpro | Free version: https://bit.ly/leethubv4
-- Get it here: https://chromewebstore.google.com/detail/bcilpkkbokcopmabingnndookdogmbna