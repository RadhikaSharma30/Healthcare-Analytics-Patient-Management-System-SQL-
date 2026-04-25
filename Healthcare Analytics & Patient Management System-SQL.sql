Create database Hospital;
use Hospital;

#patients table
CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    city VARCHAR(50),
    blood_group varchar(20));
    
   
    #doctors table
    CREATE TABLE  doctors(
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(50),
    specialization VARCHAR(50),
    experience varchar(10));
    
    #appointment table
    CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id));
    
    #treatment table
    CREATE TABLE treatments (
    treatment_id INT PRIMARY KEY,
    appointment_id INT,
    diagnosis VARCHAR(50),
    treatment_cost DECIMAL(10,2),
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id));

  #bills table
CREATE TABLE bills (
    bill_id INT PRIMARY KEY,
    appointment_id INT,
    total_amount DECIMAL(10,2),
    status VARCHAR(20),
    payment_mode varchar(20),
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id));
    
    
SELECT * FROM patients;
SELECT * FROM doctors;
SELECT * FROM appointments;
SELECT * FROM treatments;
SELECT * FROM bills;

----#Shows preview of patient table
SELECT * FROM patients LIMIT 10;

#Count total records from each table
SELECT
(SELECT COUNT(*) FROM patients) AS Patients,
(SELECT COUNT(*) FROM doctors) AS doctors,
(SELECT COUNT(*) FROM appointments) AS Appointments,
(SELECT COUNT(*) FROM treatments) AS Treatments,
(SELECT COUNT(*) FROM bills) AS Bills;


 #Finds patients by gender   
SELECT gender, COUNT(*) AS Total FROM patients GROUP BY gender;

 #Finds total number of bill and total revenue   
SELECT count(*) AS num_bill , sum(total_amount) AS Total_Revenue FROM bills;

#Finds list of patients older than 60
SELECT * FROM patients WHERE age>60;

#Total number of doctors from each specialization
SELECT  specialization , COUNT(*) AS TotalDoctors FROM doctors GROUP BY specialization;
 
 #Finds average treatment cost per diagnosis
SELECT diagnosis, avg(treatment_cost)    
FROM treatments    
GROUP BY diagnosis;

#Finds number of monthly appointments
SELECT date_format(appointment_date,' %Y-%M') AS month,
COUNT(*) AS Total_appointments
FROM appointments
GROUP  BY month
ORDER BY month DESC;
    
#Finds total amount and bills for paid and pending status
SELECT status,
COUNT(*) AS Total_bills,
SUM(total_amount) AS TotalAmount
FROM bills
GROUP BY status;

#Finds patient with multiple visit
SELECT p.name,
COUNT(a.appointment_id) AS visit_count
FROM patients p
JOIN appointments a ON p.patient_id=a.patient_id
GROUP BY p.name
HAVING COUNT(a.appointment_id)>1
ORDER BY visit_count DESC;

#Finds most used payment mode used by patients
SELECT b.payment_mode,
       COUNT(DISTINCT p.patient_id) AS patient_count
FROM patients p
JOIN appointments a ON p.patient_id = a.patient_id
JOIN bills b ON a.appointment_id = b.appointment_id
GROUP BY b.payment_mode
ORDER BY patient_count DESC;

#Finds Top 5 Revenue Generating Doctors
SELECT d.doctor_name,
SUM(b.total_amount) AS revenue
FROM doctors d
JOIN appointments a ON d.doctor_id = a.doctor_id
JOIN bills b ON a.appointment_id = b.appointment_id
GROUP BY d.doctor_name
ORDER BY revenue desc
LIMIT 5;


    
    
    
    
    
    