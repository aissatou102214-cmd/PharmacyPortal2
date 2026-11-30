USE pharmacy_portal_db;
CREATE VIEW MedicationInventoryView AS SELECT m.medicationId,m.medicationName,m.dosage,m.manufacturer,i.quantityAvailable FROM Medications m JOIN Inventory i ON m.medicationId=i.medicationId;
CREATE VIEW PatientPrescriptionSummaryView AS SELECT u.userName,m.medicationName,p.prescribedDate,p.quantity,p.refillCount FROM Users u JOIN Prescriptions p ON u.userId=p.userId JOIN Medications m ON m.medicationId=p.medicationId WHERE u.userType='patient';
