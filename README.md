# Hospital Management System Database (B103)

This project is a relational database for a hospital management system built using MariaDB. It stores data for departments, doctors, patients, appointments, and billings.

## What This Database Does
* Keeps track of hospital departments and doctors.
* Stores patient details and scheduled or completed appointments.
* Tracks billing amounts, payment methods (`Card`, `Cash`, `Bank Transfer`), and payment statuses (`Paid`, `Pending`, `Cancelled`).
* Uses a stored procedure to filter appointments by status and a trigger to prevent negative billing amounts.

## Tables
* `departments` – hospital departments and locations
* `doctors` – doctor details, specialisations, and salaries
* `patients` – patient contact info and country
* `appointments` – appointment dates, times, statuses, and notes
* `billings` – billing amounts, payment statuses, payment methods, and issue dates

## Project Files
* `01_schema.sql` – creates the database, tables, primary keys, and foreign keys
* `02_seed_data.sql` – inserts sample data (15 rows per table)
* `03_queries.sql` – CRUD operations, joins, set operations, grouping, a stored procedure, and a trigger

## How to Run
1. Open the project in DBeaver (or MySQL/MariaDB CLI) connected to your local server.
2. Run `01_schema.sql` to create the `hospital` database and tables.
3. Run `02_seed_data.sql` to insert the sample rows.
4. Run queries or sections from `03_queries.sql` to test CRUD, joins, aggregations, the procedure, and the trigger.