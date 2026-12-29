use employer_database;

select * from employees;

select
	*
from
	(
	select
		*,
		lag(salary) over(order by employee_id) as previous_salary
	from
		employees) t
where
	salary > previous_salary;




Part 6: CTE (Common Table Expressions) in MySQL

A CTE (Common Table Expression) is a temporary named result set that makes SQL queries easier to read and 
manage.



CTE vs Subquery

Subquery - Better for simple queries.
CTE + Better for complex queries because it improves readability and reusability.

When to Use CTE?
1. To simplify complex queries.
2. To improve query readability.
3. To break a query into smaller steps.
4. To reuse intermediate results.
5. To work with Window Functions more efficiently.

CTE											Subquery

More readable								Can become difficult to read
Reusable within the query					Not easily reusable
Better for complex queries					Better for simple queries
Commonly used with Window Functions			Mostly used for simple filtering


Syntax:
WITH cte_name AS (
SELECT ...

select
	*
from
	cte_name;

CTE vs Subquery

Subquery - Better for simple queries.
CTE - Better for complex queries because it improves readability and reusability.

-- Q1. Using a CTE, find departments having more than 5 employees.

with department_count as (
select
	department,
	count(*) as total_employees
from
employees
group by
	department)

select
	*
from
	department_count
where
	total_employees > 5;

-- Q2. Using Multiple CTEs, find departments whose average salary is greater than the company average salary.
with department_average as(select
	department,
	avg(salary) as average_salary
from
	employees
where
	department is not null
group by
	department
),
company_average as(
	select avg(salary) as average_salary
	from employees
)

select d.*, c.*
from
	department_average d
cross join company_average c
where
	d.average_salary > c.average_salary;

-- Q3. Using a CTE, find employees who have received more than one bonus.
select * from employees;
select * from bonuses;

SELECT 
    e.employee_name, 
    e.employee_id,
    COUNT(b.employee_id) AS total_bonuses
FROM employees e
INNER JOIN bonuses b ON b.employee_id = e.employee_id
GROUP BY e.employee_name, e.employee_id
HAVING COUNT(b.employee_id) > 1;

with employee_bonus_recieved as(select
	employee_id,
	COUNT(*) as total_bonus_recieved
from
	bonuses
group by
	employee_id)

select
	e.employee_name,
	ebr.total_bonus_recieved
from
	employees e
inner join employee_bonus_recieved ebr
on
	ebr.employee_id = e.employee_id
where
	total_bonus_recieved > 1;

-- Q4. Using a CTE, find the top 2 highest-paid employees from each department.

select
	*
from
	(
	select
		*,
		rank() over(partition by department order by salary desc) as highest_paid_emp
	from
		employees
	where
		department is not null) t
where
	highest_paid_emp <= 2;

with ranked as (
	select
		*,
		rank() over(partition by department order by salary desc) as highest_paid_emp
	from
		employees
	where
		department is not null)

		select
	*
from
	ranked
where
	highest_paid_emp <= 2;
		
-- Q5. Using Multiple CTEs, find employees whose salary is greater than the average salary of their departn
-- and display their department rank.
with department_average as (
select
	*,
	AVG(salary) over (partition by department) as average_salary
from
	employees
where
	department is not null
),
department_ranking as (
select
	*,
	rank() over (partition by department
order by
	salary desc) as ranking
from
	department_average
)
select
	*
from
	department_ranking
where
	salary > average_salary;


