DROP TABLE IF EXISTS Governs, Records,
Test_Report, Bills, Assigned, Consults,
Receptionist, Nurse, Doctor, Rooms,
Employee, Patient;

CREATE DATABASE Hospital;
use Hospital;

CREATE TABLE Patient (
P_ID INT PRIMARY KEY,
Name VARCHAR(100),
Age INT,
Gender VARCHAR(10),
DOB DATE,
Mob_No VARCHAR(15),
UNIQUE(Mob_No)
);

CREATE TABLE Employee (
E_ID INT PRIMARY KEY,
Name VARCHAR(100),

Mob_No VARCHAR(15),
Address VARCHAR(255),
State VARCHAR(50),
City VARCHAR(50),
Pin_No VARCHAR(10),
Salary DECIMAL(10,2),
Sex VARCHAR(10)
);

CREATE TABLE Doctor (
E_ID INT PRIMARY KEY,
Dept VARCHAR(100),
Qualification VARCHAR(100),
FOREIGN KEY (E_ID) REFERENCES
Employee(E_ID)
) COMMENT = 'Subtype of Employee';

CREATE TABLE Nurse (
E_ID INT PRIMARY KEY,
FOREIGN KEY (E_ID) REFERENCES
Employee(E_ID)
) COMMENT = 'Subtype of Employee';

CREATE TABLE Receptionist (
E_ID INT PRIMARY KEY,
FOREIGN KEY (E_ID) REFERENCES
Employee(E_ID)

) COMMENT = 'Subtype of Employee';

CREATE TABLE Rooms (
R_ID INT PRIMARY KEY,
Type VARCHAR(50),
Capacity INT,
Availability BOOLEAN
);

CREATE TABLE Consults (
P_ID INT,
E_ID INT,
PRIMARY KEY (P_ID, E_ID),
FOREIGN KEY (P_ID) REFERENCES
Patient(P_ID),
FOREIGN KEY (E_ID) REFERENCES
Doctor(E_ID)
) COMMENT = 'Relationship: Patient CONSULTS
Doctor';

CREATE TABLE Assigned (
P_ID INT,
R_ID INT,
PRIMARY KEY (P_ID, R_ID),
FOREIGN KEY (P_ID) REFERENCES
Patient(P_ID),

FOREIGN KEY (R_ID) REFERENCES
Rooms(R_ID)
) COMMENT = 'Relationship: Patient ASSIGNED
to Room';

CREATE TABLE Bills (
B_ID INT PRIMARY KEY,
P_ID INT,
Amount DECIMAL(10,2),
FOREIGN KEY (P_ID) REFERENCES
Patient(P_ID)
) COMMENT = 'Relationship: Patient PAYS
Bills';

CREATE TABLE Test_Report (
Report_ID INT PRIMARY KEY,
P_ID INT,
Test_Type VARCHAR(50),
Result VARCHAR(100),
FOREIGN KEY (P_ID) REFERENCES
Patient(P_ID)
) COMMENT = 'Relationship: Patient HAS
Test_Report';

CREATE TABLE Records (
Record_No INT PRIMARY KEY,
App_No INT,

E_ID INT,
FOREIGN KEY (E_ID) REFERENCES
Receptionist(E_ID)
) COMMENT = 'Relationship: Receptionist
MAINTAINS Records';

CREATE TABLE Governs (
E_ID INT,
R_ID INT,
PRIMARY KEY (E_ID, R_ID),
FOREIGN KEY (E_ID) REFERENCES
Nurse(E_ID),
FOREIGN KEY (R_ID) REFERENCES
Rooms(R_ID)
) COMMENT = 'Relationship: Nurse GOVERNS
Room';

-- ==============================
-- INSERT SAMPLE DATA
-- ==============================

-- 1. Patient
INSERT INTO Patient (P_ID, Name,Age,Gender, DOB, Mob_No) VALUES
(1, 'Rahul Mehta', 30, 'Male', '1994-02-15',
'9876543210'),
(2, 'Priya Sharma', 25, 'Female', '1999-08-10', 
'9876543211'),
(3, 'Arjun Verma', 40, 'Male', '1984-05-20',
'9876543212');

