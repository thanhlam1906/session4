CREATE TABLE employees (
    id INT PRIMARY KEY,
    full_name VARCHAR(100),
    department VARCHAR(50),
    position VARCHAR(50),
    salary BIGINT,
    bonus BIGINT,
    join_year INT
);
INSERT INTO employees (id, full_name, department, position, salary, bonus, join_year) VALUES
(1, 'Nguyễn Văn Huy', 'IT', 'Developer', 18000000, 1000000, 2021),
(2, 'Trần Thị Mai', 'HR', 'Recruiter', 12000000, NULL, 2020),
(3, 'Lê Quốc Trung', 'IT', 'Tester', 15000000, 800000, 2023),
(4, 'Nguyễn Văn Huy', 'IT', 'Developer', 18000000, 1000000, 2021),
(5, 'Phạm Ngọc Hân', 'Finance', 'Accountant', 14000000, NULL, 2019),
(6, 'Bùi Thị Lan', 'HR', 'HR Manager', 20000000, 3000000, 2018),
(7, 'Đặng Hữu Tài', 'IT', 'Developer', 17000000, NULL, 2022);

DELETE FROM employees
WHERE id NOT IN (
    SELECT MIN(id)
    FROM employees
    GROUP BY full_name, department, position
);

UPDATE employees
SET salary = salary * 1.1
WHERE department = 'IT' AND salary < 18000000;

UPDATE employees
SET bonus = 500000
WHERE bonus IS NULL;

SELECT id, full_name, department, position, salary, bonus, (salary + bonus) AS total_income
FROM employees
WHERE (department = 'IT' OR department = 'HR')
  AND join_year > 2020
  AND (salary + COALESCE(bonus,0)) > 15000000
ORDER BY total_income DESC
LIMIT 3;

SELECT *
FROM employees
WHERE full_name LIKE 'Nguyễn%'
   OR full_name LIKE '%Hân';

SELECT *
FROM employees
WHERE join_year BETWEEN 2019 AND 2022;

