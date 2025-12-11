create schema session_07_04;
CREATE TABLE customer (
                          customer_id SERIAL PRIMARY KEY,
                          full_name VARCHAR(100),
                          region VARCHAR(50)
);

CREATE TABLE orders (
                        order_id SERIAL PRIMARY KEY,
                        customer_id INT REFERENCES customer(customer_id),
                        total_amount DECIMAL(10,2),
                        order_date DATE,
                        status VARCHAR(20)
);

CREATE TABLE product (
                         product_id SERIAL PRIMARY KEY,
                         name VARCHAR(100),
                         price DECIMAL(10,2),
                         category VARCHAR(50)
);

CREATE TABLE order_detail (
                              order_id INT REFERENCES orders(order_id),
                              product_id INT REFERENCES product(product_id),
                              quantity INT
);
INSERT INTO customer (full_name, region) VALUES
                                             ('Nguyễn Văn A', 'Hà Nội'),
                                             ('Trần Thị B', 'Đà Nẵng'),
                                             ('Lê Văn C', 'TP.HCM'),
                                             ('Phạm Thị D', 'Cần Thơ'),
                                             ('Hoàng Văn E', 'Hải Phòng'),
                                             ('Đặng Thị F', 'Huế'),
                                             ('Vũ Văn G', 'Bình Dương'),
                                             ('Bùi Thị H', 'Nha Trang'),
                                             ('Đỗ Văn I', 'Quảng Ninh'),
                                             ('Ngô Thị J', 'Vũng Tàu');
INSERT INTO product (name, price, category) VALUES
                                                ('Laptop Dell XPS 13', 25000000, 'Electronics'),
                                                ('Điện thoại iPhone 14', 22000000, 'Electronics'),
                                                ('Tai nghe Sony WH-1000XM4', 6000000, 'Accessories'),
                                                ('Bàn phím cơ Logitech', 1500000, 'Accessories'),
                                                ('Áo thun nam', 250000, 'Clothing'),
                                                ('Giày thể thao Adidas', 1800000, 'Footwear'),
                                                ('Sách "Dế Mèn Phiêu Lưu Ký"', 85000, 'Books'),
                                                ('Balo du lịch', 750000, 'Travel'),
                                                ('Nồi chiên không dầu', 1900000, 'Home Appliances'),
                                                ('Bút bi Thiên Long', 5000, 'Stationery');
INSERT INTO orders (customer_id, total_amount, order_date, status) VALUES
                                                                       (1, 25000000, '2025-12-01', 'Completed'),
                                                                       (2, 22000000, '2025-12-02', 'Completed'),
                                                                       (3, 6000000,  '2025-12-03', 'Pending'),
                                                                       (4, 1500000,  '2025-12-04', 'Completed'),
                                                                       (5, 2050000,  '2025-12-05', 'Shipped'),
                                                                       (6, 85000,    '2025-12-06', 'Completed'),
                                                                       (7, 750000,   '2025-12-07', 'Pending'),
                                                                       (8, 1900000,  '2025-12-08', 'Completed'),
                                                                       (9, 5000,     '2025-12-09', 'Completed'),
                                                                       (10, 1800000, '2025-12-10', 'Shipped');
INSERT INTO order_detail (order_id, product_id, quantity) VALUES
                                                              (1, 1, 1),
                                                              (2, 2, 1),
                                                              (3, 3, 1),
                                                              (4, 4, 1),
                                                              (5, 5, 2),
                                                              (6, 7, 1),
                                                              (7, 8, 1),
                                                              (8, 9, 1),
                                                              (9, 10, 10),
                                                              (10, 6, 1);
--
CREATE VIEW v_revenue_by_region AS
SELECT
    c.region,
    SUM(o.total_amount) AS total_revenue
FROM
    customer c
        JOIN
    orders o ON c.customer_id = o.customer_id
GROUP BY
    c.region;
SELECT * FROM v_revenue_by_region
ORDER BY total_revenue DESC
LIMIT 3;
--
CREATE MATERIALIZED VIEW mv_monthly_sales AS
SELECT
    DATE_TRUNC('month', order_date) AS month,
    SUM(total_amount) AS monthly_revenue
FROM
    orders
GROUP BY
    DATE_TRUNC('month', order_date);
REFRESH MATERIALIZED VIEW mv_monthly_sales;-- refesh khi update
CREATE VIEW v_order_pending AS
SELECT
    order_id, customer_id, total_amount, order_date, status
FROM
    orders
WHERE
    status = 'Pending'
        WITH CHECK OPTION;
UPDATE v_order_pending
SET total_amount = 999999
WHERE order_id = 3;

-- update vi phạm
UPDATE v_order_pending
SET status = 'Cancelled'
WHERE order_id = 3;

--
CREATE VIEW v_revenue_above_avg AS
SELECT *
FROM v_revenue_by_region
WHERE total_revenue > (
    SELECT AVG(total_revenue) FROM v_revenue_by_region
);
SELECT * FROM v_revenue_above_avg;


