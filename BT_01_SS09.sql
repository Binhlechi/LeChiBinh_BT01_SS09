-- Tạo bảng Orders
CREATE TABLE Orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE,
    total_amount DECIMAL(10,2)
);
INSERT INTO Orders (customer_id, order_date, total_amount) VALUES
(1, '2025-01-15', 1500000),
(2, '2025-01-20', 2300000),
(1, '2025-02-10', 4500000),
(3, '2025-02-15', 3200000),
(2, '2025-03-05', 6800000),
(1, '2025-03-18', 2100000),
(4, '2025-04-08', 8900000),
(5, '2025-04-15', 4400000),
(3, '2025-05-05', 7200000),
(2, '2025-05-20', 3300000);
--1. Tạo một B-Tree Index trên cột customer_id
Create index idx_orders_customer_id on Orders(customer_id);
--2. Thực hiện truy vấn SELECT * FROM Orders WHERE customer_id = X; trước và sau khi tạo Index, so sánh thời gian thực hiện
Explain analyze select * FROM Orders WHERE customer_id = 1;
--3. Giải thích lý do B-Tree Index giúp tối ưu truy vấn này
  B-Tree Index trên customer_id giúp tối ưu truy vấn vì:
   - Giảm time complexity từ O(n) → O(log n)
   - Giảm số blocks phải đọc từ disk (I/O reduction)
   - Sử dụng binary search thay vì sequential scan
   - Maintain sorted order cho range queries và sorting
   - Đặc biệt hiệu quả cho high-cardinality columns (nhiều giá trị unique)