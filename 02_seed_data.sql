USE hospital;

-- 1. Departments
INSERT INTO departments (dept_name, location)
VALUES 
('Cardiology', 'Building A - Floor 2'),
('Orthopedics', 'Building B - Floor 1'),
('General Medicine', 'Building A - Floor 1'),
('Neurology', 'Building C - Floor 3'),
('Pediatrics', 'Building B - Floor 2'),
('Dermatology', 'Building A - Floor 3'),
('Ophthalmology', 'Building C - Floor 1'),
('ENT', 'Building B - Floor 3'),
('Urology', 'Building C - Floor 2'),
('Endocrinology', 'Building A - Floor 4'),
('Pulmonology', 'Building B - Floor 4'),
('Gastroenterology', 'Building C - Floor 4'),
('Oncology', 'Building C - Floor 5'),
('Radiology', 'Building A - Basement 1'),
('Emergency Medicine', 'Building A - Ground Floor');

-- 2. Doctors
INSERT INTO doctors (first_name, last_name, specialisation, phone_number, salary, dept_id) 
VALUES
('Hannah', 'Weber', 'Interventional Cardiology', '+49 170 201001', 98000.00, 1),
('Mateo', 'Silva', 'Sports Orthopedics', '+49 170 201002', 92000.00, 2),
('Miriam', 'Hoffmann', 'Internal Medicine', '+49 170 201003', 86000.00, 3),
('Milan', 'Horvat', 'Clinical Neurology', '+49 170 201004', 96000.00, 4),
('Ananya', 'Patel', 'Pediatric Care', '+49 170 201005', 84000.00, 5),
('Tariq', 'Mansour', 'Medical Dermatology', '+49 170 201006', 82000.00, 6),
('Nadia', 'Kowalski', 'Retina & Vision', '+49 170 201007', 89000.00, 7),
('Felix', 'Wagner', 'Otology & Sinus Care', '+49 170 201008', 81000.00, 8),
('Elena', 'Popescu', 'Minimally Invasive Urology', '+49 170 201009', 94000.00, 9),
('David', 'Hartmann', 'Diabetes & Thyroid', '+49 170 201010', 87000.00, 10),
('Sofia', 'Rossi', 'Thoracic & Sleep Medicine', '+49 170 201011', 91000.00, 11),
('Omar', 'Al-Mansoor', 'Digestive Health', '+49 170 201012', 90000.00, 12),
('Jakub', 'Nowak', 'Medical Oncology', '+49 170 201013', 99000.00, 13),
('Mei', 'Chen', 'Diagnostic Radiology', '+49 170 201014', 88000.00, 14),
('Diego', 'Vargas', 'Acute & Trauma Care', '+49 170 201015', 95000.00, 15);

-- 3. Patients
INSERT INTO patients (first_name, last_name, email, gender, date_of_birth, phone_number, country) 
VALUES
('Liam', 'Schulz', 'liam.schulz@gmail.com', 'Male', '1994-03-14', '+49 171 301001', 'Germany'),
('Sofia', 'Rossi', 'sofia.rossi@gmail.com', 'Female', '1988-09-27', '+49 171 301002', 'Italy'),
('Mateo', 'Silva', 'mateo.silva@gmail.com', 'Male', '2001-06-05', '+49 171 301003', 'Portugal'),
('Ananya', 'Patel', 'ananya.patel@gmail.com', 'Female', '1995-01-19', '+49 171 301004', 'India'),
('Jakub', 'Nowak', 'jakub.nowak@gmail.com', 'Male', '1990-12-08', '+49 171 301005', 'Poland'),
('Chloé', 'Dubois', 'chloe.dubois@gmail.com', 'Female', '1999-07-22', '+49 171 301006', 'France'),
('Tariq', 'Hassan', 'tariq.hassan@gmail.com', 'Male', '1987-02-11', '+49 171 301007', 'Egypt'),
('Mei', 'Chen', 'mei.chen@gmail.com', 'Female', '1993-10-30', '+49 171 301008', 'China'),
('Lukas', 'Horvat', 'lukas.horvat@gmail.com', 'Male', '1996-05-15', '+49 171 301009', 'Croatia'),
('Nadia', 'Khoury', 'nadia.khoury@gmail.com', 'Female', '1991-08-04', '+49 171 301010', 'Jordan'),
('Bram', 'Peeters', 'bram.peeters@gmail.com', 'Male', '1989-04-26', '+49 171 301011', 'Belgium'),
('Elena', 'Popescu', 'elena.popescu@gmail.com', 'Female', '1998-11-12', '+49 171 301012', 'Romania'),
('Jonas', 'Lindqvist', 'jonas.lindqvist@gmail.com', 'Male', '1992-04-18', '+49 171 301013', 'Sweden'),
('Hannah', 'Gruber', 'hannah.gruber@gmail.com', 'Female', '1997-08-23', '+49 171 301014', 'Austria'),
('Diego', 'Vargas', 'diego.vargas@gmail.com', 'Male', '1985-11-02', '+49 171 301015', 'Spain');

