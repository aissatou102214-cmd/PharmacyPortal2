USE pharmacy_portal_db;
INSERT INTO Users(userName,contactInfo,userType) VALUES ('demo_ava','ava@example.invalid','patient'),('demo_noah','noah@example.invalid','patient'),('demo_pharmacist','staff@example.invalid','pharmacist');
INSERT INTO Medications(medicationName,dosage,manufacturer,unitPrice) VALUES ('DemoMed A','10 mg','Fictional Labs',2.50),('DemoMed B','20 mg','Fictional Labs',4.00),('DemoMed C','5 mg','Sample Labs',1.75);
INSERT INTO Prescriptions(userId,medicationId,prescribedDate,dosageInstructions,quantity) VALUES (1,1,'2026-11-01','Classroom sample only',20),(2,2,'2026-11-02','Classroom sample only',10),(1,3,'2026-11-03','Classroom sample only',5);
INSERT INTO Inventory(medicationId,quantityAvailable) VALUES (1,50),(2,8),(3,3);
INSERT INTO Sales(prescriptionId,saleDate,quantitySold,saleAmount) VALUES (1,'2026-11-04',2,5.00),(2,'2026-11-04',1,4.00),(3,'2026-11-04',1,1.75);
-- Inventory above is the opening balance after these historical sales.
