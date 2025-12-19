create table
  employees (
    employee_id serial primary key,
    employee_name varchar(50),
    department_id int references departments (department_id),
    salary decimal(10, 2),
    hire_date date
  )
  -- creating the department table
create table
  departments (
    department_id serial primary key,
    department_name varchar(50)
  )
  -- inner join to retrive employee and department infromation
select
  *
from
  employees
  inner join departments using (department_id);

-- Show department name with avarage salary
select
  department_name,
  round(avg(salary))
from
  employees
  join departments using (department_id)
group by
  (department_name);

-- Count employee for each department
select
  department_name,
  count(*)
from
  employees
  join departments using (department_id)
group by
  (department_name);

-- Find the department name with highest average salary
select
  department_name,
  round(avg(salary)) as avg_salary
from
  employees
  join departments using (department_id)
group by
  (department_name)
order by
  avg_salary desc
limit
  1;

-- Count employee hired for each year
select
  extract(
    year
    from
      hire_date
  ) as hired_year,
  count(*)
from
  employees
group by
  hired_year;