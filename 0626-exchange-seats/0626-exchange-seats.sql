# Write your MySQL query statement below
Select 
    Case
        When id%2=1 AND id< (Select Max(id) FROM Seat)
            then id +1
        When id%2=0
            then id -1
        Else id
    END AS id,student
from Seat
ORDER By id;

-- Synced seamlessly with LeetHub Pro
-- Pro features: https://bit.ly/leethubpro | Free version: https://bit.ly/leethubv4
-- Get it here: https://chromewebstore.google.com/detail/bcilpkkbokcopmabingnndookdogmbna