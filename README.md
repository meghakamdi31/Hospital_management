# Dataset Documentation

## Overview

This directory contains the dataset used for the **Hospital Management SQL Analytics** project.

The dataset represents a synthetic hospital management system and consists of five related datasets covering patient information, doctor information, appointments, admissions, and billing.

The data is used to demonstrate a complete SQL analytics workflow, including data validation, data cleaning, exploratory analysis, aggregation, joins, advanced SQL techniques, views, and stored procedures.

---

## Dataset Structure

The dataset contains the following CSV files:

### `patients.csv`

Contains patient demographic, registration, age, gender, and city information.

### `doctors.csv`

Contains doctor information, including doctor names, department details, and identification records.

### `appointments.csv`

Contains appointment records linking patients with doctors, along with appointment dates and appointment statuses.

### `admissions.csv`

Contains admission records associated with patients, including admission dates and discharge dates.

### `billing.csv`

Contains billing and payment information associated with patients, including billing amounts and payment statuses.

---

## Data Relationships

The datasets are connected through key identifiers:

- `patient_id` — links patients with appointments, admissions, and billing records.
- `doctor_id` — links doctors with appointment records.
- `appointment_id` — uniquely identifies appointment records.
- `admission_id` — uniquely identifies admission records.
- `bill_id` — uniquely identifies billing records.

These relationships enable relational analysis across multiple tables using SQL joins.

---

## Data Preparation

Before analysis, the datasets were imported into MySQL and subjected to validation and cleaning.

The preparation process included:

- Identifying missing values
- Checking duplicate records and IDs
- Validating primary and foreign key relationships
- Identifying invalid patient and doctor references
- Standardizing categorical values
- Removing unnecessary whitespace
- Converting date fields to appropriate data types
- Validating numeric fields
- Handling inconsistent or invalid values

The cleaned data was then used for the subsequent SQL analysis stages.

---

## Analytical Use

The dataset supports analysis across the following areas:

- Patient demographics and registration
- Doctor information and department analysis
- Appointment activity and status
- Patient admission and discharge analysis
- Billing amounts and payment status
- Patient, doctor, admission, and billing relationships

---

## Dataset Source
The dataset was obtained from Kaggle.

Source: [Kaggle Hospital Management Dataset — (https://www.kaggle.com/datasets/kanakbaghel/hospital-management-dataset)]

---

## Dataset Disclaimer

This dataset is **synthetic** and is intended for educational, practice, and portfolio development purposes.

It does not contain real patient information and should not be used for medical, clinical, or healthcare decision-making.

---

## Related Project Files

The dataset is used by the SQL scripts located in the [`sql`](https://github.com/anija-babu/Hospital_Management/blob/main/sql) directory.

The SQL workflow progresses through:

```text
Database Setup
      ↓
Data Validation
      ↓
Data Cleaning
      ↓
Basic Analysis
      ↓
Aggregate Analysis
      ↓
Join Analysis
      ↓
Advanced Analysis
      ↓
Views
      ↓
Stored Procedures
```
