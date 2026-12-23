SHOW DATABASES;
USE banking_loan_analysis;

CREATE TABLE IF NOT EXISTS loan_data (
    Loan_ID VARCHAR(20),
    Gender VARCHAR(10),
    Married VARCHAR(10),
    Dependents VARCHAR(10),
    Education VARCHAR(20),
    Self_Employed VARCHAR(10),
    ApplicantIncome DECIMAL(12,2),
    CoapplicantIncome DECIMAL(12,2),
    LoanAmount DECIMAL(10,2),
    Loan_Amount_Term INT,
    Credit_History DECIMAL(3,1),
    Property_Area VARCHAR(20),
    Loan_Status CHAR(1)
);
show tables;
describe loan_data;
SELECT COUNT(*) FROM loan_data;
USE banking_loan_analysis;

SELECT * FROM loan_data;
SELECT COUNT(*) AS Total_Applications
FROM loan_data;
SELECT Loan_Status, COUNT(*) AS Total_Applications
FROM loan_data
GROUP BY Loan_Status;
SELECT 
    Loan_Status,
    COUNT(*) AS Total_Applications,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM loan_data), 2) AS Percentage
FROM loan_data
GROUP BY Loan_Status;
SELECT 
    ROUND(AVG(ApplicantIncome), 2) AS Average_Applicant_Income
FROM loan_data;
SELECT 
    ROUND(AVG(LoanAmount), 2) AS Average_Loan_Amount
FROM loan_data;
SELECT 
    Loan_Status,
    ROUND(AVG(LoanAmount), 2) AS Average_Loan_Amount
FROM loan_data
GROUP BY Loan_Status;
SELECT 
    Credit_History,
    Loan_Status,
    COUNT(*) AS Total_Applications
FROM loan_data
GROUP BY Credit_History, Loan_Status
ORDER BY Credit_History;
SELECT 
    Credit_History,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS Rejected,
    ROUND(
        SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Approval_Percentage
FROM loan_data
GROUP BY Credit_History
ORDER BY Credit_History;
SELECT 
    Education,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS Rejected,
    ROUND(
        SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Approval_Percentage
FROM loan_data
GROUP BY Education;
SELECT 
    Property_Area,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS Rejected,
    ROUND(
        SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Approval_Percentage
FROM loan_data
GROUP BY Property_Area;
SELECT
    Gender,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS Rejected,
    ROUND(
        SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Approval_Percentage
FROM loan_data
GROUP BY Gender;
SELECT
    CASE
        WHEN ApplicantIncome < 3000 THEN 'Low Income'
        WHEN ApplicantIncome < 6000 THEN 'Medium Income'
        ELSE 'High Income'
    END AS Income_Category,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS Rejected,
    ROUND(
        SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Approval_Percentage
FROM loan_data
GROUP BY Income_Category;
SELECT
    Loan_Amount_Term,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS Rejected,
    ROUND(
        SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Approval_Percentage
FROM loan_data
GROUP BY Loan_Amount_Term
ORDER BY Loan_Amount_Term;
SELECT
    CASE
        WHEN LoanAmount < 100 THEN 'Small Loan'
        WHEN LoanAmount < 200 THEN 'Medium Loan'
        ELSE 'Large Loan'
    END AS Loan_Category,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS Rejected,
    ROUND(
        SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Approval_Percentage
FROM loan_data
GROUP BY Loan_Category;
SELECT
    Credit_History,
    COUNT(*) AS Total_Applications,
    ROUND(AVG(LoanAmount), 2) AS Average_Loan_Amount,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS Rejected,
    ROUND(
        SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Rejection_Percentage
FROM loan_data
GROUP BY Credit_History
ORDER BY Rejection_Percentage DESC;
SELECT
    Loan_Status,
    ROUND(AVG(ApplicantIncome), 2) AS Average_Income,
    ROUND(AVG(LoanAmount), 2) AS Average_Loan_Amount,
    MAX(LoanAmount) AS Maximum_Loan_Amount,
    MIN(LoanAmount) AS Minimum_Loan_Amount
FROM loan_data
GROUP BY Loan_Status;
SELECT
    Loan_Status,
    ROUND(AVG(ApplicantIncome), 2) AS Average_Applicant_Income,
    ROUND(AVG(CoapplicantIncome), 2) AS Average_Coapplicant_Income,
    ROUND(AVG(ApplicantIncome + CoapplicantIncome), 2)
        AS Average_Combined_Income
FROM loan_data
GROUP BY Loan_Status;
SELECT
    Married,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS Rejected,
    ROUND(
        SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Approval_Percentage
FROM loan_data
GROUP BY Married;
SELECT
    Dependents,
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS Rejected,
    ROUND(
        SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Approval_Percentage
FROM loan_data
GROUP BY Dependents
ORDER BY Dependents;
SELECT
    COUNT(*) AS Total_Applications,
    SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END) AS Approved,
    SUM(CASE WHEN Loan_Status = 'N' THEN 1 ELSE 0 END) AS Rejected,
    ROUND(
        SUM(CASE WHEN Loan_Status = 'Y' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Approval_Percentage,
    ROUND(AVG(ApplicantIncome), 2) AS Average_Income,
    ROUND(AVG(LoanAmount), 2) AS Average_Loan_Amount,
    MAX(LoanAmount) AS Maximum_Loan_Amount,
    MIN(LoanAmount) AS Minimum_Loan_Amount
FROM loan_data;