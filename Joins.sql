-- Part 3: Joins In MYSQL

-- A JOIN is used to combine data from two or more tables based on a related column between them

use employer_database;

select * from employees;

-- Q1. Display employee name, bonus amount, and bonus date.
select
	employee_name,
	b.bonus_amount ,
	b.bonus_date
from
	employees e
inner join bonuses b 
on
	e.employee_id = b.employee_id;


-- Q2. Display employee name, project name, and role in the project.

select
	p.project_id,
	e.employee_name,
	p.project_name,
	ep.role
from
	employees e
inner join employee_projects ep 
on
	ep.employee_id = e.employee_id
inner join projects p 
on
	p.project_id = ep.project_id; 

-- Q3. Display employees who received a bonus greater than ₹10,000.
select
	*
from
	employees e
inner join bonuses b 
on
	b.employee_id = e.employee_id
where
	b.bonus_amount > 10000;

-- Q4. Display employees who are currently on leave along with their manager names.
select
	e.employee_name as employeeName,
	m.employee_name as managerName
from
	employees e
inner join employees m 
on 
	e.manager_id = m.employee_id
where
	e.employment_status = 'On Leave'

-- Q5. Find employees who never received any bonus.
select
	b.bonus_id ,
	e.employee_name as employeeName,
	b.bonus_amount as employeeBonus
from
	employees e
left join bonuses b 
on 
	b.employee_id = e.employee_id
where
	b.bonus_amount is null;

-- Q6. Display all managers along with the employees they manage, 
-- including managers who manage no employees.


-- Q7. Find employees working on more than one project.
select
	e.employee_name,
	count(project_id) as total_project
from
	employees e
inner join employee_projects ep
on
	ep.employee_id = e.employee_id
group by
	e.employee_id
having
	count(project_id) > 1;

-- Q8. Find employees who are not assigned to any project.
select
	e.employee_name,
	ep.project_id
from
	employees e
left join employee_projects ep
on 
	e.employee_id = ep.employee_id
where
	ep.project_id is null;

select
	e.employee_name,
	ep.project_id
from
	employees e
left join employee_projects ep on
	e.employee_id = ep.employee_id
where
	ep.project_id is null;


-- Q9. Find projects that currently have no employees assigned.
select
	p.project_id,
	p.project_name
from
	projects p
left join employee_projects ep
on
	ep.project_id = p.project_id
where
	ep.project_id is null;

-- Q10. Display client names along with the total number of orders placed.

select
	c.client_name,
	COUNT(c.client_id) as total_number_Orders
from
	clients c
left join orders_data o on
	c.client_id = o.client_id
group by
	c.client_id;