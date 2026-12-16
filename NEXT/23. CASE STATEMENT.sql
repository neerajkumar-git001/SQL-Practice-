-- CREATING A TABLE 
DROP TABLE IF EXISTS EMPLOYEES ;

CREATE TABLE IF NOT EXISTS EMPLOYEES (
 	EMP_ID SERIAL PRIMARY KEY ,
	NAME VARCHAR(50),
	SALARY NUMERIC(10,2),
	DEPARTMENT VARCHAR(50),
	GENDER VARCHAR(15)
);

SELECT * FROM EMPLOYEES;

INSERT INTO EMPLOYEES (NAME, SALARY, DEPARTMENT , GENDER)
            VALUES('Aditi',90000, 'Sales', 'Female'),
				   ('Vikash', 70000, 'Finance', 'Male'),
				   ('Isha', 100000, 'Finance', 'Female'),
				   ('Anshul', 50000, 'Sales', 'Male'),
				   ('Pranjal', 60000, 'Finance ', 'Male')


    -- CATEGORISE EMP SALARY('MAX','MIN','MID')
SELECT * , CASE WHEN  SALARY >=80000 THEN 'MAX'
			WHEN  SALARY >=60000 THEN 'MID'
			ELSE 'MIN' END AS SALARY_CATEGORY
FROM EMPLOYEES ;




                 -- CASE WITH WHERE CLAUSE 

DROP TABLE IF EXISTS EMPLOYEE ;

CREATE TABLE IF NOT EXISTS EMPLOYEE 
(
   EMP_ID  SERIAL PRIMARY KEY ,
   NAME VARCHAR(50),
   SALARY NUMERIC(10,2 ),
   DEPARTMENT VARCHAR(30),
   GENDER VARCHAR(20)  
);

SELECT * FROM EMPLOYEE ;

INSERT INTO EMPLOYEE (NAME, SALARY, DEPARTMENT, GENDER)
			VALUES('Pranjal', 64000 , 'IT', 'Male'),
			 	  ('Anshul', 65000, 'Finance' , 'Male'),
				  ('Isha', 90000, 'Finance', 'Female'),
				  ('Lalita', 50000, 'IT' , 'Female'),
				  ('Akash', 70000 , 'IT', 'Male')
				  
-- Q.1  DEPARTMENT WISE GENDER COUNT ( CASE WITH AGGREGATION )
SELECT DEPARTMENT ,
       COUNT (CASE WHEN GENDER ='Male' THEN 1 END) AS MALE_COUNT ,
	   COUNT (CASE WHEN GENDER = 'Female' THEN 1 END ) AS FEMALE_COUNT 
FROM EMPLOYEE 
GROUP BY DEPARTMENT 






	

-- -=--  USE CASE IN A WHERE CLOUSE 
DROP TABLE IF EXISTS ORDERS ;
CREATE TABLE IF NOT EXISTS ORDERS 
(
  EMP_ID SERIAL PRIMARY KEY ,
  CUSTOMER_ID INTEGER ,
  ORDER_DATE DATE ,
  PRIZE NUMERIC(10,2)
) ;

SELECT * FROM ORDERS ;

INSERT INTO ORDERS (CUSTOMER_ID, ORDER_DATE , PRIZE )
			VALUES (101 , '15-11-2026' , 1400) ,
					(102, '17-11-2026' , 800),
					(103, '10-12-2026', 1000),
					(104, '14-12-2026', 500),
					(105, '15-12-2026', 400)
						
	SELECT * 
	 FROM ORDERS 
	 WHERE 
	 CASE WHEN PRIZE > 700 THEN TRUE 
	 ELSE FALSE END 

		 -- OR 
	
	 SELECT * FROM ORDERS
	 WHERE PRIZE >700




-- = CASE WITH VALUE ONLY // USE VALUE INSTEAD OF CONDITION 

SELECT * FROM ORDERS ;

ALTER TABLE ORDERS 
ADD COLUMN region VARCHAR(10);

UPDATE orders 
SET region = CASE 
			WHEN customer_id = 101 THEN 'North'
			WHEN customer_id = 102 THEN 'South'
			WHEN customer_id = 103 THEN 'East'
			WHEN customer_id = 104 THEN 'North'
			ELSE 'West '
			END ;



-- TOTAL AMMOUNT WITH TAX NORTH = 0.18 , SOUTH = 0.12 , EAST = 0.05 AND WEST = 0

SELECT emp_id, customer_id, order_date, prize, region,  
	CASE WHEN region = 'North' THEN SUM(prize + (prize * 0.18 ))::NUMERIC(10,2)
	      WHEN region = 'South' THEN SUM(prize + (prize * 0.12))::NUMERIC(10,2)
		  WHEN region = 'East' THEN SUM(prize + (prize * 0.05))::NUMERIC(10,2)
		  ELSE PRIZE END 
FROM orders 
GROUP BY emp_id, customer_id, order_date, prize, region 
ORDER BY emp_id ASC ;
