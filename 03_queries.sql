USE hospital;

-- View all completed appointments with their status and notes
SELECT appointment_id, appointment_date, appointment_time, appointment_status, notes
FROM appointments
WHERE appointment_status = 'Completed'
ORDER BY appointment_date, appointment_time;

-- Add a new appointment
INSERT INTO appointments (appointment_date, appointment_time, appointment_status, notes, patient_id, doctor_id)
VALUES
('2026-11-26', '11:00:00', 'Scheduled', 'Routine check-up', 1, 1);

-- Update payment status on a pending bill
UPDATE billings
SET payment_status = 'Paid',
	payment_method = 'Card'
WHERE billing_id = 6;

-- Remove appointment
DELETE FROM appointments
WHERE appointment_date = '2026-11-26'
AND notes = 'Routine check-up';

-- Distinct countries
SELECT DISTINCT country
FROM patients
ORDER BY country;

-- Sorted bills
SELECT *
FROM billings
ORDER BY total_amount DESC, issue_date DESC;

-- String functions and formatted patient directory
SELECT patient_id, CONCAT(first_name, ' ', last_name) AS full_name, email, country
FROM patients
WHERE email LIKE '%@gmail.com'
AND country IN ('Germany', 'Austria', 'Italy');

-- Data filtering (appointments in November 2026)
SELECT appointment_id, appointment_date, appointment_time,
appointment_status, YEAR(appointment_date) AS appt_year,
MONTH(appointment_date) AS appt_month
FROM appointments
WHERE YEAR(appointment_date) = 2026
AND MONTH(appointment_date) = 11;

-- Join (appointments with patients and doctors)
SELECT a.appointment_id, a.appointment_date, 
CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
CONCAT(d.first_name, ' ', d.last_name) AS doctor_name
FROM appointments a 
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id;

-- Inner Join (doctors with their departments)
SELECT d.doctor_id, CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
d.specialisation, dept.dept_name
FROM doctors d
INNER JOIN departments dept ON d.dept_id = dept.dept_id;

-- Left Join (all patients with any matching appointments)
SELECT p.patient_id, CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
a.appointment_id, a.appointment_date
FROM patients p 
LEFT JOIN appointments a ON p.patient_id = a.patient_id;

-- Right Join (all billings, even if an appointment match were missing)
SELECT b.billing_id, b.total_amount, b.payment_status,
a.appointment_id, a.appointment_date, a.appointment_status
FROM appointments a
RIGHT JOIN billings b ON a.appointment_id = b.appointment_id;

-- Union (combined list of first names from doctors and patients)
SELECT first_name
FROM doctors
UNION
SELECT first_name
FROM patients;

-- Intersect (first name appearing in both doctors and patients)
SELECT first_name
FROM doctors
INTERSECT
SELECT first_name
FROM patients;

-- JOIN across appointments, patients, doctors, and departments
SELECT a.appointment_id, a.appointment_date, a.appointment_status,
CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
dept.dept_name, b.total_amount, b.payment_status
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
JOIN departments dept ON d.dept_id = dept.dept_id
JOIN billings b ON a.appointment_id = b.appointment_id;

-- GROUP BY and HAVING
SELECT payment_method, COUNT(*) AS bill_count,
SUM(total_amount) AS total_eur, AVG(total_amount) AS avg_eur
FROM billings
GROUP BY payment_method
HAVING SUM(total_amount) >= 200;

-- Stored procedure (appointments by status)
CREATE PROCEDURE GetAppointmentsByStatus(IN p_status VARCHAR(20))
BEGIN
    SELECT appointment_id, appointment_date, appointment_time, notes
    FROM appointments
    WHERE appointment_status = p_status;
END

CALL GetAppointmentsByStatus('Completed');

-- Trigger to prevent negative billing amounts on insert
CREATE TRIGGER billings_non_negative BEFORE
INSERT ON billings
FOR EACH ROW
BEGIN
    IF NEW.total_amount < 0 THEN
        SET NEW.total_amount = 0.00;
    END IF;
END

