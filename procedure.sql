create procedure delete_emp_by_procedure(emp_id int)
language plpgsql
as
$$
  begin
  delete from employees where employee_id=emp_id;
  end;
$$

call delete_emp_by_procedure(6);











