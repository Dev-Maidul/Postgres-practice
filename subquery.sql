select
    *
from
    employees
where
    salary = (
        select
            max(salary)
        from
            employees
    );

-- find employee who earn more than avarage salary
select
    *
from
    employees
where
    salary > (
        select
            avg(salary)
        from
            employees
    );

-- find the employee who get higher salary in hr department
select
    *
from
    employees
where
    salary = (
        select
            max(salary)
        from
            employees
        where
            department_name = 'HR'
    )