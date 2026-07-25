-- 1. Tạo bảng Sales
CREATE TABLE Sales (
    sale_id SERIAL PRIMARY KEY,
    customer_id INT,
    product_id INT,
    sale_date DATE,
    amount DECIMAL(10,2)
);

INSERT INTO Sales (customer_id, product_id, sale_date, amount) VALUES
(1, 101, '2025-10-01', 500.00),
(1, 102, '2025-10-05', 700.00),  
(2, 101, '2025-10-10', 400.00),  
(3, 103, '2025-10-15', 1500.00), 
(4, 104, '2025-10-20', 800.00);  

--1. Tạo view cusotmers
CREATE VIEW CustomerSales AS
SELECT 
    customer_id, 
    SUM(amount) AS total_amount
FROM 
    Sales
GROUP BY 
    customer_id;
--Lọc khách hàng mua nhiều	
SELECT * 
FROM CustomerSales 
WHERE total_amount > 1000;
--QSat kết quả
UPDATE CustomerSales
SET total_amount = 2000
WHERE customer_id = 1;
