# Write your MySQL query statement below
Select machine_id,Round(AVG(process_time),3) AS processing_time
From(Select machine_id,process_id,Max(timestamp)-min(timestamp) AS process_time From Activity Group by machine_id,process_id)AS ProcessTimes Group by machine_id;

-- Synced seamlessly with LeetHub Pro
-- Pro features: https://bit.ly/leethubpro | Free version: https://bit.ly/leethubv4
-- Get it here: https://chromewebstore.google.com/detail/bcilpkkbokcopmabingnndookdogmbna