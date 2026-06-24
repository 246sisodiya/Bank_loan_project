CREATE TABLE loan_data (
    id INT,
    address_state VARCHAR(10),
    application_type VARCHAR(50),
    emp_length VARCHAR(50),
    emp_title TEXT,
    grade VARCHAR(5),
    home_ownership VARCHAR(20),
    issue_date DATE,
    last_credit_pull_date DATE,
    last_payment_date DATE,
    loan_status VARCHAR(50),
    next_payment_date DATE,
    member_id BIGINT,
    purpose VARCHAR(100),
    sub_grade VARCHAR(10),
    term VARCHAR(20),
    verification_status VARCHAR(50),
    annual_income NUMERIC,
    dti NUMERIC,
    installment NUMERIC,
    int_rate NUMERIC,
    loan_amount NUMERIC,
    total_acc INT,
    total_payment NUMERIC
);



-- View Data
SELECT *
FROM loan_data
LIMIT 100;

-- Check Table Structure
SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_name = 'loan_data'
ORDER BY ordinal_position;

-- Verify Date Columns
SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_name = 'loan_data'
AND column_name IN (
    'issue_date',
    'last_credit_pull_date',
    'last_payment_date',
    'next_payment_date'
);

-- Total_Loan_Applications
select count(id) as Total_Loan_Applications from loan_data;


-- MTD (Month to Date) Loan Application
SELECT COUNT(id) AS MTD_Loan_Applications
FROM loan_data
WHERE EXTRACT(MONTH FROM issue_date) = 12
  AND EXTRACT(YEAR FROM issue_date) = 2021;

-- PMTD (Previous Month to Date) Loan Applications

SELECT COUNT(id) AS PMTD_Loan_Applications
FROM loan_data
WHERE EXTRACT(MONTH FROM issue_date) = 11
  AND EXTRACT(YEAR FROM issue_date) = 2021;

-- Total Funded Amount
SELECT SUM(loan_amount) AS Total_Funded_Amount
FROM loan_data;

-- MTD Funded Amount (December 2021)
SELECT SUM(loan_amount) AS MTD_Funded_Amount
FROM loan_data
WHERE EXTRACT(MONTH FROM issue_date) = 12
  AND EXTRACT(YEAR FROM issue_date) = 2021;

-- PMTD Funded Amount (November 2021)
SELECT SUM(loan_amount) AS PMTD_Funded_Amount
FROM loan_data
WHERE EXTRACT(MONTH FROM issue_date) = 11
  AND EXTRACT(YEAR FROM issue_date) = 2021;

-- Total Amount Received
SELECT SUM(total_payment) AS Total_Amount_Received
FROM loan_data;

-- MTD Amount Received (December 2021)
SELECT SUM(total_payment) AS MTD_Amount_Received
FROM loan_data
WHERE EXTRACT(MONTH FROM issue_date) = 12
  AND EXTRACT(YEAR FROM issue_date) = 2021;

-- PMTD Amount Received (November 2021)
SELECT SUM(total_payment) AS PMTD_Amount_Received
FROM loan_data
WHERE EXTRACT(MONTH FROM issue_date) = 11
  AND EXTRACT(YEAR FROM issue_date) = 2021;

-- Average Interest Rate
SELECT ROUND(AVG(int_rate) * 100, 2) AS Avg_Interest_Rate
FROM loan_data;

-- MTD Average Interest Rate (December 2021)
SELECT ROUND(AVG(int_rate) * 100, 2) AS MTD_Avg_Interest_Rate
FROM loan_data
WHERE EXTRACT(MONTH FROM issue_date) = 12
  AND EXTRACT(YEAR FROM issue_date) = 2021;

-- PMTD Average Interest Rate (November 2021)
SELECT ROUND(AVG(int_rate) * 100, 2) AS PMTD_Avg_Interest_Rate
FROM loan_data
WHERE EXTRACT(MONTH FROM issue_date) = 11
  AND EXTRACT(YEAR FROM issue_date) = 2021;

-- Average DTI
SELECT ROUND(AVG(dti) * 100, 2) AS Avg_DTI
FROM loan_data;

-- MTD Average DTI (December 2021)
SELECT ROUND(AVG(dti) * 100, 2) AS MTD_Avg_DTI
FROM loan_data
WHERE EXTRACT(MONTH FROM issue_date) = 12
  AND EXTRACT(YEAR FROM issue_date) = 2021;

-- PMTD Average DTI (November 2021)
SELECT ROUND(AVG(dti) * 100, 2) AS PMTD_Avg_DTI
FROM loan_data
WHERE EXTRACT(MONTH FROM issue_date) = 11
  AND EXTRACT(YEAR FROM issue_date) = 2021;

-- Performing Loan Received Amount
SELECT SUM(total_payment) AS Performing_Loan_Received_Amount
FROM loan_data
WHERE loan_status IN ('Fully Paid', 'Current');


-- Non-Performing Loan Percentage
SELECT ROUND(
    COUNT(CASE WHEN loan_status = 'Charged Off' THEN id END)
    * 100.0 / COUNT(id),
    2
) AS Non_Performing_Loan_Percentage
FROM loan_data;

-- Non-Performing Loan Applications
SELECT COUNT(id) AS Non_Performing_Loan_Applications
FROM loan_data
WHERE loan_status = 'Charged Off';

-- Non-Performing Loan Funded Amount
SELECT SUM(loan_amount) AS Non_Performing_Loan_Funded_Amount
FROM loan_data
WHERE loan_status = 'Charged Off';

