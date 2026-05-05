--   Tiêu chí	                            Dùng OR	                                            Dùng IN
-- Mức độ code sạch	       Dài, rối khi nhiều điều kiện	                                Ngắn gọn, dễ đọc
-- Khả năng mở rộng	       Rất kém (20 điều kiện = 20 dòng OR)	                        Rất tốt (chỉ thêm vào list)
-- Hiệu năng SQL Engine	   Thường được optimizer chuyển thành dạng tương đương IN	    Tối ưu tốt, dễ cache plan

-- Tốt nhất: -->DÙNG IN
SELECT order_id, customer_id, status, cancel_reason
FROM Orders
WHERE cancel_reason IN (
    'KHACH_HUY',
    'QUAN_DONG_CUA',
    'KHONG_CO_TAI_XE',
    'BOM_HANG'
);