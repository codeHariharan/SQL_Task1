CREATE DATABASE HospitalDB;
USE HospitalDB;

CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    name VARCHAR(100),
    location VARCHAR(100)
);


CREATE TABLE Doctor (
    doctor_id INT PRIMARY KEY,
    name VARCHAR(100),
    specialty VARCHAR(100),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);


CREATE TABLE Patient (
    patient_id INT PRIMARY KEY,
    name VARCHAR(100),
    gender VARCHAR(10),
    dob DATE,
    phone VARCHAR(15)
);


CREATE TABLE Appointment (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    reason VARCHAR(255),
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id)
);


CREATE TABLE Prescription (
    prescription_id INT PRIMARY KEY,
    appointment_id INT,
    medication TEXT,
    dosage VARCHAR(100),
    FOREIGN KEY (appointment_id) REFERENCES Appointment(appointment_id)
);

INSERT INTO Department (dept_id, name, location) VALUES
(1, 'Cardiology', 'Block A'),
(2, 'Neurology', 'Block B'),
(3, 'Orthopedics', 'Block C'),
(4, 'Pediatrics', 'Block D'),
(5, 'General Medicine', 'Block E');

INSERT INTO Doctor (doctor_id, name, specialty, dept_id) VALUES
(101, 'Dr. Ramesh Kumar', 'Cardiologist', 1),
(102, 'Dr. Priya Sharma', 'Neurologist', 2),
(103, 'Dr. Arjun Das', 'Orthopedic Surgeon', 3),
(104, 'Dr. Sneha Iyer', 'Pediatrician', 4),
(105, 'Dr. Vikram Patel', 'General Physician', 5);

SELECT * FROM Doctor; 