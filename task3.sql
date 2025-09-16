
-- Q1. Display current date in the format 'DD-MON-YYYY'
SELECT TO_CHAR(SYSDATE, 'DD-MON-YYYY') AS formatted_date
FROM dual;

-- Q2. Display current date in the format 'Month YYYY'
SELECT TO_CHAR(SYSDATE, 'Month YYYY') AS formatted_date
FROM dual;

-- Q3. Convert a number to character using TO_CHAR with formatting
-- Example: 12345.67 -> '12,345.67'
SELECT TO_CHAR(12345.67, '99,999.99') AS formatted_number
FROM dual;


-- Q4. Show salary formatted with a currency symbol
-- (Assuming we have an EMP table with a SALARY column)
-- If no table exists, you can test directly with a number
SELECT TO_CHAR(5000, 'L9,999.00') AS salary_with_currency
FROM dual;
