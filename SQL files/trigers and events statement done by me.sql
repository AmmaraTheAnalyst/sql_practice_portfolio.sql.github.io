-- Triggers and Events

SELECT *
FROM parks_and_recreation.employee_demographics;

SELECT * 
FROM parks_and_recreation.employee_salary;


DELIMITER $$
CREATE TRIGGER employee_insert
	AFTER INSERT ON employee_salary
    FOR EACH ROW 
BEGIN 
    INSERT INTO employee_demographics (employee_id, first_name, last_name)
    VALUES (NEW.employee_id, NEW.first_name, NEW.last_name);
END $$
DELIMITER ;


INSERT INTO employee_salary (employee_id, first_name, last_name, occupation, salary, dept_id)
VALUES (13, 'Jean Ralphio', 'Sapersatin', 'Entertaintmnt 720 CEO', 100000, Null);



-- EVENTS 

SELECT * 
FROM parks_and_recreation.employee_demographics;

DELIMITER $$
CREATE EVENT delete_retirees
ON SCHEDULE EVERY 30 SECOND
DO
BEGIN
	DELETE 
	FROM parks_and_recreation.employee_demographics
    WHERE age >= 60;
END $$
DELIMITER ;

SHOW VARIABLES;

SHOW VARIABLES LIKE 'event%'; 
