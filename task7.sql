
-- 1. Character Functions – Part 3 (TRIM, LTRIM, RTRIM)

-- Create table
CREATE TABLE customers (
    full_name VARCHAR2(100)
);

-- Insert sample data with spaces
INSERT INTO customers VALUES ('   Menna   ');
INSERT INTO customers VALUES ('   Omar');
INSERT INTO customers VALUES ('Sara   ');
INSERT INTO customers VALUES ('   Ali   ');

COMMIT;

-- Remove both leading and trailing spaces
SELECT full_name AS original,
       TRIM(full_name) AS trimmed
FROM customers;

-- Remove only leading spaces
SELECT full_name AS original,
       LTRIM(full_name) AS ltrimmed
FROM customers;

-- Remove only trailing spaces
SELECT full_name AS original,
       RTRIM(full_name) AS rtrimmed
FROM customers;

-- Trim specific characters (example: * or $ or #)
SELECT TRIM(BOTH '*' FROM '***Hello***') AS trimmed_star,
       TRIM(BOTH '$' FROM '$$World$$') AS trimmed_dollar,
       TRIM(BOTH '#' FROM '###Oracle###') AS trimmed_hash
FROM dual;


-- 2. Character Functions – Part 4 (REPLACE, LPAD, RPAD)
-- Replace 'o' with '0'
SELECT REPLACE('promotion', 'o', '0') AS replaced_word
FROM dual;

-- Replace word in a string
SELECT REPLACE('This is a basic course', 'basic', 'advanced') AS replaced_sentence
FROM dual;

-- Create departments table
CREATE TABLE departments (
    dept_name VARCHAR2(50)
);

INSERT INTO departments VALUES ('HR');
INSERT INTO departments VALUES ('IT');
INSERT INTO departments VALUES ('Finance');

COMMIT;

-- LPAD to 15 chars with '*'
SELECT dept_name,
       LPAD(dept_name, 15, '*') AS padded_left
FROM departments;

-- RPAD to 15 chars with '-'
SELECT dept_name,
       RPAD(dept_name, 15, '-') AS padded_right
FROM departments;



-- 3. TO_CHAR Function
-- Current date in DD-MON-YYYY
SELECT TO_CHAR(SYSDATE, 'DD-MON-YYYY') AS today
FROM dual;

-- Current date in Day, Month YYYY
SELECT TO_CHAR(SYSDATE, 'Day, Month YYYY') AS today
FROM dual;

-- Number to formatted string
SELECT TO_CHAR(12345.67, '99,999.99') AS formatted_number
FROM dual;

-- Salary with currency
SELECT TO_CHAR(5000, 'L9,999.00') AS salary_with_currency
FROM dual;

-- Date + time
SELECT TO_CHAR(SYSDATE, 'YYYY/MM/DD HH24:MI:SS') AS full_date_time
FROM dual;



-- 4. CASE Expressions


-- Create table
CREATE TABLE students (
    name  VARCHAR2(50),
    score NUMBER(3)
);

-- Insert data
INSERT INTO students VALUES ('Menna', 95);
INSERT INTO students VALUES ('Omar', 82);
INSERT INTO students VALUES ('Sara', 76);
INSERT INTO students VALUES ('Ali', 60);
INSERT INTO students VALUES ('Nora', 45);

COMMIT;

-- Assign grades
SELECT name, score,
       CASE
         WHEN score >= 90 THEN 'A'
         WHEN score BETWEEN 80 AND 89 THEN 'B'
         WHEN score BETWEEN 70 AND 79 THEN 'C'
         ELSE 'F'
       END AS grade
FROM students;

-- Pass or Fail
SELECT name, score,
       CASE
         WHEN score >= 60 THEN 'Pass'
         ELSE 'Fail'
       END AS result
FROM students;

-- Message based on grade
SELECT name, score,
       CASE
         WHEN score >= 90 THEN 'Excellent'
         WHEN score BETWEEN 80 AND 89 THEN 'Good'
         WHEN score BETWEEN 70 AND 79 THEN 'Average'
         ELSE 'Needs Improvement'
       END AS message
FROM students;

-- Current day message
SELECT 'Today is ' || TO_CHAR(SYSDATE, 'Day') AS day_message
FROM dual;




-- 5. DECODE Function


-- Decode grade letters (example on scores)
SELECT name, score,
       DECODE(score,
              100, 'A',
              90, 'B',
              80, 'C',
              'F') AS grade
FROM students;

-- Create status_log table
CREATE TABLE status_log (
    status_code CHAR(1)
);

INSERT INTO status_log VALUES ('N');
INSERT INTO status_log VALUES ('I');
INSERT INTO status_log VALUES ('C');

COMMIT;

-- Decode status_code
SELECT status_code,
       DECODE(status_code,
              'N', 'New',
              'I', 'In Progress',
              'C', 'Completed',
              'Unknown') AS status_full
FROM status_log;

-- Decode product quantity
SELECT 0 AS quantity,
       DECODE(0, 0, 'Out of Stock', 'Available') AS availability
FROM dual
UNION
SELECT 10 AS quantity,
       DECODE(10, 0, 'Out of Stock', 'Available') AS availability
FROM dual;

-- Decode bonus by department
SELECT dept_name,
       DECODE(dept_name,
              'HR', 500,
              'IT', 1000,
              'Finance', 1500,
              300) AS bonus
FROM departments;
