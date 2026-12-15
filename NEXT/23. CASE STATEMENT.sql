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
				  
