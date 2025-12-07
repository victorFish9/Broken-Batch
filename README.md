The Broken Batch Job: SQL & Python Analysis

Scenario: A simulated nightly ETL (Extract, Transform, Load) job has crashed at 3:00 AM. The logs are red, the data is missing, and the stakeholders are waiting. This repository contains the "crime scene" (bad data), the broken script, and the forensic analysis used to fix it.

📖 Project Overview

This project simulates a real-world data engineering incident. It moves beyond standard "CRUD" applications to demonstrate troubleshooting, log analysis, and data quality enforcement.

The Mission: 1. Set up a database with intentionally "dirty" data (duplicates, type mismatches, nulls).
2. Run a brittle Python ETL script that fails to process this data.
3. Use SQL diagnostics to identify the root causes.
4. Produce a professional Post-Mortem report.

🛠️ Tech Stack

Database: PostgreSQL

Language: Python 3.x

Driver: psycopg2

Skills: SQL Debugging, Log Analysis, Data Validation, Error Handling

📂 Repository Structure

01_setup_crime_scene.sql: Sets up the schema and seeds the database with corrupt data.

02_broken_etl_job.py: The Python script designed to simulate the crash.

03_forensic_analysis.sql: Diagnostic queries used to find the specific errors.


🚀 How to Run the Simulation

Prerequisites

Python 3. installed

PostgreSQL installed and running locally

psycopg2 library installed:

pip install psycopg2-binary


Step 1: Configure the Database

Open 02_broken_etl_job.py in your code editor.

Update the DB_CONFIG dictionary at the top of the file to match your local PostgreSQL credentials (username, password, host).

Step 2: Create the "Crime Scene"

Run the setup SQL file to create the tables (staging_sales_data and production_sales) and populate them with the bad data.
You can run this via pgAdmin, DBeaver, or the command line:

psql -U postgres -d postgres -f 01_setup_crime_scene.sql


Step 3: Trigger the Failure

Run the Python script. Expect it to fail. This is intentional; we are generating the error logs required for analysis.

python 02_broken_etl_job.py


Expected Output:

CRITICAL FAILURE processing Transaction...
duplicate key value violates unique constraint...

Step 4: The Investigation (SQL)

Open 03_forensic_analysis.sql. Run these queries against your database to identify the specific bad rows causing the script to crash. You will find:

Duplicate Primary Keys

"Free" text in numeric columns

Invalid dates (e.g., Month 13)

Step 5: The Resolution

Read POST_MORTEM.md to see the breakdown of the errors and the logic used to fix the pipeline.

🧠 What This Project Demonstrates

SQL Proficiency: Using GROUP BY, HAVING, and Regex pattern matching to find data anomalies.

Debugging: Ability to read Python tracebacks and correlate them with database constraints.

Data Integrity: Understanding the difference between loose staging schemas and strict production schemas (constraints, data types).

Communication: Writing a clear, actionable Post-Mortem report (POST_MORTEM.md) suitable for technical and non-technical stakeholders.

Author: Victor