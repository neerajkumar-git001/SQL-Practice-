DROP TABLE IF EXISTS emp ;
CREATE TABLE emp (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    salary DECIMAL(10,2),
    manager_id INT,
    joining_date DATE,
    FOREIGN KEY (manager_id) REFERENCES emp(emp_id)
);

SELECT * FROM emp ;

INSERT INTO emp 
(emp_id, emp_name, department, salary, manager_id, joining_date)
VALUES
(101, 'Rajesh Sharma', 'Management', 150000, NULL, '2015-01-10'),
(102, 'Amit Verma', 'IT', 110000, 101, '2016-03-15'),
(103, 'Priya Singh', 'HR', 95000, 101, '2017-06-20'),
(104, 'Rahul Gupta', 'Finance', 105000, 101, '2016-08-12'),
(105, 'Sneha Patel', 'Sales', 100000, 101, '2017-02-18'),
(106, 'Vikram Joshi', 'Marketing', 98000, 101, '2018-04-25'),
(107, 'Anjali Mehta', 'Operations', 97000, 101, '2018-07-10'),
(108, 'Rohit Kumar', 'IT', 75000, 102, '2019-01-15'),
(109, 'Neha Sharma', 'IT', 72000, 102, '2020-03-22'),
(110, 'Arjun Singh', 'IT', 68000, 102, '2021-05-10'),
(111, 'Pooja Verma', 'IT', 65000, 102, '2022-06-18'),
(112, 'Karan Patel', 'IT', 60000, 108, '2023-01-12'),
(113, 'Simran Kaur', 'IT', 55000, 108, '2024-02-20'),
(114, 'Deepak Yadav', 'IT', 50000, 109, '2024-05-15'),
(115, 'Riya Jain', 'IT', 55000, 109, '2025-01-10'),
(116, 'Manish Gupta', 'HR', 65000, 103, '2019-07-22'),
(117, 'Kavita Sharma', 'HR', 60000, 103, '2020-09-18'),
(118, 'Ankit Mishra', 'HR', 45000, 116, '2022-04-12'),
(119, 'Divya Singh', 'HR', 42000, 116, '2023-06-25'),
(120, 'Nisha Patel', 'HR', 40000, 117, '2025-02-15'),
(121, 'Suresh Kumar', 'Finance', 80000, 104, '2018-05-10'),
(122, 'Meena Joshi', 'Finance', 75000, 104, '2019-08-20'),
(123, 'Akash Verma', 'Finance', 65000, 121, '2021-03-18'),
(124, 'Shreya Gupta', 'Finance', 60000, 121, '2022-07-25'),
(125, 'Mohit Jain', 'Finance', 55000, 122, '2023-09-12'),
(126, 'Tanvi Sharma', 'Finance', 50000, 122, '2024-11-10'),
(127, 'Abhishek Singh', 'Sales', 78000, 105, '2019-02-14'),
(128, 'Ritu Mehta', 'Sales', 70000, 105, '2020-06-18'),
(129, 'Sanjay Patel', 'Sales', 60000, 127, '2021-08-22'),
(130, 'Aditi Verma', 'Sales', 55000, 127, '2022-10-15'),
(131, 'Nitin Sharma', 'Sales', 50000, 128, '2023-04-20'),
(132, 'Ishita Gupta', 'Sales', 45000, 128, '2024-06-12'),
(133, 'Varun Yadav', 'Sales', 45000, 128, '2025-03-10'),
(134, 'Harsh Jain', 'Marketing', 72000, 106, '2019-09-15'),
(135, 'Sakshi Singh', 'Marketing', 68000, 106, '2020-11-22'),
(136, 'Gaurav Kumar', 'Marketing', 58000, 134, '2021-12-10'),
(137, 'Muskan Patel', 'Marketing', 52000, 134, '2023-02-18'),
(138, 'Aditya Sharma', 'Marketing', 48000, 135, '2024-04-25'),
(139, 'Palak Verma', 'Marketing', 42000, 135, '2025-06-15'),
(140, 'Ajay Gupta', 'Operations', 75000, 107, '2019-03-12'),
(141, 'Swati Jain', 'Operations', 70000, 107, '2020-05-20'),
(142, 'Vivek Mishra', 'Operations', 60000, 140, '2021-07-18'),
(143, 'Komal Singh', 'Operations', 55000, 140, '2022-09-25'),
(144, 'Yash Patel', 'Operations', 48000, 141, '2023-11-12'),
(145, 'Ananya Sharma', 'Operations', 42000, 141, '2024-12-15'),
(146, 'Neeraj Sahu', 'IT', 55000, 108, '2026-01-10'),
(147, 'Aman Tiwari', 'Finance', 45000, 122, '2026-02-15'),
(148, 'Khushi Jain', 'HR', 38000, 117, '2026-03-20'),
(149, 'Dev Sharma', 'Sales', 40000, 127, '2026-04-12'),
(150, 'Kritika Singh', 'Marketing', 38000, 135, '2026-05-18');


-- FIND THE EMP WHOSE SALARY IS GRATER THEN AVG SALARY ...
WITH average_salary AS (
SELECT AVG(salary)::numeric(10,2) AS avg_salary
FROM emp
)

SELECT * 
FROM emp
WHERE salary > (SELECT avg_salary FROM average_salary) ;


-- FIND EMPLOYEE WHOSE SALARY IS GREATER THAN THEIR DEPARTMENT AVERAGE SALARY ...

WITH dep_avg_salary AS (
SELECT department ,AVG(SALARY)::numeric(10,2)  AS avg_salary 
FROM emp
GROUP BY department 
)

SELECT *
FROM emp AS E 
JOIN dep_avg_salary AS D USING (department )
WHERE E.SALARY > D.avg_salary



--FIND TOP 2 HIGHEST PAID EMPLOYEE FROM EACH DEPARTMENT 
WITH Ranked AS (
SELECT * , ROW_NUMBER() OVER(PARTITION BY DEPARTMENT ORDER BY salary DESC) AS rn 
FROM emp 
)

SELECT *
FROM Ranked
WHERE rn <=2


	
					-- OR 

WITH Ranked AS (
SELECT * , RANK() OVER(PARTITION BY DEPARTMENT ORDER BY salary DESC) AS rn 
FROM emp 
)

SELECT *
FROM Ranked
WHERE rn <=2
