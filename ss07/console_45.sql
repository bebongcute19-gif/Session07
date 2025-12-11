create schema session_07_02;
CREATE TABLE customer (
                          customer_id SERIAL PRIMARY KEY,
                          full_name VARCHAR(100),
                          email VARCHAR(100),
                          phone VARCHAR(15)
);

CREATE TABLE orders (
                        order_id SERIAL PRIMARY KEY,
                        customer_id INT REFERENCES customer(customer_id),
                        total_amount DECIMAL(10,2),
                        order_date DATE
);
INSERT INTO customer (full_name, email, phone) VALUES
                                                   ('Nguyễn Văn A', 'a.nguyen@example.com', '0901234567'),
                                                   ('Trần Thị B', 'b.tran@example.com', '0912345678'),
                                                   ('Lê Văn C', 'c.le@example.com', '0923456789'),
                                                   ('Phạm Thị D', 'd.pham@example.com', '0934567890'),
                                                   ('Hoàng Văn E', 'e.hoang@example.com', '0945678901'),
                                                   ('Đặng Thị F', 'f.dang@example.com', '0956789012'),
                                                   ('Vũ Văn G', 'g.vu@example.com', '0967890123'),
                                                   ('Bùi Thị H', 'h.bui@example.com', '0978901234'),
                                                   ('Đỗ Văn I', 'i.do@example.com', '0989012345'),
                                                   ('Ngô Thị J', 'j.ngo@example.com', '0990123456'),
                                                   ('Dương Văn K', 'k.duong@example.com', '0902345678'),
                                                   ('Lý Thị L', 'l.ly@example.com', '0913456789'),
                                                   ('Tạ Văn M', 'm.ta@example.com', '0924567890'),
                                                   ('Châu Thị N', 'n.chau@example.com', '0935678901'),
                                                   ('Mai Văn O', 'o.mai@example.com', '0946789012'),
                                                   ('Quách Thị P', 'p.quach@example.com', '0957890123'),
                                                   ('Thái Văn Q', 'q.thai@example.com', '0968901234'),
                                                   ('Hồ Thị R', 'r.ho@example.com', '0979012345'),
                                                   ('Lâm Văn S', 's.lam@example.com', '0980123456'),
                                                   ('Tô Thị T', 't.to@example.com', '0991234567');
INSERT INTO orders (customer_id, total_amount, order_date) VALUES
                                                               (1, 250.00, '2025-11-01'),
                                                               (2, 180.50, '2025-11-02'),
                                                               (3, 320.75, '2025-11-03'),
                                                               (4, 150.00, '2025-11-04'),
                                                               (5, 400.00, '2025-11-05'),
                                                               (6, 275.25, '2025-11-06'),
                                                               (7, 199.99, '2025-11-07'),
                                                               (8, 89.50,  '2025-11-08'),
                                                               (9, 600.00, '2025-11-09'),
                                                               (10, 120.00, '2025-11-10'),
                                                               (11, 330.00, '2025-11-11'),
                                                               (12, 210.00, '2025-11-12'),
                                                               (13, 145.75, '2025-11-13'),
                                                               (14, 500.00, '2025-11-14'),
                                                               (15, 275.00, '2025-11-15'),
                                                               (16, 190.00, '2025-11-16'),
                                                               (17, 310.00, '2025-11-17'),
                                                               (18, 220.00, '2025-11-18'),
                                                               (19, 135.00, '2025-11-19'),
                                                               (20, 410.00, '2025-11-20');
--Tạo một View tên v_order_summary hiển thị
CREATE VIEW v_order_summary AS
SELECT
    c.full_name,
    o.total_amount,
    o.order_date
FROM
    customer c
        JOIN
    orders o ON c.customer_id = o.customer_id;
--Viết truy vấn để xem tất cả dữ liệu từ View
SELECT * FROM v_order_summary;
--Cập nhật tổng tiền đơn hàng thông qua View
CREATE VIEW v_order_updatable AS
SELECT
    o.order_id,
    c.full_name,
    o.total_amount,
    o.order_date
FROM
    customer c
        JOIN
    orders o ON c.customer_id = o.customer_id
        WITH CHECK OPTION;

UPDATE v_order_updatable
SET total_amount = 999.99
WHERE order_id = 5;

--Tạo một View thứ hai v_monthly_sales thống kê tổng doanh thu mỗi tháng
CREATE VIEW v_monthly_sales AS
SELECT
    DATE_TRUNC('month', order_date) AS month,
    SUM(total_amount) AS total_sales
FROM
    orders
GROUP BY
    DATE_TRUNC('month', order_date)
ORDER BY
    month;
--Thử DROP View và ghi chú sự khác biệt giữa DROP VIEW và DROP MATERIALIZED VIEW trong PostgreSQL
DROP VIEW v_order_summary;
