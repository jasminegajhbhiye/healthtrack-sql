CREATE DATABASE healthtrack_db;
USE healthtrack_db;

CREATE TABLE departments (
    dept_id INT AUTO_INCREMENT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    floor_number INT,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    specialization VARCHAR(100),
    dept_id INT,
    experience_years INT,
    consultation_fee DECIMAL(10,2),
    email VARCHAR(100),
    phone VARCHAR(15),
    joining_date DATE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    dob DATE,
    gender VARCHAR(10),
    blood_group VARCHAR(5),
    phone VARCHAR(15),
    email VARCHAR(100),
    address TEXT,
    emergency_contact VARCHAR(15),
    registered_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE hospital_beds (
    bed_id INT AUTO_INCREMENT PRIMARY KEY,
    bed_number VARCHAR(20) NOT NULL,
    ward_name VARCHAR(100),
    dept_id INT,
    is_occupied BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE admissions (
    admission_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    bed_id INT,
    admission_date DATE NOT NULL,
    discharge_date DATE,
    diagnosis TEXT,
    status VARCHAR(20) DEFAULT 'admitted',
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
    FOREIGN KEY (bed_id) REFERENCES hospital_beds(bed_id)
);

CREATE TABLE appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE NOT NULL,
    appointment_time TIME,
    status VARCHAR(20) DEFAULT 'scheduled',
    notes TEXT,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

CREATE TABLE billing (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    admission_id INT,
    consultation_fee DECIMAL(10,2) DEFAULT 0,
    bed_charges DECIMAL(10,2) DEFAULT 0,
    medicine_charges DECIMAL(10,2) DEFAULT 0,
    lab_charges DECIMAL(10,2) DEFAULT 0,
    total_amount DECIMAL(10,2),
    payment_status VARCHAR(20) DEFAULT 'pending',
    bill_date TIMESTAMP DEFAULT NOW(),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (admission_id) REFERENCES admissions(admission_id)
);

CREATE TABLE medications (
    medication_id INT AUTO_INCREMENT PRIMARY KEY,
    medication_name VARCHAR(150) NOT NULL,
    category VARCHAR(100),
    price_per_unit DECIMAL(10,2),
    stock_quantity INT DEFAULT 0
);

CREATE TABLE prescriptions (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    admission_id INT,
    medication_id INT,
    dosage VARCHAR(100),
    duration_days INT,
    prescribed_date DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
    FOREIGN KEY (admission_id) REFERENCES admissions(admission_id),
    FOREIGN KEY (medication_id) REFERENCES medications(medication_id)
);

CREATE TABLE lab_tests (
    test_id INT AUTO_INCREMENT PRIMARY KEY,
    test_name VARCHAR(150) NOT NULL,
    category VARCHAR(100),
    normal_range VARCHAR(100),
    price DECIMAL(10,2)
);

CREATE TABLE lab_results (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    test_id INT,
    admission_id INT,
    result_value VARCHAR(100),
    test_date DATE DEFAULT (CURRENT_DATE),
    is_abnormal BOOLEAN DEFAULT FALSE,
    remarks TEXT,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (test_id) REFERENCES lab_tests(test_id),
    FOREIGN KEY (admission_id) REFERENCES admissions(admission_id)
);

CREATE TABLE insurance (
    insurance_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    provider_name VARCHAR(150),
    policy_number VARCHAR(100) UNIQUE,
    coverage_amount DECIMAL(10,2),
    expiry_date DATE,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

CREATE TABLE staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    role VARCHAR(100),
    dept_id INT,
    phone VARCHAR(15),
    email VARCHAR(100),
    salary DECIMAL(10,2),
    joining_date DATE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE shifts (
    shift_id INT AUTO_INCREMENT PRIMARY KEY,
    staff_id INT,
    shift_date DATE,
    shift_start TIME,
    shift_end TIME,
    shift_type VARCHAR(20),
    FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
);
SHOW TABLES;

INSERT INTO departments (dept_name, floor_number) VALUES
('Cardiology', 3),
('Neurology', 4),
('Orthopedics', 2),
('Pediatrics', 1),
('Oncology', 5),
('Emergency', 0),
('Dermatology', 2);

INSERT INTO doctors (full_name, specialization, dept_id, experience_years, consultation_fee, email, phone, joining_date) VALUES
('Dr. Rajesh Sharma', 'Cardiologist', 1, 15, 1500.00, 'rajesh@healthtrack.com', '9876543210', '2010-03-15'),
('Dr. Priya Mehta', 'Neurologist', 2, 12, 1800.00, 'priya@healthtrack.com', '9876543211', '2012-06-20'),
('Dr. Anil Verma', 'Orthopedic Surgeon', 3, 10, 1200.00, 'anil@healthtrack.com', '9876543212', '2014-01-10'),
('Dr. Sunita Patel', 'Pediatrician', 4, 8, 1000.00, 'sunita@healthtrack.com', '9876543213', '2016-09-05'),
('Dr. Mohit Gupta', 'Oncologist', 5, 20, 2000.00, 'mohit@healthtrack.com', '9876543214', '2005-11-30'),
('Dr. Neha Singh', 'Emergency Specialist', 6, 7, 900.00, 'neha@healthtrack.com', '9876543215', '2017-04-22'),
('Dr. Vikram Joshi', 'Dermatologist', 7, 9, 1100.00, 'vikram@healthtrack.com', '9876543216', '2015-08-18');

INSERT INTO patients (full_name, dob, gender, blood_group, phone, email, address, emergency_contact) VALUES
('Rahul Kumar', '1990-05-15', 'Male', 'A+', '9111111111', 'rahul@gmail.com', 'Delhi', '9111111112'),
('Priya Sharma', '1985-08-22', 'Female', 'B+', '9222222222', 'priya@gmail.com', 'Mumbai', '9222222223'),
('Amit Singh', '1978-03-10', 'Male', 'O+', '9333333333', 'amit@gmail.com', 'Pune', '9333333334'),
('Sunita Devi', '1995-11-30', 'Female', 'AB+', '9444444444', 'sunita@gmail.com', 'Jaipur', '9444444445'),
('Rohit Verma', '1982-07-25', 'Male', 'B-', '9555555555', 'rohit@gmail.com', 'Lucknow', '9555555556'),
('Anjali Gupta', '1993-01-18', 'Female', 'A-', '9666666666', 'anjali@gmail.com', 'Agra', '9666666667'),
('Deepak Patel', '1970-09-05', 'Male', 'O-', '9777777777', 'deepak@gmail.com', 'Surat', '9777777778'),
('Kavita Joshi', '1988-04-12', 'Female', 'AB-', '9888888888', 'kavita@gmail.com', 'Bhopal', '9888888889'),
('Suresh Yadav', '1975-12-20', 'Male', 'A+', '9999999999', 'suresh@gmail.com', 'Kanpur', '9999999990'),
('Meena Rawat', '1998-06-08', 'Female', 'B+', '9000000000', 'meena@gmail.com', 'Dehradun', '9000000001');


INSERT INTO hospital_beds (bed_number, ward_name, dept_id, is_occupied) VALUES
('C-101', 'Cardiology Ward', 1, FALSE),
('C-102', 'Cardiology Ward', 1, FALSE),
('N-201', 'Neurology Ward', 2, FALSE),
('N-202', 'Neurology Ward', 2, FALSE),
('O-301', 'Orthopedic Ward', 3, FALSE),
('O-302', 'Orthopedic Ward', 3, FALSE),
('P-401', 'Pediatric Ward', 4, FALSE),
('P-402', 'Pediatric Ward', 4, FALSE),
('ON-501', 'Oncology Ward', 5, FALSE),
('E-001', 'Emergency Ward', 6, FALSE),
('E-002', 'Emergency Ward', 6, FALSE),
('D-601', 'Dermatology Ward', 7, FALSE);


INSERT INTO admissions (patient_id, doctor_id, bed_id, admission_date, discharge_date, diagnosis, status) VALUES
(1, 1, 1, '2024-01-05', '2024-01-12', 'Heart blockage', 'discharged'),
(2, 2, 3, '2024-01-10', '2024-01-18', 'Migraine severe', 'discharged'),
(3, 3, 5, '2024-02-01', '2024-02-10', 'Knee replacement', 'discharged'),
(4, 4, 7, '2024-02-15', '2024-02-20', 'Viral fever', 'discharged'),
(5, 1, 2, '2024-03-01', '2024-03-08', 'Chest pain', 'discharged'),
(6, 5, 9, '2024-03-10', '2024-03-25', 'Chemotherapy cycle 1', 'discharged'),
(7, 6, 10, '2024-04-01', '2024-04-03', 'Accident injury', 'discharged'),
(8, 2, 4, '2024-04-15', '2024-04-22', 'Epilepsy', 'discharged'),
(1, 1, 1, '2024-02-01', '2024-02-07', 'Heart checkup', 'discharged'),
(9, 3, 6, '2024-05-01', '2024-05-15', 'Spine surgery', 'discharged'),
(10, 4, 8, '2024-05-10', '2024-05-14', 'Dengue fever', 'discharged'),
(2, 2, 3, '2024-05-20', NULL, 'Brain scan', 'admitted');


INSERT INTO appointments (patient_id, doctor_id, appointment_date, appointment_time, status, notes) VALUES
(1, 1, '2024-06-01', '10:00:00', 'completed', 'Regular checkup'),
(2, 2, '2024-06-02', '11:00:00', 'completed', 'Headache complaint'),
(3, 3, '2024-06-03', '09:30:00', 'completed', 'Knee pain followup'),
(4, 4, '2024-06-04', '14:00:00', 'completed', 'Fever checkup'),
(5, 1, '2024-06-05', '10:30:00', 'completed', 'BP monitoring'),
(6, 5, '2024-06-06', '15:00:00', 'completed', 'Cancer followup'),
(7, 6, '2024-06-07', '08:00:00', 'completed', 'Wound dressing'),
(8, 2, '2024-06-08', '11:30:00', 'completed', 'Neuro checkup'),
(9, 3, '2024-06-10', '09:00:00', 'scheduled', 'Post surgery followup'),
(10, 4, '2024-06-11', '14:30:00', 'scheduled', 'Blood test review'),
(1, 1, '2024-06-15', '10:00:00', 'scheduled', 'Heart monitoring'),
(2, 2, '2024-06-16', '11:00:00', 'scheduled', 'MRI review');


INSERT INTO medications (medication_name, category, price_per_unit, stock_quantity) VALUES
('Aspirin', 'Blood Thinner', 5.00, 1000),
('Atorvastatin', 'Cholesterol', 15.00, 500),
('Metformin', 'Diabetes', 8.00, 800),
('Amlodipine', 'Blood Pressure', 12.00, 600),
('Paracetamol', 'Painkiller', 3.00, 2000),
('Ibuprofen', 'Anti-inflammatory', 6.00, 1500),
('Omeprazole', 'Antacid', 10.00, 700),
('Amoxicillin', 'Antibiotic', 20.00, 400),
('Cetirizine', 'Antiallergic', 7.00, 900),
('Morphine', 'Pain Relief', 50.00, 200),
('Cyclophosphamide', 'Chemotherapy', 500.00, 100),
('Phenytoin', 'Anticonvulsant', 25.00, 300);


INSERT INTO prescriptions (patient_id, doctor_id, admission_id, medication_id, dosage, duration_days, prescribed_date) VALUES
(1, 1, 1, 1, '75mg once daily', 30, '2024-01-05'),
(1, 1, 1, 2, '10mg once daily', 60, '2024-01-05'),
(2, 2, 2, 5, '500mg twice daily', 7, '2024-01-10'),
(3, 3, 3, 6, '400mg thrice daily', 10, '2024-02-01'),
(4, 4, 4, 5, '500mg twice daily', 5, '2024-02-15'),
(5, 1, 5, 4, '5mg once daily', 30, '2024-03-01'),
(5, 1, 5, 1, '75mg once daily', 30, '2024-03-01'),
(6, 5, 6, 11, '500mg weekly', 90, '2024-03-10'),
(7, 6, 7, 10, '10mg as needed', 5, '2024-04-01'),
(8, 2, 8, 12, '100mg twice daily', 30, '2024-04-15'),
(9, 3, 10, 6, '400mg thrice daily', 15, '2024-05-01'),
(10, 4, 11, 5, '500mg twice daily', 5, '2024-05-10');


INSERT INTO lab_tests (test_name, category, normal_range, price) VALUES
('Complete Blood Count', 'Hematology', 'WBC: 4000-11000', 300.00),
('Blood Sugar Fasting', 'Biochemistry', '70-100 mg/dL', 150.00),
('ECG', 'Cardiology', 'Normal sinus rhythm', 500.00),
('MRI Brain', 'Radiology', 'No abnormality', 3000.00),
('X-Ray Knee', 'Radiology', 'No fracture', 800.00),
('Liver Function Test', 'Biochemistry', 'ALT: 7-56 U/L', 600.00),
('Kidney Function Test', 'Biochemistry', 'Creatinine: 0.6-1.2', 500.00),
('Lipid Profile', 'Biochemistry', 'Total cholesterol < 200', 700.00),
('Urine Routine', 'Pathology', 'No infection', 100.00),
('CT Scan Chest', 'Radiology', 'No abnormality', 4000.00),
('Biopsy', 'Pathology', 'No malignancy', 2000.00),
('EEG', 'Neurology', 'Normal brain activity', 1500.00);


INSERT INTO lab_results (patient_id, test_id, admission_id, result_value, test_date, is_abnormal, remarks) VALUES
(1, 3, 1, 'Abnormal rhythm detected', '2024-01-05', TRUE, 'Immediate cardiology review needed'),
(1, 8, 1, 'Total cholesterol 250 mg/dL', '2024-01-05', TRUE, 'High cholesterol'),
(2, 4, 2, 'No structural abnormality', '2024-01-10', FALSE, 'Normal MRI'),
(2, 1, 2, 'WBC 12000', '2024-01-10', TRUE, 'Slightly elevated WBC'),
(3, 5, 3, 'Moderate joint wear', '2024-02-01', TRUE, 'Surgery recommended'),
(4, 1, 4, 'WBC 9000', '2024-02-15', FALSE, 'Normal'),
(4, 2, 4, 'Blood sugar 110 mg/dL', '2024-02-15', TRUE, 'Slightly high'),
(5, 3, 5, 'Normal sinus rhythm', '2024-03-01', FALSE, 'Normal ECG'),
(6, 11, 6, 'Malignant cells present', '2024-03-10', TRUE, 'Cancer confirmed'),
(7, 1, 7, 'WBC 15000', '2024-04-01', TRUE, 'High WBC infection'),
(8, 12, 8, 'Abnormal brain waves', '2024-04-15', TRUE, 'Epilepsy confirmed'),
(9, 10, 10, 'Spinal compression L4-L5', '2024-05-01', TRUE, 'Surgery required');


INSERT INTO insurance (patient_id, provider_name, policy_number, coverage_amount, expiry_date) VALUES
(1, 'Star Health Insurance', 'SHI-001-2024', 500000.00, '2025-12-31'),
(2, 'HDFC ERGO', 'HDFC-002-2024', 300000.00, '2025-06-30'),
(3, 'Bajaj Allianz', 'BAJ-003-2024', 400000.00, '2025-09-30'),
(4, 'New India Assurance', 'NIA-004-2024', 200000.00, '2025-03-31'),
(5, 'ICICI Lombard', 'ICL-005-2024', 600000.00, '2025-11-30'),
(6, 'United India Insurance', 'UII-006-2024', 750000.00, '2025-08-31'),
(7, 'Max Bupa', 'MAX-007-2024', 350000.00, '2025-07-31'),
(8, 'Religare Health', 'REL-008-2024', 450000.00, '2025-10-31'),
(9, 'Aditya Birla Health', 'ABH-009-2024', 550000.00, '2025-05-31'),
(10, 'Star Health Insurance', 'SHI-010-2024', 250000.00, '2025-04-30');


INSERT INTO billing (patient_id, admission_id, consultation_fee, bed_charges, medicine_charges, lab_charges, total_amount, payment_status, bill_date) VALUES
(1, 1, 1500.00, 10500.00, 500.00, 1200.00, 13700.00, 'paid', '2024-01-12'),
(2, 2, 1800.00, 12000.00, 300.00, 3500.00, 17600.00, 'paid', '2024-01-18'),
(3, 3, 1200.00, 13500.00, 600.00, 800.00, 16100.00, 'paid', '2024-02-10'),
(4, 4, 1000.00, 7500.00, 150.00, 400.00, 9050.00, 'paid', '2024-02-20'),
(5, 5, 1500.00, 10500.00, 800.00, 500.00, 13300.00, 'paid', '2024-03-08'),
(6, 6, 2000.00, 22500.00, 5000.00, 2000.00, 31500.00, 'pending', '2024-03-25'),
(7, 7, 900.00, 3000.00, 500.00, 300.00, 4700.00, 'paid', '2024-04-03'),
(8, 8, 1800.00, 10500.00, 2500.00, 1500.00, 16300.00, 'paid', '2024-04-22'),
(9, 10, 1200.00, 21000.00, 600.00, 4000.00, 26800.00, 'pending', '2024-05-15'),
(10, 11, 1000.00, 6000.00, 150.00, 100.00, 7250.00, 'paid', '2024-05-14');


INSERT INTO staff (full_name, role, dept_id, phone, email, salary, joining_date) VALUES
('Ramesh Kumar', 'Head Nurse', 1, '8111111111', 'ramesh@healthtrack.com', 45000.00, '2015-03-10'),
('Sita Devi', 'Nurse', 2, '8222222222', 'sita@healthtrack.com', 35000.00, '2018-06-15'),
('Mahesh Singh', 'Lab Technician', 3, '8333333333', 'mahesh@healthtrack.com', 30000.00, '2019-01-20'),
('Geeta Patel', 'Nurse', 4, '8444444444', 'geeta@healthtrack.com', 35000.00, '2017-09-05'),
('Suresh Gupta', 'Ward Boy', 5, '8555555555', 'suresh@healthtrack.com', 20000.00, '2020-11-30'),
('Pooja Sharma', 'Receptionist', 6, '8666666666', 'pooja@healthtrack.com', 25000.00, '2021-04-22'),
('Vikash Yadav', 'Lab Technician', 7, '8777777777', 'vikash@healthtrack.com', 30000.00, '2018-08-18'),
('Anita Verma', 'Head Nurse', 2, '8888888888', 'anita@healthtrack.com', 45000.00, '2014-02-14'),
('Raju Mehta', 'Ward Boy', 1, '8999999999', 'raju@healthtrack.com', 20000.00, '2022-07-01'),
('Kavya Joshi', 'Nurse', 6, '8000000000', 'kavya@healthtrack.com', 35000.00, '2019-05-25');


INSERT INTO shifts (staff_id, shift_date, shift_start, shift_end, shift_type) VALUES
(1, '2024-06-01', '08:00:00', '16:00:00', 'Morning'),
(2, '2024-06-01', '16:00:00', '00:00:00', 'Evening'),
(3, '2024-06-01', '00:00:00', '08:00:00', 'Night'),
(4, '2024-06-01', '08:00:00', '16:00:00', 'Morning'),
(5, '2024-06-02', '16:00:00', '00:00:00', 'Evening'),
(6, '2024-06-02', '08:00:00', '16:00:00', 'Morning'),
(7, '2024-06-02', '00:00:00', '08:00:00', 'Night'),
(8, '2024-06-03', '08:00:00', '16:00:00', 'Morning'),
(9, '2024-06-03', '16:00:00', '00:00:00', 'Evening'),
(10, '2024-06-03', '00:00:00', '08:00:00', 'Night');


SELECT 
    d.dept_name,
    COUNT(DISTINCT a.patient_id) AS total_patients,
    SUM(b.total_amount) AS total_revenue,
    AVG(b.total_amount) AS avg_bill_per_patient
FROM departments d
JOIN doctors doc ON d.dept_id = doc.dept_id
JOIN admissions a ON doc.doctor_id = a.doctor_id
JOIN billing b ON a.admission_id = b.admission_id
GROUP BY d.dept_name
ORDER BY total_revenue DESC;


SELECT 
    p.full_name,
    a.admission_date,
    a.discharge_date,
    LAG(a.discharge_date) OVER (
        PARTITION BY a.patient_id 
        ORDER BY a.admission_date
    ) AS previous_discharge,
    DATEDIFF(a.admission_date, 
        LAG(a.discharge_date) OVER (
            PARTITION BY a.patient_id 
            ORDER BY a.admission_date
        )
    ) AS days_gap
FROM admissions a
JOIN patients p ON a.patient_id = p.patient_id
ORDER BY a.patient_id, a.admission_date;


SELECT 
    doc.full_name AS doctor_name,
    d.dept_name,
    COUNT(a.admission_id) AS total_admissions,
    SUM(b.total_amount) AS total_revenue_generated,
    RANK() OVER (
        PARTITION BY d.dept_name 
        ORDER BY SUM(b.total_amount) DESC
    ) AS dept_rank
FROM doctors doc
JOIN departments d ON doc.dept_id = d.dept_id
JOIN admissions a ON doc.doctor_id = a.doctor_id
JOIN billing b ON a.admission_id = b.admission_id
GROUP BY doc.full_name, d.dept_name
ORDER BY d.dept_name, dept_rank;


SELECT 
    p.full_name,
    p.phone,
    d.dept_name,
    b.total_amount,
    b.payment_status,
    i.provider_name AS insurance_company,
    i.coverage_amount
FROM billing b
JOIN patients p ON b.patient_id = p.patient_id
JOIN admissions a ON b.admission_id = a.admission_id
JOIN doctors doc ON a.doctor_id = doc.doctor_id
JOIN departments d ON doc.dept_id = d.dept_id
LEFT JOIN insurance i ON p.patient_id = i.patient_id
WHERE b.payment_status = 'pending'
ORDER BY b.total_amount DESC;


SELECT 
    p.full_name,
    lt.test_name,
    lr.result_value,
    lr.remarks,
    lr.test_date,
    doc.full_name AS doctor_name,
    d.dept_name
FROM lab_results lr
JOIN patients p ON lr.patient_id = p.patient_id
JOIN lab_tests lt ON lr.test_id = lt.test_id
JOIN admissions a ON lr.admission_id = a.admission_id
JOIN doctors doc ON a.doctor_id = doc.doctor_id
JOIN departments d ON doc.dept_id = d.dept_id
WHERE lr.is_abnormal = TRUE
ORDER BY lr.test_date DESC;


SELECT 
    m.medication_name,
    m.category,
    COUNT(p.prescription_id) AS times_prescribed,
    SUM(p.duration_days) AS total_days_prescribed,
    m.price_per_unit,
    COUNT(p.prescription_id) * m.price_per_unit AS total_revenue
FROM medications m
JOIN prescriptions p ON m.medication_id = p.medication_id
GROUP BY m.medication_name, m.category, m.price_per_unit
ORDER BY times_prescribed DESC;


DELIMITER //
CREATE PROCEDURE generate_bill(
    IN p_patient_id INT, 
    IN p_admission_id INT
)
BEGIN
    DECLARE days_stayed INT;
    DECLARE bed_charge DECIMAL(10,2);
    DECLARE consult_fee DECIMAL(10,2);
    DECLARE total DECIMAL(10,2);
    
    SELECT DATEDIFF(discharge_date, admission_date) 
    INTO days_stayed
    FROM admissions 
    WHERE admission_id = p_admission_id;
    
    SET bed_charge = days_stayed * 1500;
    SET consult_fee = 500;
    SET total = bed_charge + consult_fee;
    
    SELECT 
        p_patient_id AS patient_id,
        p_admission_id AS admission_id,
        consult_fee AS consultation_fee,
        bed_charge AS bed_charges,
        days_stayed AS days_admitted,
        total AS total_bill;
END //
DELIMITER ;

CALL generate_bill(1, 1);


DELIMITER //
CREATE TRIGGER update_bed_on_admission
AFTER INSERT ON admissions
FOR EACH ROW
BEGIN
    UPDATE hospital_beds 
    SET is_occupied = TRUE
    WHERE bed_id = NEW.bed_id;
END //
DELIMITER ;


DELIMITER //
CREATE TRIGGER update_bed_on_discharge
AFTER UPDATE ON admissions
FOR EACH ROW
BEGIN
    IF NEW.discharge_date IS NOT NULL 
    AND OLD.discharge_date IS NULL THEN
        UPDATE hospital_beds 
        SET is_occupied = FALSE
        WHERE bed_id = NEW.bed_id;
    END IF;
END //
DELIMITER ;


CREATE VIEW hospital_dashboard AS
SELECT 
    d.dept_name,
    COUNT(DISTINCT doc.doctor_id) AS total_doctors,
    COUNT(DISTINCT a.patient_id) AS total_patients,
    COUNT(DISTINCT hb.bed_id) AS total_beds,
    SUM(CASE WHEN hb.is_occupied = TRUE THEN 1 ELSE 0 END) AS occupied_beds,
    SUM(b.total_amount) AS total_revenue
FROM departments d
LEFT JOIN doctors doc ON d.dept_id = doc.dept_id
LEFT JOIN admissions a ON doc.doctor_id = a.doctor_id
LEFT JOIN hospital_beds hb ON d.dept_id = hb.dept_id
LEFT JOIN billing b ON a.admission_id = b.admission_id
GROUP BY d.dept_name;

SELECT * FROM hospital_dashboard;


CREATE INDEX idx_patient_name ON patients(full_name);
CREATE INDEX idx_admission_date ON admissions(admission_date);
CREATE INDEX idx_billing_status ON billing(payment_status);
