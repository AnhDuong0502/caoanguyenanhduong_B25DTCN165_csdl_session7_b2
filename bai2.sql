
SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) as total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) as t;
-- bài này phải đặt alias cho truy vấn lồng tỏng from vì ở đây nó là bảng tạm 