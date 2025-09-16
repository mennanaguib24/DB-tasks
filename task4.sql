
-- Q1. Create a table STUDENTS with columns: name, marks
CREATE TABLE STUDENTS (
    name  VARCHAR2(50),
    marks NUMBER(3)
);

-
-- Q2. Insert 5 sample students with marks
INSERT INTO STUDENTS (name, marks) VALUES ('Menna', 95);
INSERT INTO STUDENTS (name, marks) VALUES ('Omar', 88);
INSERT INTO STUDENTS (name, marks) VALUES ('Sara', 76);
INSERT INTO STUDENTS (name, marks) VALUES ('Ali', 65);
INSERT INTO STUDENTS (name, marks) VALUES ('Nora', 82);

COMMIT;

-- Q3. Use CASE to assign grades
SELECT name,
       marks,
       CASE
         WHEN marks >= 90 THEN 'A'
         WHEN marks BETWEEN 80 AND 89 THEN 'B'
         WHEN marks BETWEEN 70 AND 79 THEN 'C'
         ELSE 'F'
       END AS grade
FROM STUDENTS;
