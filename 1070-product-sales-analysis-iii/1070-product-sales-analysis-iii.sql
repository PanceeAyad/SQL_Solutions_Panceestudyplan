
SELECT
    s.product_id,
    fs.first_year,
    s.quantity,
    s.price
FROM (
    SELECT
        product_id,
        MIN(year) AS first_year
    FROM Sales
    GROUP BY product_id
) AS fs
JOIN Sales s
    ON fs.product_id = s.product_id
    AND fs.first_year = s.year;


-- Synced seamlessly with LeetHub Pro
-- Pro features: https://bit.ly/leethubpro | Free version: https://bit.ly/leethubv4
-- Get it here: https://chromewebstore.google.com/detail/bcilpkkbokcopmabingnndookdogmbna