select
    *
from
    users as u
    inner join posts as p on p.user_id = u.id;

-- Left join means left or first table will get more priority
select
    *
from
    posts as p
    left join users as u on p.user_id = u.id;

-- Right join means right table will get more priority 
select
    *
from
    posts as p
    right join users as u on p.user_id = u.id;

-- Full join
select
    *
from
    posts as p
    full join users as u on p.user_id = u.id;