use employer_database;

LAG VS LEAD:

LAG() -> Previous row vaue
LEAD() -> Next row value

GROUP BY vs PARTITION BY

GROUP BY -> Collapse Rows
PARTITION BY -> Keeps rows and performs calculations


when to use window function:
when you need to perform calculations without collaps
when you need to rank rows.
when you need to compare current row with previous / next row.
when you need to calculate running totals.
when you need to find Nth highest / lowest values.
when you need group-wise analysis while keeping all rows.
when you need to display aggregate
values alongside each row.

-- Q1. Assign a unique row number to each employee based on salary.
select
	*,
	row_number() over(order by salary desc) as unique_row_number
from
	employees;

-- Q2. Rank employees based on salary.

select
	*,
	rank() over(order by salary desc) as ranking
from
	employees;

-- Q3. Rank employees based on salary using DENSE_RANK().

select
	*,
	dense_rank() over(order by salary desc) as ranking
from
	employees;

-- Q4: ROW_NUMBER VS RANK VS DENSE_RANK

select
	*,
	row_number() over(order by salary desc) as row_number_ranking,
	rank() over(order by salary desc) as rank_ranking,
	dense_rank() over(order by salary desc) as dense_rank_ranking
from
	employees;

-- Q5. Find the employee having the 2nd highest salary.

select
	*
from
	(
	select
		*,
		rank() over(order by salary desc) as ranking
	from
		employees) t
where
	ranking = 2;

-- Q6. Display employee rank within each department based on salary.

select
	*,
	rank() over(partition by department order by salary desc) as ranking
from
	employees
where
	department is not null;

-- Q7. Find the highest-paid employee from each department.
-- select
-- 	*
-- from
-- 	(
-- 	select
-- 		*,
-- 		dense_rank() over(partition by department order by salary) as ranking
-- 	from
-- 		employees
-- 	where
-- 		department is not null 
-- 	) t
-- where
-- 	ranking = 1;

with ranked as (
select
		*,
		dense_rank() over(partition by department order by salary) as ranking
from
		employees
where
		department is not null 
	)
	
select
	*
from
	ranked
where
	ranking = 1;


-- select department from employees group by department;

-- Q8. Find employees earning more than the previous employee.

select
	*
from
	(
	select
		* ,
		lag(salary) over(order by employee_id) as previous_salary
	from
		employees) t
where
	salary > t.previous_salary;

-- Q9. Find employees earning less than the next employee.

select
	*
from
	(
	select
		*,
		lead(salary) over(order by employee_id) as next_salary
	from
		employees) t
where
	salary < next_salary;

-- Q10. Display the salary difference between the current employee and the previous employee.
select
	*,
	salary - lag(salary) over(order by employee_id) as salary_differences
from
	employees;

-- Q11: LAG VS LEAD

select
	*,
	lag(salary) over(order by salary desc) as lag_ranking,
	lead(salary) over(order by salary desc) as lead_ranking
from
	employees;

-- Q12: GROUP BY Vs PARTITION BY

select
	department
from
	employees
group by
	department;


select
	*,
	rank() over(partition by department order by salary desc) as ranking
from
	employees;

-- Q13: Find departments where multiple employees have the same salary rank.

with ranked as (select
	*,
	rank() over(partition by department order by salary desc) as ranking
from
	employees
where
	department is not null)
	
select
	department,
	ranking,
	count(*) as total_employee
from
	ranked
group by
	department,
	ranking
having 
	count(*) > 1;

-- Q14: Display each employee along with the total salary expense of their department.
select
	*,
	sum(salary) over(partition by department) as total_expense_department
from
	employees
where
	department is not null;

-- Q15: Display a running total of salaries within each department.
select
	*,
	sum(salary) over(partition by department order by employee_id) as running_total
from
	employees;

-- Q16. Find employees whose salary is greater than the average salary of their department.
select
	*
from
	(
	select
		*,
		avg(salary) over(partition by department) as avg_salary
	from
		employees) t
where
	salary > avg_salary;