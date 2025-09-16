-- Q1. Create table EMP_TEST and insert values with spaces/special chars
CREATE TABLE EMP_TEST (
    NAME VARCHAR2(50)
);

-- Insert test data
INSERT INTO EMP_TEST (NAME) VALUES ('   jehan   ');
INSERT INTO EMP_TEST (NAME) VALUES ('   Mary');
INSERT INTO EMP_TEST (NAME) VALUES ('Mona   ');
INSERT INTO EMP_TEST (NAME) VALUES ('***Ali***');
INSERT INTO EMP_TEST (NAME) VALUES ('###Sara###');

COMMIT;


-- Q2. Display all names using TRIM (remove leading & trailing spaces)
SELECT NAME AS original_value,
       TRIM(NAME) AS trimmed_value
FROM EMP_TEST;

-- Q3. Use LTRIM to remove only leading spaces
SELECT NAME AS original_value,
       LTRIM(NAME) AS ltrimmed_value
FROM EMP_TEST;

-- Q4. Use RTRIM to remove only trailing spaces
SELECT NAME AS original_value,
       RTRIM(NAME) AS rtrimmed_value
FROM EMP_TEST;

-- Q5. Use TRIM to remove a specific character (* or #) from both sides
-- Remove *
SELECT NAME AS original_value,
       TRIM(BOTH '*' FROM NAME) AS trim_star
FROM EMP_TEST;

-- Remove #
SELECT NAME AS original_value,
       TRIM(BOTH '#' FROM NAME) AS trim_hash
FROM EMP_TEST;
