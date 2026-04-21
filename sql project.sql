-- Create Database
CREATE DATABASE HospitalDB;
USE HospitalDB;

-- Create Patients Table
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    phone VARCHAR(15),
    address VARCHAR(200)
);

-- Create Doctors Table
CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    specialization VARCHAR(100),
    phone VARCHAR(15),
    experience INT
);

-- Create Appointments Table
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

-- Create Treatments Table
CREATE TABLE Treatments (
    treatment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    diagnosis VARCHAR(200),
    treatment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

-- Create Medicines Table
CREATE TABLE Medicines (
    medicine_id INT PRIMARY KEY AUTO_INCREMENT,
    medicine_name VARCHAR(100),
    price DECIMAL(10,2),
    stock_quantity INT
);

-- Create Billing Table
CREATE TABLE Billing (
    bill_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    total_amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    bill_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- Insert Sample Patients
INSERT INTO Patients(name, age, gender, phone, address)
VALUES
('Rohit',22,'Male','9876543210','Mumbai'),
('Priya',25,'Female','9876543211','Pune'),
('Aman',30,'Male','9876543212','Delhi');

-- Insert Sample Doctors
INSERT INTO Doctors(name, specialization, phone, experience)
VALUES
('Dr. Sharma','Cardiologist','9991112221',10),
('Dr. Mehta','Dentist','9991112222',7),
('Dr. Khan','Neurologist','9991112223',12);

-- Insert Appointments
INSERT INTO Appointments(patient_id, doctor_id, appointment_date, status)
VALUES
(1,1,'2026-04-01','Completed'),
(2,2,'2026-04-05','Pending'),
(3,3,'2026-04-06','Completed');

-- Insert Billing
INSERT INTO Billing(patient_id, total_amount, payment_status, bill_date)
VALUES
(1,5000,'Paid','2026-04-01'),
(2,2500,'Pending','2026-04-05'),
(3,7000,'Paid','2026-04-06');

-- Query 1: All Patients
SELECT * FROM Patients;

-- Query 2: All Doctors
SELECT * FROM Doctors;

-- Query 3: Doctor with Most Appointments
SELECT d.name, COUNT(a.appointment_id) AS total_appointments
FROM Doctors d
JOIN Appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.name
ORDER BY total_appointments DESC;

-- Query 4: Monthly Revenue
SELECT MONTH(bill_date) AS month, SUM(total_amount) AS revenue
FROM Billing
GROUP BY MONTH(bill_date);

-- Query 5: Pending Payments
SELECT * FROM Billing
WHERE payment_status = 'Pending';

-- Query 6: Frequent Visiting Patients
SELECT p.name, COUNT(a.appointment_id) AS visits
FROM Patients p
JOIN Appointments a ON p.patient_id = a.patient_id
GROUP BY p.name
ORDER BY visits DESC;

-- Query 7: Doctors by Experience
SELECT * FROM Doctors
ORDER BY experience DESC;

-- Query 8: Patients with Completed Appointments
SELECT p.name, a.appointment_date
FROM Patients p
JOIN Appointments a ON p.patient_id = a.patient_id
WHERE a.status = 'Completed';

-- Query 9: Highest Bill
SELECT * FROM Billing
ORDER BY total_amount DESC
LIMIT 1;

-- Query 10: Total Patients by City
SELECT address AS city, COUNT(*) AS total_patients
FROM Patients
GROUP BY address;