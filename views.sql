use employer_database;

show full tables;

-- store only the query not the actual data
-- and while using this virtual table it will execute the sql query that already store inside it

create view employee_active_status as
select
	*
from
	employees
where
	employment_status = 'Active'
	
select
	*
from
	employee_active_status;

-- show create view employee_active_status;
-- 
-- CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `employee_active_status` AS select `employees`.`employee_id` AS `employee_id`,`employees`.`employee_name` AS `employee_name`,`employees`.`gender` AS `gender`,`employees`.`department` AS `department`,`employees`.`salary` AS `salary`,`employees`.`manager_id` AS `manager_id`,`employees`.`hire_date` AS `hire_date`,`employees`.`city` AS `city`,`employees`.`state` AS `state`,`employees`.`email` AS `email`,`employees`.`employment_status` AS `employment_status` from `employees` where (`employees`.`employment_status` = 'Active')


-- Q2. Create a view to display employee name, department, adn salary of employees earning more than Rs.70,000

create view employee_record as
select
	employee_name,
	department,
	salary
from
	employees
where
	salary> 70000;

select * from employee_record;

-- Q3. Create a view to display employee name along with their manager name.
select * from employees;

create view employee_with_manager as 
select
	e.employee_name as employerName,
	m.employee_name as managerName
from
	employees e
inner join employees m
on
	m.manager_id = e.employee_id;

drop view employee_with_manager;

select * from employee_with_manager;





