USE pharmacy_portal_db;
DELIMITER $$
CREATE TRIGGER InventoryNonnegativeUpdate BEFORE UPDATE ON Inventory FOR EACH ROW BEGIN IF NEW.quantityAvailable<0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Inventory cannot be negative'; END IF; END$$
CREATE TRIGGER InventoryNonnegativeInsert BEFORE INSERT ON Inventory FOR EACH ROW BEGIN IF NEW.quantityAvailable<0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Inventory cannot be negative'; END IF; END$$
DELIMITER ;
