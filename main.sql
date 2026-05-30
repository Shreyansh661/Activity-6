--CREATE TABLE employees(
--    employee_id int PRIMARY KEY,
--    name text,
--    department_id int,
--    manager_id,
--    salary int
--);

--INSERT INTO employees(employee_id,name,department_id,manager_id,salary)
--VALUES  ('100','Sam',50,102,27000),
--        ('101','Dave',60,202,35400),
--        ('102','Jones',50,152,150000),
--        ('103','Bruce',70,121,62300),
--        ('104','Alfred',70,123,40000),
--        ('105','Bob',60,185,42100);

SELECT * from employees;

SELECT department_id as "Department code",
     count(*)  as "Number of employees"
from employees
GROUP BY department_id;

SELECT department_id AS "Department Code",
sum(salary) as "Department salary"
from employees
GROUP BY department_id;

SELECT manager_id AS "Manager",
count(*) as "Employees"
from employees
GROUP BY manager_id;

SELECT department_id AS "Department Code",
count(*) as "employees"
from employees
GROUP BY department_id
HAVING count(*) > 1;