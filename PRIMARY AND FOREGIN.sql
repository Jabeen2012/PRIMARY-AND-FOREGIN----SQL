CREATE TABLE Department (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(50),
    Location VARCHAR(50)
);
INSERT INTO Department VALUES
(101, 'HR', 'Hyderabad'),
(102, 'Finance', 'Mumbai'),
(103, 'IT', 'Bangalore'),
(104, 'Sales', 'Delhi'),
(105, 'Marketing', 'Chennai'),
(106, 'Production', 'Pune'),
(107, 'Support', 'Kolkata'),
(108, 'Admin', 'Noida'),
(109, 'Research', 'Ahmedabad'),
(110, 'Security', 'Vijayawada');
-- 2 table 
CREATE TABLE Employee (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Age INT,
    Gender VARCHAR(10),
    Salary DECIMAL(10,2),
    Job_Title VARCHAR(50),
    Hire_Date DATE,
    Email VARCHAR(100),
    Phone VARCHAR(15),
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);
INSERT INTO Employee VALUES
(1, 'Rahul', 25, 'Male', 35000.00, 'HR Executive', '2024-01-10', 'rahul@gmail.com', '9876543210', 101),

(2, 'Sneha', 28, 'Female', 50000.00, 'Accountant', '2023-03-15', 'sneha@gmail.com', '9876543211', 102),

(3, 'Arjun', 30, 'Male', 70000.00, 'Software Engineer', '2022-06-20', 'arjun@gmail.com', '9876543212', 103),

(4, 'Priya', 27, 'Female', 45000.00, 'Sales Executive', '2021-08-18', 'priya@gmail.com', '9876543213', 104),

(5, 'Kiran', 29, 'Male', 55000.00, 'Marketing Officer', '2020-09-12', 'kiran@gmail.com', '9876543214', 105),

(6, 'Divya', 31, 'Female', 60000.00, 'Production Manager', '2019-11-05', 'divya@gmail.com', '9876543215', 106),

(7, 'Vikas', 26, 'Male', 38000.00, 'Support Engineer', '2023-02-14', 'vikas@gmail.com', '9876543216', 107),

(8, 'Anjali', 32, 'Female', 52000.00, 'Administrator', '2018-05-25', 'anjali@gmail.com', '9876543217', 108),

(9, 'Ramesh', 35, 'Male', 80000.00, 'Research Analyst', '2017-07-30', 'ramesh@gmail.com', '9876543218', 109),

(10, 'Meena', 24, 'Female', 30000.00, 'Security Officer', '2024-04-08', 'meena@gmail.com', '9876543219', 110);
SELECT * FROM Department;

SELECT * FROM Employee;
SELECT
    Emp_ID,
    Emp_Name,
    Job_Title,
    Dept_Name,
    Location
FROM Employee 
JOIN Department 
ON Dept_ID = Dept_ID;