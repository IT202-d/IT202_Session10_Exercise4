CREATE DATABASE CNTT6_IT202_SESSION10;
USE CNTT6_IT202_SESSION10;

CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);

DELIMITER //
CREATE PROCEDURE SeedPharmacy()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 2000000 DO
        INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity)
        VALUES (
            CONCAT('Drug_', FLOOR(RAND()*1000)),
            CONCAT('Batch_', i),
            DATE_ADD(CURDATE(), INTERVAL FLOOR(RAND()*365) DAY),
            FLOOR(RAND()*500)
        );
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;

CALL SeedPharmacy();

CREATE INDEX idx_drugname ON Pharmacy_Inventory(Drug_Name);
CREATE INDEX idx_expiry ON Pharmacy_Inventory(Expiry_Date);

EXPLAIN SELECT * 
FROM Pharmacy_Inventory 
WHERE Drug_Name = 'Drug_50' AND Expiry_Date < '2026-12-31';

DROP INDEX idx_drugname ON Pharmacy_Inventory;
DROP INDEX idx_expiry ON Pharmacy_Inventory;

CREATE INDEX idx_drug_expiry ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

EXPLAIN SELECT * 
FROM Pharmacy_Inventory 
WHERE Drug_Name = 'Drug_50' AND Expiry_Date < '2026-12-31';

EXPLAIN SELECT * 
FROM Pharmacy_Inventory 
WHERE Drug_Name LIKE '%50%';

CREATE FULLTEXT INDEX ft_drugname ON Pharmacy_Inventory(Drug_Name);

SELECT * 
FROM Pharmacy_Inventory 
WHERE MATCH(Drug_Name) AGAINST('Drug_50');

EXPLAIN SELECT * 
FROM Pharmacy_Inventory 
WHERE Drug_Name LIKE 'Drug_50%';
