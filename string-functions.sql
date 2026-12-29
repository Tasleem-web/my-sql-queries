show databases

Part 7: String+ Date + CASE Functions in MySQL

Topics To Be Covered:
String Functions:
UPPER(), LOWER(), LENGTH(), CONCAT(),
SUBSTRING(), LEFT(), RIGHT(),
REPLACE(), TRIM(), SUBSTRING_INDEX()

Date Functions:
CURDATE(), DATEDIFF(), DATE_FORMAT(),
YEAR(), MONTH(), MONTHNAME(),
DAYNAME(), TIMESTAMPDIFF()

CASE Statement:
CASE WHEN, CASE WHEN ELSE

String Functions - Manipulate and format text data.

Date Functions + Perform date calculations and extract date parts.

CASE Statement - Categorize or transform data based on conditions.


-- Q1. Display employee name in uppercase along with the length of the employee name.
select
	UPPER(employee_name) as employee_name,
	length(employee_name) employee_name_lenth
from
	employees;

-- Q2. Display employee details in the format: Raj Sharma (raj.sharma@company.com) - Mumbai
select
	CONCAT(employee_name, ' (', email, ') - ', city) as format_email
from
	employees;
-- 
-- Q3. Extract the username from employee email addresses.
select
	email,
	SUBSTRING_INDEX(email, '@', 1)
from
	employees
where
	email is not null;

-- Q4. Find employees whose email domain is gmail.com.

select
	*
from
	employees
where
	email like '%gmail.com';

select
	*
from
	employees
where
	SUBSTRING_INDEX(email, '@', -1) = 'gmail.com';

-- Q5. Display employee initials.
-- eg: Raj Sharma + RS, Priya Mehta + PM

select 
	concat(left(trim(employee_name), 1), left(SUBSTRING_INDEX(employee_name, ' ', -1), 1)) as employee_initial
from
	employees;

-- 
-- Q6. Find employees who joined in the last 30 days.
select
	*
from
	employees
where
	hire_date >= CURDATE() - interval 5 year;

-- Q7. Find employees who have completed more than 5 years in the company.

select
	*
from
	employees
where
	timestampdiff(year, hire_date, CURDATE()) > 5 
 
-- Q8. Display employee name, joining year, joining month name, and total years of experience.
select
	employee_name,
	year(hire_date) as joining_date,
	MONTHNAME(hire_date) as month_name,
	timestampdiff(year, hire_date, CURDATE()) as total_year_exp
from
	employees;
 
-- Q9. Display bonus details along with the day name on which the bonus was awarded.
select
	* ,
	DAYNAME(bonus_date) as bonus_day
from
	bonuses;

-- Q10. Display all projects along with their start date in the format: 01-Jan-2025
select * from projects;

select
	*,
	DATE_FORMAT(start_date, '%d-%M-%Y') as start_format_date
from
	projects;

-- Q11. Categorize employees based on salary.
-- Salary >= 100000
select
	*,
	case 
		when salary >= 100000 then 'Hight Salary'
		when salary between
	60000 and 99999 then 'Medium Salary'
		else 'Low Salary'
	end as employee_salary_ranking
from
	employees;

-- Q12. Categorize employees based on experience.

-- 0-2 Years -> Junior
-- 3-5 Years -> Mid Level
-- More than 5 Years - Senior

select * from employees;

select
	*,
	case
		when timestampdiff(year, hire_date, CURDATE()) <= 2 then 'Junior'
		when timestampdiff(year, hire_date, CURDATE()) >= 3
		and timestampdiff(year, hire_date, CURDATE()) <= 5 then 'Mid'
		else 'Senior'
	end as employee_experience
from
	employees;
