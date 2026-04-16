-- 1. Tạo Database và sử dụng Database
CREATE DATABASE shippers_database;
USE shippers_database;

-- 2. Tạo bảng SHIPPERS
CREATE TABLE SHIPPERS (
    ShipperID INT PRIMARY KEY IDENTITY(1,1),
    ShipperName NVARCHAR(100),
    Phone VARCHAR(15)
);

-- 3. Sửa lỗi khi chèn dữ liệu vào bảng SHIPPERS
-- Lỗi 1: Giao Hàng Nhanh bị thiếu dấu nháy đơn kết thúc ở tên
-- Lỗi 2: Viettel Post bị thiếu thông tin cột Phone dẫn đến bị trống

-- Cách sửa cho Giao Hàng Nhanh: Đóng đủ nháy đơn '...'
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Giao Hàng Nhanh', '0901234567');

-- Cách sửa cho Viettel Post: Liệt kê đủ giá trị cho các cột đã khai báo
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Viettel Post', '0123456789');

-- 4. Kiểm tra lại kết quả sau khi nhập liệu
SELECT * FROM SHIPPERS;