# Write your MySQL query statement below
SELECT m.employee_id,m.name,COUNT(e.employee_id)As reports_count, ROUND(AVG(e.age))AS average_age
FROM Employees m 
JOIN Employees e ON m.employee_id=e.reports_to
GROUP BY m.employee_id,m.name
ORDER BY m.employee_id

-- Synced seamlessly with LeetHub Pro
-- Pro features: https://bit.ly/leethubpro | Free version: https://bit.ly/leethubv4
-- Get it here: https://chromewebstore.google.com/detail/bcilpkkbokcopmabingnndookdogmbna