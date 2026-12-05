CREATE SCHEMA hospital

USE hospital;

CREATE TABLE patients( 
patient_id INT AUTO_INCREMENT PRIMARY KEY,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
email VARCHAR(50) NOT NULL,
gender VARCHAR(10) NOT NULL,
date_of_birth DATE  NOT NULL,
phone_number VARCHAR(20),
country VARCHAR(10) NOT NULL
);

CREATE TABLE departments(
dept_id INT AUTO_INCREMENT PRIMARY KEY,
dept_name VARCHAR(50) NOT NULL,
location VARCHAR(50)
);

CREATE TABLE doctors(
doctor_id INT AUTO_INCREMENT PRIMARY KEY,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
specialisation VARCHAR(50) NOT NULL,
phone_number VARCHAR(20),
salary DECIMAL(10,2),
dept_id INT,
FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE appointments(
appointment_id INT AUTO_INCREMENT PRIMARY KEY,
appointment_date DATE NOT NULL,
appointment_time TIME NOT NULL,
appointment_status VARCHAR(50) NOT NULL,
notes VARCHAR(50),
patient_id INT,
doctor_id INT,
FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

CREATE TABLE billings(
billing_id INT AUTO_INCREMENT PRIMARY KEY,
appointment_id INT,
total_amount DECIMAL(10,2) NOT NULL,
payment_status VARCHAR(20) DEFAULT 'Pending',
payment_method VARCHAR(20) NOT NULL,
issue_date DATE NOT NULL,
FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);