-- 2. Employee
INSERT INTO Employee (E_ID, Name, Mob_No,
Address, State, City, Pin_No, Salary, Sex)
VALUES
(101, 'Dr. Neha Gupta', '9991112222', '123
MG Road', 'Delhi', 'New Delhi', '110001',
80000.00, 'Female'),
(102, 'Dr. Ramesh Kumar', '9991113333', '56
Park Street', 'Maharashtra', 'Mumbai',
'400001', 90000.00, 'Male'),
(201, 'Nurse Anjali', '9991114444', '12 Lake
View', 'Karnataka', 'Bangalore', '560001',
40000.00, 'Female'),
(202, 'Nurse Suresh', '9991115555', '88
Garden Road', 'Delhi', 'New Delhi',
'110002', 38000.00, 'Male'),
(301, 'Receptionist Pooja', '9991116666',
'14 Green Lane', 'Maharashtra', 'Pune',
'411001', 35000.00, 'Female');

-- 3. Subtypes

INSERT INTO Doctor (E_ID, Dept,
Qualification) VALUES
(101, 'Cardiology', 'MD'),
(102, 'Neurology', 'MS');

INSERT INTO Nurse (E_ID) VALUES
(201),
(202);

INSERT INTO Receptionist (E_ID) VALUES
(301);

-- 4. Rooms
INSERT INTO Rooms (R_ID, Type, Capacity,
Availability) VALUES
(1, 'ICU', 2, TRUE),
(2, 'General Ward', 5, TRUE),
(3, 'Private', 1, FALSE);

-- 5. Consults
INSERT INTO Consults (P_ID, E_ID) VALUES
(1, 101),
(2, 101),
(3, 102);

-- 6. Assigned
INSERT INTO Assigned (P_ID, R_ID) VALUES

(1, 1),
(2, 2),
(3, 3);

-- 7. Bills
INSERT INTO Bills (B_ID, P_ID, Amount)
VALUES
(501, 1, 15000.00),
(502, 2, 5000.00),
(503, 3, 25000.00);

-- 8. Test Reports
INSERT INTO Test_Report (Report_ID, P_ID,
Test_Type, Result) VALUES
(601, 1, 'Blood Test', 'Normal'),
(602, 2, 'X-Ray', 'Fracture Detected'),
(603, 3, 'MRI', 'Brain Scan Normal');

-- 9. Records
INSERT INTO Records (Record_No, App_No,
E_ID) VALUES
(701, 1001, 301),
(702, 1002, 301),
(703, 1003, 301);

-- 10. Governs
INSERT INTO Governs (E_ID, R_ID) VALUES

(201,
1),
(202,
2),
(201,
3);

-- INNER JOIN QUERY
-- 1.
SELECT 
    p.Name AS Patient_Name,
    t.Test_Type AS Disease,
    d.Dept AS Doctor_Department,
    e.Name AS Doctor_Name
FROM Patient p
INNER JOIN Consults c ON p.P_ID = c.P_ID
INNER JOIN Doctor d ON c.E_ID = d.E_ID
INNER JOIN Employee e ON d.E_ID = e.E_ID
INNER JOIN Test_Report t ON p.P_ID = t.P_ID;

-- 2.
SELECT 
    p.Name AS Patient_Name,
    b.B_ID AS Bill_ID,
    b.Amount AS Bill_Amount
FROM Bills b
INNER JOIN Patient p ON b.P_ID = p.P_ID;

-- 3.
SELECT 
    e.Name AS Doctor_Name,
    d.Dept AS Department,
    p.Name AS Patient_Name
FROM Doctor d
INNER JOIN Employee e ON d.E_ID = e.E_ID
INNER JOIN Consults c ON d.E_ID = c.E_ID
INNER JOIN Patient p ON c.P_ID = p.P_ID;

-- LEFT JOIN QUERY
-- 1.
SELECT 
    p.Name AS Patient_Name,
    e.Name AS Doctor_Name,
    d.Dept AS Department