-- 4. Appointments
INSERT INTO appointments (appointment_date, appointment_time, appointment_status, notes, patient_id, doctor_id) 
VALUES
('2026-11-10', '09:00:00', 'Completed', 'Annual heart checkup and ECG', 1, 1),
('2026-11-11', '10:30:00', 'Completed', 'Right ankle sprain follow-up', 2, 2),
('2026-11-12', '11:15:00', 'Completed', 'Routine blood panel review', 3, 3),
('2026-11-13', '13:00:00', 'Cancelled', NULL, 4, 4),
('2026-11-14', '08:45:00', 'Completed', 'Vaccination and growth check', 5, 5),
('2026-11-15', '15:20:00', 'Scheduled', 'Seasonal skin rash evaluation', 6, 6),
('2026-11-16', '10:00:00', 'Completed', 'Eye pressure and vision test', 7, 7),
('2026-11-17', '14:40:00', 'Completed', 'Chronic sinus congestion', 8, 8),
('2026-11-18', '09:30:00', 'Scheduled', 'Initial consultation', 9, 9),
('2026-11-19', '16:00:00', 'Completed', 'Thyroid hormone lab review', 10, 10),
('2026-11-20', '11:45:00', 'No-Show', NULL, 11, 11),
('2026-11-21', '13:30:00', 'Completed', 'Acid reflux follow-up', 12, 12),
('2026-11-22', '09:15:00', 'Completed', 'Follow-up lab and scan review', 13, 13),
('2026-11-23', '14:00:00', 'Scheduled', 'Lower back X-ray consultation', 14, 14),
('2026-11-24', '16:30:00', 'Completed', 'Minor sprain assessment and taping', 15, 15);

-- 5. Billings
INSERT INTO billings (appointment_id, total_amount, payment_status, payment_method, issue_date) 
VALUES
(1, 160.00, 'Paid', 'Card', '2026-11-10'),
(2, 135.00, 'Paid', 'Cash', '2026-11-11'),
(3, 95.00, 'Paid', 'Bank Transfer', '2026-11-12'),
(4, 0.00, 'Cancelled', 'Card', '2026-11-13'),
(5, 80.00, 'Paid', 'Card', '2026-11-14'),
(6, 110.00, 'Pending', 'Card', '2026-11-15'),
(7, 125.00, 'Paid', 'Card', '2026-11-16'),
(8, 105.00, 'Pending', 'Cash', '2026-11-17'),
(9, 150.00, 'Pending', 'Bank Transfer', '2026-11-18'),
(10, 140.00, 'Paid', 'Bank Transfer', '2026-11-19'),
(11, 50.00, 'Pending', 'Card', '2026-11-20'),
(12, 130.00, 'Paid', 'Card', '2026-11-21'),
(13, 210.00, 'Paid', 'Card', '2026-11-22'),
(14, 120.00, 'Pending', 'Bank Transfer', '2026-11-23'),
(15, 90.00, 'Paid', 'Cash', '2026-11-24');
