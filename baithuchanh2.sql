DROP DATABASE CompanyDB;
CREATE DATABASE CompanyDB;
USE CompanyDB;

DROP TABLE Department;
CREATE TABLE Department(
	dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

DROP TABLE Employee;
CREATE TABLE Employee(
	emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(100) NOT NULL,
    gender INT DEFAULT 1,
    birth_date DATE,
    salary DECIMAL(18, 2),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id) 
);

DROP TABLE Project;
CREATE TABLE Project(
	project_id INT PRIMARY KEY AUTO_INCREMENT,
    project_name VARCHAR(150) NOT NULL,
    emp_id INT,
    start_date DATE DEFAULT(CURRENT_DATE),
    end_date DATE,
    FOREIGN KEY (emp_id) REFERENCES Employee(emp_id)
);

ALTER TABLE Employee
ADD email VARCHAR(100) UNIQUE;

INSERT INTO Department(dept_name, location) VALUES
('IT', 'Ha Noi'),
('HR', 'HCM'),
('Marketing', 'Da Nang');

INSERT INTO Employee(emp_name, gender, birth_date, salary, dept_id, email) VALUES
('Nguyen Van A ', '1', '1990-01-15', '1500', '1', 'a@gmail.com'),
('Tran Thi B', '0', '1995-05-20', '1200', '1', 'b@gmail.com' ),
('Le Minh C', '1', '1988-10-10', '2000', '2', 'c@gmail.com'),
('Pham Thi D', '0', '1992-12-05', '1800', '3', 'd@gmail.com');

INSERT INTO Project(project_name, emp_id, start_date, end_date) VALUES  
('Website Redesign', '1', '2024-01-01', '2024-06-01'),
('Recruitment System', '3', '2024-02-01', '2024-08-01'),
('Marketing Campaign', '4', '2024-03-01', 'NULL');

UPDATE Employee
SET salary = salary + 200
WHERE emp_id = 1; 

UPDATE Project
SET end_date = '2024-12-31'
WHERE end_date IS NULL;

DELETE FROM Project
WHERE start_date < '2024-02-01';

SELECT emp_name, email, gender_name 
FROM Employee;

-- 3
SELECT e.emp_name, e.salary, d.dept_name
FROM Employee e
INNER JOIN Department d
ON e.dept_id = d.dept_id;

-- 4
SELECT 




	




