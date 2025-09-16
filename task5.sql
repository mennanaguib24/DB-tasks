------------------------------------------------------
-- Q1. Use DECODE to achieve the same result as the CASE example above.

SELECT name,
       marks,
       DECODE(
         SIGN(marks - 90), 1, 'A', 0, 'A',   -- marks >= 90
         SIGN(marks - 80), 1, 'B', 0, 'B',   -- 80–89
         SIGN(marks - 70), 1, 'C', 0, 'C',   -- 70–79
         'F'                                -- else
       ) AS grade
FROM STUDENTS;

-- Q2. Create a table ORDERS with a column status ('P', 'S', 'D')
CREATE TABLE ORDERS (
    order_id NUMBER PRIMARY KEY,
    status   CHAR(1)
);

-- Insert sample data
INSERT INTO ORDERS (order_id, status) VALUES (1, 'P');
INSERT INTO ORDERS (order_id, status) VALUES (2, 'S');
INSERT INTO ORDERS (order_id, status) VALUES (3, 'D');
INSERT INTO ORDERS (order_id, status) VALUES (4, 'P');

COMMIT;

-- Q3. Use DECODE to display full form of status
SELECT order_id,
       status,
       DECODE(status,
              'P', 'Pending',
              'S', 'Shipped',
              'D', 'Delivered',
              'Unknown') AS status_full
FROM ORDERS;
