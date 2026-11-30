USE pharmacy_portal_db;
-- Run statements individually on a fresh seed database. Expected failures are intentional.
SELECT * FROM MedicationInventoryView;
SELECT * FROM PatientPrescriptionSummaryView;
CALL AddOrUpdateUser(NULL,'demo_new','new@example.invalid','patient');
SELECT * FROM Users;
SELECT COUNT(*) FROM Sales; SELECT * FROM Inventory WHERE medicationId=1;
CALL ProcessSale(1,2);
SELECT COUNT(*) FROM Sales; SELECT * FROM Inventory WHERE medicationId=1;
-- Expect 4 sales and stock 48 after success.
CALL ProcessSale(1,9999);
-- Expect same 4 sales and stock 48 after failure.
SELECT COUNT(*) FROM Sales; SELECT * FROM Inventory WHERE medicationId=1;
UPDATE Inventory SET quantityAvailable=-1 WHERE medicationId=1;
SELECT * FROM Inventory WHERE medicationId=1;