-- Non-Performing Loan Received Amount
SELECT SUM(total_payment) AS Non_Performing_Loan_Received_Amount
FROM loan_data
WHERE loan_status = 'Charged Off';

-- Loan Portfolio Performance Summary
SELECT
    loan_status,
    COUNT(id) AS Loan_Count,
    SUM(total_payment) AS Total_Amount_Received,
    SUM(loan_amount) AS Total_Funded_Amount,
    ROUND(AVG(int_rate) * 100, 2) AS Interest_Rate,
    ROUND(AVG(dti) * 100, 2) AS DTI
FROM loan_data
GROUP BY loan_status
ORDER BY Loan_Count DESC;

-- MTD Loan Status Summary (December 2021)

SELECT
    loan_status,
    SUM(total_payment) AS MTD_Total_Amount_Received,
    SUM(loan_amount) AS MTD_Total_Funded_Amount
FROM loan_data
WHERE EXTRACT(MONTH FROM issue_date) = 12
GROUP BY loan_status
ORDER BY MTD_Total_Amount_Received DESC;


-- PMTD Loan Status Summary (November 2021)

SELECT
    loan_status,
    SUM(total_payment) AS PMTD_Total_Amount_Received,
    SUM(loan_amount) AS PMTD_Total_Funded_Amount
FROM loan_data
WHERE EXTRACT(MONTH FROM issue_date) = 11
GROUP BY loan_status
ORDER BY PMTD_Total_Amount_Received DESC;


-- View Data

SELECT *
FROM loan_data
LIMIT 100;


-- Monthly Trend Analysis

SELECT
    EXTRACT(MONTH FROM issue_date) AS Month_Number,
    TO_CHAR(issue_date, 'Month') AS Month_Name,
    COUNT(id) AS Total_Loan_Applicants,
    SUM(total_payment) AS Total_Received_Amount,
    SUM(loan_amount) AS Total_Funded_Amount
FROM loan_data
GROUP BY
    EXTRACT(MONTH FROM issue_date),
    TO_CHAR(issue_date, 'Month')
ORDER BY Month_Number;


-- State-wise Analysis

SELECT
    address_state,
    COUNT(id) AS Total_Loan_Applicants,
    SUM(total_payment) AS Total_Received_Amount,
    SUM(loan_amount) AS Total_Funded_Amount
FROM loan_data
GROUP BY address_state
ORDER BY Total_Loan_Applicants DESC;


-- Loan Term Analysis

SELECT
    term,
    COUNT(id) AS Total_Loan_Applicants,
    SUM(total_payment) AS Total_Received_Amount,
    SUM(loan_amount) AS Total_Funded_Amount
FROM loan_data
GROUP BY term
ORDER BY term;


-- Employment Length Analysis

SELECT
    emp_length,
    COUNT(id) AS Total_Loan_Applicants,
    SUM(total_payment) AS Total_Received_Amount,
    SUM(loan_amount) AS Total_Funded_Amount
FROM loan_data
GROUP BY emp_length
ORDER BY Total_Loan_Applicants DESC;

-- Purpose Analysis

SELECT
    purpose,
    COUNT(id) AS Total_Loan_Applicants,
    SUM(total_payment) AS Total_Received_Amount,
    SUM(loan_amount) AS Total_Funded_Amount
FROM loan_data
GROUP BY purpose
ORDER BY Total_Loan_Applicants DESC;


-- Home Ownership Analysis

SELECT
    home_ownership,
    COUNT(id) AS Total_Loan_Applicants,
    SUM(total_payment) AS Total_Received_Amount,
    SUM(loan_amount) AS Total_Funded_Amount
FROM loan_data
GROUP BY home_ownership
ORDER BY Total_Loan_Applicants DESC;


-- Default Rate by Grade 
SELECT
    grade,
    COUNT(*) AS Total_Loans,
    ROUND(
        SUM(CASE WHEN loan_status='Charged Off' THEN 1 ELSE 0 END)
        *100.0/COUNT(*),
        2
    ) AS Default_Rate_Percentage
FROM loan_data
GROUP BY grade
ORDER BY grade;


-- Top 10 Customer by Total Borrowing 
SELECT
    member_id,
    COUNT(*) AS Total_Loans,
    SUM(loan_amount) AS Total_Borrowed
FROM loan_data
GROUP BY member_id
ORDER BY Total_Borrowed DESC
LIMIT 10;

--Portfolio Concentration Risk 
SELECT
    grade,
    ROUND(
        SUM(loan_amount) * 100.0 /
        (SELECT SUM(loan_amount) FROM loan_data),
        2
    ) AS Portfolio_Percentage
FROM loan_data
GROUP BY grade
ORDER BY Portfolio_Percentage DESC;

--Average Repayment Efficiency
SELECT
    loan_status,
    ROUND(
        AVG(total_payment/loan_amount),
        2
    ) AS Repayment_Ratio
FROM loan_data
GROUP BY loan_status;

--Verification Status Impact 
SELECT
    verification_status,
    COUNT(*) AS Total_Loans,
    ROUND(
        SUM(CASE WHEN loan_status='Charged Off' THEN 1 ELSE 0 END)
        *100.0/COUNT(*),
        2
    ) AS Default_Rate
FROM loan_data
GROUP BY verification_status;

--. Interest Income Opportunity 
SELECT
    grade,
    ROUND(AVG(int_rate)*100,2) AS Avg_Interest_Rate,
    ROUND(SUM(loan_amount),2) AS Total_Funded
FROM loan_data
GROUP BY grade
ORDER BY Avg_Interest_Rate DESC;

