CREATE DATABASE Pharmacy_Management;
USE Pharmacy_Management;

CREATE TABLE pharmacy_inventory (
	inventory_id INT AUTO_INCREMENT PRIMARY KEY,
    drug_name VARCHAR(255) NOT NULL,
    batch_date VARCHAR(50) ,
    expiry_date DATE NOT NULL,
    quantity INT DEFAULT 0
);

-- Triển khai index và so sánh hiệu năng

-- hai index độc lập
CREATE INDEX idx_dugr_name 
ON pharmacy_inventory(drug_name);

CREATE INDEX idx_expiry_date 
ON pharmacy_inventory(expiry_date);
-- xóa index cũ để có thể thử nghiệm phương án mới:
DROP INDEX dx_dugr_name 
ON pharmacy_inventory;

DROP INDEX idx_expiry_date 
ON pharmacy_inventory;

-- 1 Composite Index trên cả 2 cột (Drug_Name, Expiry_Date).
CREATE INDEX idx_name_expriry 
ON pharmacy_inventory(drug_name, expiry_date);

-- phân tích kỹ thuật và giải pháp cho LIKE
EXPLAIN SELECT *
FROM pharmacy_inventory
WHERE drug_name = 'Paracetamol' AND expiry_date = '2025-12-31';

-- chứng minh index vô hiệu hóa
EXPLAIN SELECT *
FROM pharmacy_inventory
WHERE drug_name LIKE '%Paracetamol%';

-- CÂU LỆNH DÙNG FULL-TEXT-SEARCH 
CREATE FULLTEXT INDEX idx_ft_drug_name 
ON pharmacy_inventory(drug_name); 

EXPLAIN SELECT *
FROM pharmacy_inventory
WHERE MATCH(drug_name) AGAINST('Panadol');