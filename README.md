# AI Job Market & Salary Intelligence Dashboard

## 📌 Project Overview

This project analyzes the global AI/ML job market using real-world
dataset insights. It focuses on salary trends, skill demand, and
experience-level analysis to help job seekers and analysts understand
industry patterns.

------------------------------------------------------------------------

## 🎯 Problem Statement

Understanding which AI skills drive salary growth and job demand is
critical for career planning. This project solves: - Which skills pay
the highest salaries? - Which skills are most in-demand? - How
experience impacts salary? - Salary distribution across countries

------------------------------------------------------------------------

## 📊 Dataset Information

-   Source: OpenDataBay (AI Career Navigator Dataset)
-   Records: \~15,000 rows
-   Fields include:
    -   Job Title
    -   Salary (USD)
    -   Experience Level
    -   Company Location
    -   Skills
    -   Industry
    -   Employment Type

------------------------------------------------------------------------

## 🛠️ Tools & Technologies Used

-   MySQL (Database & Data Modeling)
-   Power BI (Dashboard & Visualization)
-   Excel (Initial preprocessing)
-   SQL (Data cleaning & transformation)
-   DAX (Measures & KPIs)

------------------------------------------------------------------------

## ⚙️ Key Steps in Project

### 1. Data Storage (MySQL)

-   Created database: `ai_job_market_2026`
-   Imported CSV dataset into `jobs_raw`
-   Performed data validation and cleaning

### 2. Data Normalization

-   Created `job_skills` table
-   Split comma-separated skills into structured format
-   Achieved \~60K+ skill records

### 3. Data Analysis

-   Created SQL View: `skill_salary_analysis`
-   Calculated:
    -   Average salary per skill
    -   Job demand per skill
    -   Experience trends

### 4. Power BI Dashboard

Built interactive dashboard with: - KPI Cards (Total Jobs, Avg Salary,
etc.) - Top Paying Skills - Most In-Demand Skills - Experience vs Salary
Scatter Plot - Country Salary Map

------------------------------------------------------------------------

## 📈 Key Insights

-   💰 Highest Paying Skill: Deep Learning
-   🔥 Most In-Demand Skill: Python
-   📊 Strong correlation between experience and salary
-   🌍 Salary varies significantly across countries

------------------------------------------------------------------------

## Dashbaord
<img width="1194" height="684" alt="Dashboard" src="https://github.com/user-attachments/assets/67bb76a9-4e23-4e45-86bf-458293c6183f" />


------------------------------------------------------------------------

## 📁 Repository Structure

    AI-Job-Market-Dashboard/
    │
    ├── data/
    │   ├── ai_jobs_raw.csv
    │
    ├── sql/
    │   ├── schema.sql
    │   ├── queries.sql
    │
    ├── powerbi/
    │   ├── dashboard.pbix
    │
    ├── images/
    │   ├── dashboard_preview.png
    │
    └── README.md

------------------------------------------------------------------------

## 🚀 How to Run

1.  Import dataset into MySQL
2.  Run SQL scripts to create tables and views
3.  Connect MySQL to Power BI
4.  Load dataset and build visuals

------------------------------------------------------------------------

## 🎯 Project Value

This project demonstrates: - Real-world data engineering workflow - SQL
normalization techniques - Business intelligence dashboarding -
Data-driven decision making

------------------------------------------------------------------------

## 👨‍💻 Author

Divya Murugan
