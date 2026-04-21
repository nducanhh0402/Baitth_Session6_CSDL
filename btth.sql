-- Quy trình chống bẫy: Xử lý total_price âm
-- Với những đơn hàng hoàn tiền có total_price âm (dữ liệu rác/hạch toán ngược):
-- Phương án tối ưu: Xử lý tại WHERE.
-- Lý do: Chúng ta muốn loại bỏ các dòng lỗi này ngay từ đầu (Lọc sớm) trước khi Database thực hiện phép tính cộng dồn. Việc này giúp tiết kiệm tài nguyên CPU thay vì đợi tính tổng xong xuôi rồi mới dùng HAVING để loại bỏ các tổng âm.

SELECT 
    u.user_name AS [Tên Khách Hàng],
    h.star_rating AS [Hạng Khách Sạn],
    SUM(b.total_price) AS [Tổng Chi Tiêu]
FROM Users u
JOIN Bookings b ON u.user_id = b.user_id
JOIN Hotels h ON b.hotel_id = h.hotel_id
WHERE 
    b.status = 'COMPLETED'       
    AND b.total_price > 0      
GROUP BY 
    u.user_id, 
    u.user_name, 
    h.star_rating             
HAVING SUM(b.total_price) > 50000000
ORDER BY 
    h.star_rating DESC,       
    [Tổng Chi Tiêu] DESC;       