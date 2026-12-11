SELECT *
FROM credit_risk_messy_cleaned;

UPDATE credit_risk_messy_cleaned
SET Person_age = NULL 
WHERE Person_age = '';

UPDATE credit_risk_messy_cleaned
SET Person_income = NULL 
WHERE Person_income = '';

UPDATE credit_risk_messy_cleaned
SET Person_emp_length = NULL 
WHERE Person_emp_length = '';

UPDATE credit_risk_messy_cleaned
SET Loan_amount = NULL 
WHERE Loan_amount = '';

UPDATE credit_risk_messy_cleaned
SET Loan_int_rate = NULL 
WHERE Loan_int_rate = '';



CREATE TABLE `credit_risk` (
  `Person_age` int,
  `Person_income` int,
  `Person_home_ownership` text,
  `Person_emp_length` int,
  `Loan_intent` text,
  `Loan_grade` text,
  `Loan_amount` int,
  `Loan_int_rate` int,
  `loan_status` int DEFAULT NULL,
  `loan_percent_income` double DEFAULT NULL,
  `cb_person_default_on_file` text,
  `cb_person_cred_hist_length` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO credit_risk
SELECT *
FROM credit_risk_messy_cleaned;

SELECT *
FROM credit_risk;

-- A default is  = 1 in the loan_status column
-- Finding the percentage of defaulters

SELECT 
	COUNT(*) Total_customers,
    COUNT(CASE WHEN loan_status = 1 THEN 1
    ELSE NULL
    END) Default_count,
    ROUND(COUNT(CASE WHEN loan_status = 1 THEN 1 ELSE NULL END)/COUNT(*) * 100.0,2) defaulters_percentage
FROM credit_risk;

-- Approxiamately 22% of all customers default in their loan payment
-- Drilling down to what category/ demographic of people to find who makes up this 22%


SELECT *
FROM credit_risk;

-- Drilling down by age

WITH Age AS( 
SELECT 
	CASE WHEN person_age BETWEEN 20 AND 40 THEN 'Young'
    WHEN person_age BETWEEN 41 AND 60 THEN 'Middle_aged'
	ELSE 'Senior_citizen'
	END Age_brackets,
    COUNT(CASE WHEN loan_status = 1 THEN 1
    ELSE NULL END) default_count,
    COUNT(*) total_customers
FROM credit_risk
GROUP BY CASE WHEN person_age BETWEEN 20 AND 40 THEN 'Young'
    WHEN person_age BETWEEN 41 AND 60 THEN 'Middle_aged'
	ELSE 'Senior_citizen'
	END 
)
SELECT *,
	ROUND(default_count/total_customers * 100.0,2) default_rate
FROM Age
ORDER BY default_rate DESC;

-- Senior_citizens slightly are above young and middle_aged, holding a 23.16% ahead of the 21.87% and 21.27% respectively


SELECT *
FROM credit_risk;

-- Drilling down by income
WITH income AS(
SELECT 
	CASE WHEN person_income BETWEEN 4000 AND 1000000 THEN 'Low_earner'
    WHEN person_income BETWEEN 1000001 AND 3500000 THEN 'Mid_earner'
    ELSE 'High_earner'
    END Earning_category,
    COUNT(CASE WHEN loan_status = 1 THEN 1
    ELSE NULL END) default_count,
    COUNT(*) total_customers
FROM credit_risk
GROUP BY CASE WHEN person_income BETWEEN 4000 AND 1000000 THEN 'Low_earner'
    WHEN person_income BETWEEN 1000001 AND 3500000 THEN 'Mid_earner'
    ELSE 'High_earner'
    END 
)
SELECT *,
	ROUND(default_count/total_customers * 100.0,2) default_rate
FROM income
ORDER BY default_rate DESC;

-- High_earners default more than low_earners. 22.37 and 21.83 respectively


SELECT *
FROM credit_risk;

-- Drilling by home_ownership
WITH home AS(
SELECT 
	person_home_ownership,
	COUNT(CASE WHEN loan_status = 1 THEN 1
    ELSE NULL END) default_count,
    COUNT(*) total_customers
FROM credit_risk
GROUP BY Person_home_ownership    
)
SELECT *,
	ROUND(default_count/total_customers * 100.0,2) default_rate
FROM home
ORDER BY default_rate DESC;

-- Rent takes this with 31.55, mortgage with 12.57 and Own with 7.32

SELECT *
FROM credit_risk;

-- Drilling down by employment length
WITH employment_status AS(
SELECT
	CASE WHEN Person_emp_length = 0 THEN 'Not_employed'
    WHEN Person_emp_length BETWEEN 1 AND 10 THEN 'Employed'
    ELSE 'Expert_in_field'
    END Employment_status,
  	COUNT(CASE WHEN loan_status = 1 THEN 1
    ELSE NULL END) default_count,
    COUNT(*) total_customers 
FROM credit_risk
WHERE person_emp_length < 45
GROUP BY CASE WHEN Person_emp_length = 0 THEN 'Not_employed'
    WHEN Person_emp_length BETWEEN 1 AND 10 THEN 'Employed'
    ELSE 'Expert_in_field'
    END
)
SELECT *,
	ROUND(default_count/total_customers * 100.0,2) default_rate
FROM employment_status
ORDER BY default_rate DESC;

-- Unemployed customers takes this 27.98, Employed 21.14 and Experts 16.20


SELECT *
FROM credit_risk;

-- Drilling by loan_intent
WITH intent AS(
SELECT 
	loan_intent,
	COUNT(CASE WHEN loan_status = 1 THEN 1
    ELSE NULL END) default_count,
    COUNT(*) total_customers 
FROM credit_risk
WHERE person_emp_length < 45
GROUP BY loan_intent
)
SELECT *,
	ROUND(default_count/total_customers * 100.0,2) default_rate
FROM intent
ORDER BY default_rate DESC;


SELECT *
FROM credit_risk;

-- Drilling by interest rate
WITH rate AS(
SELECT 
	CASE WHEN loan_int_rate BETWEEN 5 AND 11 THEN 'Low_rate'
    WHEN Loan_int_rate BETWEEN 12 AND 18 THEN 'Mid_rate'
    ELSE 'High_rate'
    END interest_rate,
	COUNT(CASE WHEN Loan_status = 1 THEN 1 ELSE NULL END) default_count,
    COUNT(*) total_customers
FROM credit_risk
GROUP BY CASE WHEN loan_int_rate BETWEEN 5 AND 11 THEN 'Low_rate'
    WHEN Loan_int_rate BETWEEN 12 AND 18 THEN 'Mid_rate'
    ELSE 'High_rate'
    END
)
SELECT *,
	ROUND(default_count/total_customers * 100.0,2) default_rate
FROM rate
ORDER BY default_rate DESC;



-- Drilling by loan/income
WITH LPI AS(
SELECT 
	CASE WHEN loan_percent_income BETWEEN 0 AND 0.27 THEN 'Comfortable'
    WHEN loan_percent_income BETWEEN 0.28 AND 0.60 THEN 'Stressed'
    ELSE 'Danger' 
    END LPI_status,
    COUNT(CASE WHEN Loan_status = 1 THEN 1 ELSE NULL END) default_count,
    COUNT(*) total_customers
FROM credit_risk
GROUP BY CASE WHEN loan_percent_income BETWEEN 0 AND 0.27 THEN 'Comfortable'
    WHEN loan_percent_income BETWEEN 0.28 AND 0.60 THEN 'Stressed'
    ELSE 'Danger' 
    END
)
SELECT *,
	ROUND(default_count/total_customers * 100.0,2) default_rate
FROM LPI
ORDER BY default_rate DESC;


SELECT *
FROM credit_risk;


-- Drilling down by default status
WITH defaulters AS(
SELECT 
	CASE WHEN cb_person_default_on_file = 'Yes' THEN 'Yes'
    ELSE 'No'
	END previous_defaulters,
	COUNT(CASE WHEN Loan_status = 1 THEN 1 ELSE NULL END) default_count,
    COUNT(*) total_customers
FROM credit_risk
GROUP BY CASE WHEN cb_person_default_on_file = 'Yes' THEN 'Yes'
    ELSE 'No'
	END
)
SELECT *,
	ROUND(default_count/total_customers * 100.0,2) default_rate
FROM defaulters
ORDER BY default_rate DESC;
