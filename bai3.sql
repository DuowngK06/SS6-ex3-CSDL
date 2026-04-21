SELECT 
    user_id,
    COUNT(*) AS total,
    SUM(status = 'CANCELLED') AS cancelled
FROM 
    Bookings
GROUP BY 
    user_id
HAVING 
    total >= 10 
    AND cancelled > 5;
