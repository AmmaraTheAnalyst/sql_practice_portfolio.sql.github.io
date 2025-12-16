-- Subqueries

SELECT * 
FROM parks_and_recreation.employee_demographics
WHERE employee_id IN
				(SELECT employee_id
					FROM employee_salary
                    WHERE dept_id = 1)
;


SELECT first_name, salary, AVG(salary)
FROM parks_and_recreation.employee_salary
GROUP BY first_name, salary;


SELECT first_name, salary, 
(SELECT AVG (salary)
FROM parks_and_recreation.employee_salary)
FROM employee_salary;
                    

SELECT gender, Avg(AGE), MAX(age), MIN(age), COUNT(age)
FROM parks_and_recreation.employee_demographics
GROUP BY gender;


SELECT gender, AVG (`MAX(age)`)
FROM 
(SELECT gender, Avg(AGE), MAX(age), MIN(age), COUNT(age)
FROM parks_and_recreation.employee_demographics
GROUP BY gender) AS agg_table
GROUP BY gender
;


SELECT AVG (`MAX(age)`)
FROM 
(SELECT  Avg(AGE), MAX(age), MIN(age), COUNT(age)
FROM parks_and_recreation.employee_demographics
GROUP BY gender) AS agg_table
;


SELECT AVG (max_age)
FROM 
(SELECT gender, 
Avg(AGE) AS avg_age, 
MAX(age) AS max_age, 
MIN(age) AS min_age, 
COUNT(age)
FROM parks_and_recreation.employee_demographics
GROUP BY gender) AS agg_table
;