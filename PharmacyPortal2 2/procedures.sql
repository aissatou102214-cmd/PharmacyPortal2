USE pharmacy_portal_db;
DELIMITER $$
CREATE PROCEDURE ProcessSale(IN p_id INT, IN p_qty INT)
BEGIN
 DECLARE med INT DEFAULT NULL;
 DECLARE stock INT DEFAULT NULL;
 DECLARE price DECIMAL(10,2);
 DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
 START TRANSACTION;
 IF p_qty IS NULL OR p_qty<=0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Invalid quantity'; END IF;
 SELECT medicationId INTO med FROM Prescriptions WHERE prescriptionId=p_id FOR UPDATE;
 IF med IS NULL THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Prescription not found'; END IF;
 SELECT quantityAvailable INTO stock FROM Inventory WHERE medicationId=med FOR UPDATE;
 IF stock IS NULL OR stock<p_qty THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Insufficient stock'; END IF;
 SELECT unitPrice INTO price FROM Medications WHERE medicationId=med;
 INSERT INTO Sales(prescriptionId,saleDate,quantitySold,saleAmount) VALUES(p_id,NOW(),p_qty,p_qty*price);
 UPDATE Inventory SET quantityAvailable=quantityAvailable-p_qty WHERE medicationId=med;
 COMMIT;
END$$
CREATE PROCEDURE AddOrUpdateUser(IN p_id INT,IN p_name VARCHAR(100),IN p_contact VARCHAR(255),IN p_role VARCHAR(20))
BEGIN
 IF p_name IS NULL OR TRIM(p_name)='' OR p_role IS NULL OR p_role NOT IN ('patient','pharmacist') OR p_contact IS NULL OR TRIM(p_contact)='' THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Invalid user details'; END IF;
 IF p_id IS NULL OR p_id=0 THEN
 INSERT INTO Users(userName,contactInfo,userType) VALUES(TRIM(p_name),p_contact,p_role);
 ELSE
 IF NOT EXISTS(SELECT 1 FROM Users WHERE userId=p_id) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='User not found'; END IF;
 IF p_role='pharmacist' AND EXISTS(SELECT 1 FROM Prescriptions WHERE userId=p_id) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Patient has prescriptions'; END IF;
 UPDATE Users SET userName=TRIM(p_name),contactInfo=p_contact,userType=p_role WHERE userId=p_id;
 END IF;
END$$
DELIMITER ;
