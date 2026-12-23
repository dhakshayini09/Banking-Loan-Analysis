## \# **Banking Loan Analysis Using Python, SQL and Power BI**



**## Project Overview**

This project focuses on analysing banking loan application data to identify loan approval patterns and understand how applicant characteristics influence loan outcomes.



The project uses Python for data cleaning and exploratory data analysis, MySQL for database management and SQL analysis, and Power BI for interactive dashboard development.



**## Objectives**

\- Clean and preprocess raw loan application data.

\- Store and analyse data using MySQL.

\- Examine approved and rejected loan applications.

\- Analyse credit history, education, property area, applicant income and loan terms.

\- Build interactive dashboards to communicate findings.



**## Technologies Used**

\- \*\*Python:\*\* Pandas, NumPy, Matplotlib, Seaborn

\- \*\*Database:\*\* MySQL

\- \*\*Visualization:\*\* Microsoft Power BI

\- \*\*Libraries:\*\* CSV, Pathlib



**## Project Structure**

```text

Banking\_loan\_analysis/

│

├── Dataset/

│   ├── Cleaned\_Loan\_Data.csv

│   ├── Train.csv

│   └── Test.csv

│

├── Python/

│   ├── csv\_to\_sql.py

│   ├── data\_cleaning.py

│   ├── eda.py

│   └── visualization.py

│

├── SQL/

│   ├── banking.sql

│   └── import\_data.sql

│

├── PowerBI/

│   └── banking.pbix

│

├── Insight/

│   ├── 01\_Overall\_Summary.txt

│   ├── 02\_Credit\_History\_Analysis.txt

│   ├── 03\_Education\_Analysis.txt

│   ├── 04\_Property\_Area\_Analysis.txt

│   ├── 05\_Income\_Analysis.txt

│   ├── 06\_Loan\_Term\_Analysis.txt

│   ├── 07\_Income\_Group\_Analysis.txt

│   └── 08\_Key\_Insights.txt

│

└── README.md

```



**## Dataset Description**

\- Total records: 614

\- Total columns: 13

\- Target variable: Loan\_Status

\- Loan outcomes: Approved (Y) and Rejected (N)



**## Tools and Methodology**



**### 1. Python – Data Preprocessing**

\- Loaded and inspected the dataset.

\- Performed data cleaning and preprocessing.

\- Conducted exploratory data analysis.

\- Generated visualizations to understand data patterns.



**### 2. MySQL – Database and SQL Analysis**

\- Created the banking\_loan\_analysis database.

\- Imported the cleaned dataset into the loan\_data table.

\- Performed aggregation and grouping queries.

\- Analysed loan approvals across different applicant attributes.



**### 3. Power BI – Dashboard Development**

Developed a seven-page interactive dashboard:

1\. Loan Overview

2\. Credit History Analysis

3\. Education Analysis

4\. Property Area Analysis

5\. Income Analysis

6\. Loan Term Analysis

7\. Income Group Analysis



Interactive slicers were added and synchronized to support filtering across dashboard pages.



**## Key Findings**

\- Total loan applications: 614.

\- Approved applications: 422.

\- Rejected applications: 192.

\- Overall approval rate: 68.73%.

\- Applicants with credit history 1 recorded an approval rate of 79.58%.

\- Semiurban applicants recorded the highest property-area approval rate of 76.82%.

\- The 360-month loan term was the most common, with 526 applications.



**## Conclusion**

This project demonstrates how Python, SQL and Power BI can be combined to transform raw banking data into meaningful analytical insights. The interactive dashboard helps explore loan approval patterns and supports data-driven understanding of banking loan applications.



**## Future Scope**

\- Develop machine learning models for loan approval prediction.

\- Integrate larger and more recent datasets.

\- Introduce automated data pipelines.

\- Enhance dashboard analytics and reporting.

