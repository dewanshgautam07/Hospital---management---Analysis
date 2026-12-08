# 🏥 Healthcare Hospital Patient & Revenue Analysis (Excel, SQL & Power BI)

## 📌 Project Overview
This end-to-end Data Analytics project analyzes hospital patient admissions, department revenues, doctor performance, and treatment costs (120 patient records). The workflow covers data structuring in **Excel**, database querying in **SQL**, and interactive executive reporting in **Power BI**.

---

## 🛠️ Tech Stack & Tools Used
* **Microsoft Excel:** Dataset organization and initial validation (`Healthcare_Hospital_Patient_Analysis.xlsx`).
* **SQL (MySQL):** Database schema creation, KPI extraction, and length-of-stay analysis (`SQL/Hospital_Queries.SQL`).
* **Power BI:** Interactive hospital operations and revenue dashboard (`Hospital_Management_Dashboard.pbix`).

---

## 📂 Repository Structure
```text
├── SQL/
│   └── Hospital_Queries.SQL                    # SQL queries for KPIs, doctor & department analysis
├── Healthcare_Hospital_Patient_Analysis.xlsx   # Hospital patient dataset (120 records)
├── Hospital_Management_Dashboard.pbix          # Interactive Power BI dashboard file
├── hospital_dashboard.png                      # Preview image of the Power BI dashboard
└── README.md                                   # Project documentation
```

---

## 🔍 Key Business Questions & SQL Analysis
1. **Overall Hospital KPIs:** Calculated **Total Patients (120)**, **Total Revenue**, **Average Treatment Cost**, and **Currently Admitted Patients**.
2. **Department Performance:** Evaluated patient volume and revenue contribution across *Cardiology, Neurology, Dermatology, Orthopedics, Pediatrics,* and *General Medicine*.
3. **Doctor Workload & Revenue:** Ranked doctors based on total patients treated and revenue generated.
4. **Diagnosis Trends:** Identified the top 5 most frequent medical diagnoses (*Fever, Eczema, Fracture, Diabetes, Asthma*).
5. **Payment Preferences & Length of Stay:** Analyzed payment modes (*Insurance, UPI, Card, Cash*) and computed average hospital stay duration (in days) per department.

---

## 📊 Dashboard Preview
![Hospital Management Dashboard](hospital_dashboard.png)

---

## 🚀 How to Use This Project
1. **Explore Dataset:** Open `Healthcare_Hospital_Patient_Analysis.xlsx` to review patient admission and billing records.
2. **Execute SQL:** Run `SQL/Hospital_Queries.SQL` in MySQL Workbench after importing the dataset to reproduce all KPIs.
3. **View Dashboard:** Open `Hospital_Management_Dashboard.pbix` in Power BI Desktop to filter insights by department, doctor, and patient status.
