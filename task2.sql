------------------------------------------------------
-- Q1. Use REPLACE to replace the letter 'a' with '@' in the word 'database'
SELECT 'database' AS original_word,
       REPLACE('database', 'a', '@') AS replaced_word
FROM dual;

------------------------------------------------------
-- Q2. Use REPLACE to replace a full word in a string ("old" with "new")
SELECT 'This is an old laptop' AS original_text,
       REPLACE('This is an old laptop', 'old', 'new') AS replaced_text
FROM dual;


-- Q3. Create a table PRODUCT with product_name column, insert sample products
CREATE TABLE PRODUCT (
    product_name VARCHAR2(50)
);

-- Insert sample data
INSERT INTO PRODUCT (product_name) VALUES ('Laptop');
INSERT INTO PRODUCT (product_name) VALUES ('Phone');
INSERT INTO PRODUCT (product_name) VALUES ('Tablet');

COMMIT;

-- Q4. Use LPAD to format product names to 15 characters with '*' on the left
SELECT product_name AS original_name,
       LPAD(product_name, 15, '*') AS lpad_name
FROM PRODUCT;


-- Q5. Use RPAD to format product names to 15 characters with '#' on the right
SELECT product_name AS original_name,
       RPAD(product_name, 15, '#') AS rpad_name
FROM PRODUCT;