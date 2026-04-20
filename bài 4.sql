-- tạo dữ liệu mẫu em nhờ AI 
create database oders_TASK4;
use oders_TASK4;
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    total_amount DECIMAL(10,2),
    status VARCHAR(50),
    reason VARCHAR(50),
    created_at DATE
);
INSERT INTO Orders VALUES
(1, 'Nguyen Van A', 2500000, 'FAILED', 'KHACH_HUY', '2026-03-01'),
(2, 'Tran Thi B', 3200000, 'FAILED', 'QUAN_DONG_CUA', '2026-03-02'),
(3, 'Le Van C', 1800000, 'SUCCESS', NULL, '2026-03-03'),
(4, 'Pham Thi D', 4500000, 'FAILED', 'KHONG_CO_TAI_XE', '2026-03-04'),
(5, 'Hoang Van E', 2100000, 'FAILED', 'BOM_HANG', '2026-03-05'),
(6, 'Nguyen Van F', 5000000, 'FAILED', 'KHACH_HUY', '2026-03-06'),
(7, 'Tran Van G', 1500000, 'SUCCESS', NULL, '2026-03-07'),
(8, 'Le Thi H', 2700000, 'FAILED', 'KHONG_CO_TAI_XE', '2026-03-08'),
(9, 'Pham Van I', 3500000, 'FAILED', 'QUAN_DONG_CUA', '2026-03-09'),
(10, 'Hoang Thi K', 4000000, 'FAILED', 'LY_DO_KHAC', '2026-03-10');
-- PP1 Sử dụng liên tiếp các toán tử = kết hợp với logic OR. 
SELECT *
FROM Orders
WHERE reason = 'KHACH_HUY'
   OR reason = 'QUAN_DONG_CUA'
   OR reason = 'KHONG_CO_TAI_XE'
   OR reason = 'BOM_HANG';
-- pp2 Sử dụng toán tử tập hợp IN (...). 
SELECT *
FROM Orders
WHERE reason IN (
    'KHACH_HUY',
    'QUAN_DONG_CUA',
    'KHONG_CO_TAI_XE',
    'BOM_HANG'
)
-- giải thích:
-- sử dụng PP1 sẽ rất dài và rối khi có nhiều điều kiện và khi mở rộng lên 20 người rất mất thời gian
-- phải làm đúng 20 dòng với toán tử =  và or nên mất rất nhiều tg và khả năng biên dịch sẽ kém đi nếu có nhiều or 
-- sử dụng pp2 làm cho code sạch hơn khả năng mở rộng tốt vì chỉ cần điều kiện lọc nên 20 người cũng không là vấn đề
-- khả năng biên dịch tốt  
 