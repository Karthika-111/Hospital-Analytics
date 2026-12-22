USE Hospital_DB;

-- 1. PATIENT ANALYSIS
SELECT COUNT(*) AS Total_Patients FROM patients;

SELECT Gender, COUNT(*) AS Patient_Count
FROM patients
GROUP BY Gender;

SELECT
  CASE
    WHEN Age < 18 THEN 'Child (0-17)'
    WHEN Age BETWEEN 18 AND 40 THEN 'Adult (18-40)'
    WHEN Age BETWEEN 41 AND 60 THEN 'Middle Age (41-60)'
    ELSE 'Senior (60+)'
  END AS Age_Group,
  COUNT(*) AS Patient_Count
FROM patients
GROUP BY Age_Group
ORDER BY Patient_Count DESC;

SELECT City, COUNT(*) AS Patient_Count
FROM patients
GROUP BY City
ORDER BY Patient_Count DESC
LIMIT 10;

-- 2. DOCTOR ANALYSIS
SELECT COUNT(*) AS Total_Doctors FROM doctors;

SELECT Specialization, COUNT(*) AS Doctor_Count
FROM doctors
GROUP BY Specialization
ORDER BY Doctor_Count DESC;

SELECT d.Doctor_Name, COUNT(a.Appointment_ID) AS Total_Appointments
FROM doctors d
JOIN appointments a ON a.Doctor_ID = d.Doctor_ID
GROUP BY d.Doctor_Name
ORDER BY Total_Appointments DESC
LIMIT 10;

-- 3. APPOINTMENT ANALYSIS
SELECT dept.Department_Name, COUNT(a.Appointment_ID) AS Total_Appointments
FROM appointments a
JOIN departments dept ON a.Department_ID = dept.Department_ID
GROUP BY dept.Department_Name
ORDER BY Total_Appointments DESC;

SELECT DATE_FORMAT(Appointment_Date, '%Y-%m') AS Month,
       COUNT(*) AS Total_Appointments
FROM appointments
GROUP BY Month
ORDER BY Month;

-- 4. ADMISSION ANALYSIS
SELECT
  COUNT(*) AS Total_Admissions,
  COUNT(Discharge_Date) AS Discharged_Patients,
  SUM(CASE WHEN Discharge_Date IS NULL THEN 1 ELSE 0 END) AS Still_In_Hospital
FROM admissions;

SELECT dept.Department_Name, COUNT(*) AS Total_Patients
FROM admissions adm
JOIN departments dept ON adm.Department_ID = dept.Department_ID
GROUP BY dept.Department_Name
ORDER BY Total_Patients DESC;

-- 5. BILLING ANALYSIS
SELECT p.City, SUM(b.Total_Amount) AS Total_Billing
FROM billing b
JOIN patients p ON b.Patient_ID = p.Patient_ID
GROUP BY p.City
ORDER BY Total_Billing DESC;

SELECT dept.Department_Name, ROUND(AVG(b.Total_Amount), 2) AS Avg_Bill
FROM billing b
JOIN admissions adm ON adm.Patient_ID = b.Patient_ID
JOIN departments dept ON dept.Department_ID = adm.Department_ID
GROUP BY dept.Department_Name
ORDER BY Avg_Bill DESC;

SELECT Patient_ID, MAX(Total_Amount) AS Highest_Bill
FROM billing
GROUP BY Patient_ID
ORDER BY Highest_Bill DESC
LIMIT 5;

-- 6. COMPLETE PATIENT VIEW USING LEFT JOIN
SELECT
  p.Patient_ID, p.Age, p.Gender, p.City,
  d.Doctor_Name, dept.Department_Name,
  a.Appointment_Date, adm.Admission_ID, b.Total_Amount
FROM patients p
LEFT JOIN appointments a ON a.Patient_ID = p.Patient_ID
LEFT JOIN doctors d ON d.Doctor_ID = a.Doctor_ID
LEFT JOIN departments dept ON dept.Department_ID = d.Department_ID
LEFT JOIN admissions adm ON adm.Patient_ID = p.Patient_ID
LEFT JOIN billing b ON b.Patient_ID = p.Patient_ID
LIMIT 20;