FROM Patient p
LEFT JOIN Consults c ON p.P_ID = c.P_ID
LEFT JOIN Doctor d ON c.E_ID = d.E_ID
LEFT JOIN Employee e ON d.E_ID = e.E_ID;

-- 2. 
SELECT 
    p.Name AS Patient_Name,
    b.B_ID AS Bill_ID,
    b.Amount AS Bill_Amount
FROM Patient p
LEFT JOIN Bills b ON p.P_ID = b.P_ID;

-- 3. 
SELECT 
    p.Name AS Patient_Name,
    r.R_ID AS Room_ID,
    r.Type AS Room_Type
FROM Patient p
LEFT JOIN Assigned a ON p.P_ID = a.P_ID
LEFT JOIN Rooms r ON a.R_ID = r.R_ID;


-- RIGHT JOIN QUERY 
-- 1. Display all doctors and the patients they are treating, even if some doctors don’t currently have patients. 
SELECT 
    e.Name AS Doctor_Name,
    d.Dept AS Department,
    p.Name AS Patient_Name
FROM Patient p
RIGHT JOIN Consults c ON p.P_ID = c.P_ID
RIGHT JOIN Doctor d ON c.E_ID = d.E_ID
RIGHT JOIN Employee e ON d.E_ID = e.E_ID;

-- 2.Show all rooms and the patients assigned to them. Include rooms even if no patient is assigned. 
SELECT 
    r.R_ID AS Room_ID,
    r.Type AS Room_Type,
    p.Name AS Patient_Name
FROM Patient p
RIGHT JOIN Assigned a ON p.P_ID = a.P_ID
RIGHT JOIN Rooms r ON a.R_ID = r.R_ID;

-- 3.Show all doctors and their consultation details, even if some doctors haven’t yet consulted any patient. 
SELECT 
    e.Name AS Doctor_Name,
    d.Dept AS Department,
    c.P_ID AS Patient_ID
FROM Consults c
RIGHT JOIN Doctor d ON c.E_ID = d.E_ID
RIGHT JOIN Employee e ON d.E_ID = e.E_ID;


-- FULL JOIN (Simulated using UNION)
-- 1.Show all patients and all doctors, even if they are not connected
SELECT 
    p.Name AS Patient_Name,
    e.Name AS Doctor_Name,
    d.Dept AS Department
FROM Patient p
LEFT JOIN Consults c ON p.P_ID = c.P_ID
LEFT JOIN Doctor d ON c.E_ID = d.E_ID
LEFT JOIN Employee e ON d.E_ID = e.E_ID
UNION
SELECT 
    p.Name AS Patient_Name,
    e.Name AS Doctor_Name,
    d.Dept AS Department
FROM Patient p
RIGHT JOIN Consults c ON p.P_ID = c.P_ID
RIGHT JOIN Doctor d ON c.E_ID = d.E_ID
RIGHT JOIN Employee e ON d.E_ID = e.E_ID;

-- 2.Show all patients and their bills, but also display bills even if they don’t belong to any patient record.
SELECT 
    p.Name AS Patient_Name,
    b.B_ID AS Bill_ID,
    b.Amount AS Bill_Amount
FROM Patient p
LEFT JOIN Bills b ON p.P_ID = b.P_ID
UNION
SELECT 
    p.Name AS Patient_Name,
    b.B_ID AS Bill_ID,
    b.Amount AS Bill_Amount
FROM Patient p
RIGHT JOIN Bills b ON p.P_ID = b.P_ID;

-- CROSS JOIN QUERY
-- 1.Display all possible combinations of doctors and patients.
SELECT 
    p.Name AS Patient_Name,
    e.Name AS Doctor_Name,
    d.Dept AS Department
FROM Patient p
CROSS JOIN Doctor d
JOIN Employee e ON d.E_ID = e.E_ID;

-- 2.b) Show all possible pairs of patient names and room numbers.
SELECT 
    p.Name AS Patient_Name,
    r.R_ID AS Room_ID,
    r.Type AS Room_Type
FROM Patient p
CROSS JOIN Rooms r;


