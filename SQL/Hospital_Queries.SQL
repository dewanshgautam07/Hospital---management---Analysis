-- ==========================================================
-- HEALTHCARE HOSPITAL PATIENT ANALYSIS PROJECT (SQL)
-- ==========================================================

CREATE DATABASE IF NOT EXISTS hospital_db;
USE hospital_db;

CREATE TABLE hospital_patients (
    Patient_ID VARCHAR(20),
    Patient_Name VARCHAR(50),
    Age INT,
    Gender VARCHAR(20),
    Department VARCHAR(50),
    Doctor VARCHAR(50),
    Admission_Date DATETIME,
    Discharge_Date DATETIME NULL,
    Diagnosis VARCHAR(100),
    Treatment_Cost INT,
    Payment_Mode VARCHAR(50),
    Patient_Status VARCHAR(30)
);

-- 1. Overall Hospital KPIs
SELECT 
    COUNT(Patient_ID) AS Total_Patients,
    SUM(Treatment_Cost) AS Total_Revenue,
    ROUND(AVG(Treatment_Cost), 2) AS Avg_Treatment_Cost,
    SUM(CASE WHEN Patient_Status = 'Admitted' THEN 1 ELSE 0 END) AS Currently_Admitted
FROM hospital_patients;

-- 2. Department-wise Revenue and Patient Count
SELECT 
    Department,
    COUNT(Patient_ID) AS Total_Patients,
    SUM(Treatment_Cost) AS Total_Revenue,
    ROUND(AVG(Treatment_Cost), 2) AS Avg_Cost
FROM hospital_patients
GROUP BY Department
ORDER BY Total_Revenue DESC;

-- 3. Doctor Performance (Patients Treated & Revenue Generated)
SELECT 
    Doctor,
    Department,
    COUNT(Patient_ID) AS Patients_Treated,
    SUM(Treatment_Cost) AS Revenue_Generated
FROM hospital_patients
GROUP BY Doctor, Department
ORDER BY Patients_Treated DESC;

-- 4. Top 5 Most Common Diagnoses
SELECT 
    Diagnosis,
    COUNT(Patient_ID) AS Case_Count,
    SUM(Treatment_Cost) AS Total_Cost
FROM hospital_patients
GROUP BY Diagnosis
ORDER BY Case_Count DESC
LIMIT 5;

-- 5. Payment Mode Distribution & Average Length of Stay (Days)
SELECT 
    Payment_Mode,
    COUNT(Patient_ID) AS Total_Transactions,
    SUM(Treatment_Cost) AS Total_Amount
FROM hospital_patients
GROUP BY Payment_Mode
ORDER BY Total_Transactions DESC;

SELECT 
    Department,
    ROUND(AVG(DATEDIFF(Discharge_Date, Admission_Date)), 1) AS Avg_Stay_Days
FROM hospital_patients
WHERE Discharge_Date IS NOT NULL
GROUP BY Department
ORDER BY Avg_Stay_Days DESC;
