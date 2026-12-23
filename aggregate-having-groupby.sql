use employer_database;

-- SQL Order of Execution

-- FROM      →  Choose the table(s) and perform joins
-- WHERE     →  Filter individual rows
-- GROUP BY  →  Create groups from the remaining rows
-- HAVING    →  Filter groups after aggregation
-- SELECT    →  Choose the columns to return
-- DISTINCT  →  Remove duplicate rows from the result
-- ORDER BY  →  Sort the final result
-- LIMIT     →  Restrict the number of rows returned

-- Section 1 — Basic Aggregate Functions
	-- What is an Aggregate Function?
	-- We use aggregate functions when we want to perform a calculation on multiple rows and return a single value.
	-- 
	-- Function	Description
	-- COUNT()	Counts the number of rows
	-- SUM()	Returns the total sum of a column
	-- AVG()	Returns the average value of a column
	-- MAX()	Returns the highest value
	-- MIN()	Returns the lowest value

	-- Q1: Find the total number of employees in the company.
		select count(*) from employees;

	-- Q2: Find how many employees have a manager assigned.
		select * from employees;
		
		select count(*) as employees from employees where manager_id is not null;
	
	-- Q3: Understanding COUNT(*) vs COUNT(column) vs COUNT(1)
		
		-- Counts all rows (including rows where any column is NULL)
		SELECT COUNT(*) FROM employees;
		
		-- Also counts all rows (1 is a constant, so every row qualifies)
		SELECT COUNT(1) FROM employees;
		
		-- Counts only rows where manager_id is NOT NULL
		SELECT COUNT(manager_id) FROM employees;
			
	-- Q4: Find the total salary expense of the company.
		select sum(salary) from employees;
	
	-- Q5: Find the average salary of employees.
		select avg(salary) from employees;
	
	-- Q6: Find the highest and lowest salary in the company.
		select max(salary) as Highest, min(salary) as Lowest from employees;
	
-- Section 2 — GROUP BY
	-- 	What is GROUP BY?
	-- 	We use GROUP BY when we want to divide rows into groups and perform calculations on each group separately.
	
	-- 	Q7: Find the total number of employees in each department.
		select department, count(*) as total_department_employee from employees where department is not null group by department;
		
	-- 	Q8: Find the average salary of employees in each city.
		select city, avg(salary) from employees group by city;

	-- 	Q9: Find the total number of Active employees in each department.
		select department, count(*) from employees where employment_status = 'Active' group by department;
		
	-- 	Q10: Find the total salary expense of employees working in Mumbai for each department.
		select city, sum(salary) from employees where city = 'Mumbai' group by department;

-- Section 3 — HAVING
	-- 	What is HAVING?
	-- 	We use HAVING to filter groups after GROUP BY and aggregate functions have been applied.
	-- 	Clause	Filters	Runs When
	-- 	WHERE	Individual rows	Before grouping
	-- 	HAVING	Groups	After grouping
	
	-- 	Q11: Find departments having more than 5 employees.
		select department, count(*) as total_employees from employees group by department having total_employees > 5; 	
	
	-- 	Q12: Find cities whose average salary is greater than ₹70,000.
		select city, avg(salary) as avg_salary from employees group by city having avg_salary > 70000;
	
	-- 	Q13: Find departments whose average salary lies between ₹60,000 and ₹80,000.
		select department, avg(salary) as avg_salary from employees	group by department having avg_salary between 60000 and 80000;

	
	-- 	Q14: Find departments having at least 4 employees who are currently Active.
		select department, count(*) as employee_count from employees where employment_status = 'Active' group by department having employee_count > 4;
	

-- Section 4 — Finding Duplicates
	-- 	Q15: Find Duplicate Records By Email
		select * from employees where email in (
			select email from employees where email is not null group by email having count(*) > 1
		)




