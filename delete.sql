delete from students
where
    grade in ('C', 'B')
select
    first_name,
    grade
from
    students;

select
    *
from
    students
where
    age > 20
    and grade = 'B+';