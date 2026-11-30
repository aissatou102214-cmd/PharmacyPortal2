# Pharmacy Portal 2.0 — CIS 344
Classroom prototype, fictional data only. PHP 8+ and XAMPP MySQL/MariaDB with mysqli/mysqlnd and InnoDB.

## Setup
1. Extract PharmacyPortal2 into `C:\xampp\htdocs` (Windows) or `/Applications/XAMPP/xamppfiles/htdocs` (macOS).
2. Start Apache and MySQL in XAMPP.
3. Open http://localhost/phpmyadmin/ and import `schema.sql`, `seed.sql`, `procedures.sql`, `views.sql`, `triggers.sql` in that order on a fresh database. Do not import twice.
4. Open http://localhost/PharmacyPortal2/.
5. Defaults are local root/blank password, localhost port 3306. Override using PHARMACY_DB_HOST, PHARMACY_DB_PORT, PHARMACY_DB_NAME, PHARMACY_DB_USER, PHARMACY_DB_PASSWORD environment variables. Never commit actual credentials.
6. Record actual XAMPP, PHP and database versions and ports here after local testing. Not yet verified.

## Design
Sale amount = quantity sold × medication unitPrice. ProcessSale locks the prescription and inventory row, checks stock, inserts the sale and decrements inventory in one transaction. Errors roll back. Prescription creation does not change stock. This prototype checks stock, not cumulative prescription dispensing limits. Low stock includes quantities equal to the threshold. AddOrUpdateUser accepts ID (NULL/0 for insert), username, contact and role; unique constraint rejects duplicate names. Historical seed sales precede opening inventory balances.

## Testing
Run tests.sql statements individually; intentional errors should not stop subsequent checks. Use the web forms to create a patient, reject a duplicate, add a prescription and reject invalid patient/medication, list prescriptions, show patient 1 history, filter stock at 10, and process sales. Capture actual screenshots and results before submission. Do not run SQL and web sale tests expecting identical starting balances unless using a fresh database.

## Status
Original PHP starter methods and routes retained where possible. Templates recreated because original templates were not uploaded. PHP syntax checked; database integration and XAMPP execution pending. PDF report and genuine screenshots still required. Public GitHub repository must be created and URL submitted in Blackboard.
