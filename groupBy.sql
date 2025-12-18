select
    country,
    avg(age)
from
    students
group by
    country;

-- Count student of country
select
    country,
    count(*)
from
    students
group by
    country;

-- Count students by grade 
select
    grade,
    count(*)
from
    students
group by
    grade;

-- Courses with mora than 4 students
select
    course,
    count(*)
from
    students
group by
    course
having
    count(*) > 4;

-- Countries where average student age is greater than 21
select
    country,
    avg(age)
from
    students
group by
    country
having
    avg(age) > 21;