CREATE DATABASE session03_btvn04;
USE session03_btvn04;
CREATE TABLE ORDERS (
	OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20),
    IsDeleted BIT DEFAULT 0
);

INSERT INTO  ORDERS (CustomerName, OrderDate, TotalAmount, Status )
VALUES 
('Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'),
('Trần Thị B', '2023-05-20', 300000, 'Canceled'),
('Lê Văn C', '2024-01-05', 850000, 'Completed');
/*
Cách 1: Xóa thật dùng DELETE
Cách 2: Chỉ cập nhật UPDATE IsDeleted từ 0 sang 1
So sánh:
C1: dung lượng được giải phóng, nhanh. Nhược điểm: mất dữ liệu, không thể khôi phục.
C2: Vẫn còn dữ liệu, an toàn. Nhược điểm: cần lọc nhiều, chậm. 
=> quyết định em dùng cách 2 để yêu cầu bài kế toàn cần đối soát lịch sử
*/
UPDATE ORDERS
SET IsDeleted = 1
WHERE Status = 'Canceled';  	
SELECT * FROM ORDERS WHERE IsDeleted = 0;
SELECT * FROM ORDERS WHERE Status = 'Canceled';