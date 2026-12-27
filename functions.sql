use sidan;
select abs(-12);
select power(2,3);
select sqrt(256);
select sign(-12);
select round(23,6);
select ceil(4.1);
select floor(4.1);
select *from Employeesess;
select *from Employeesess where salary>45000;
select department,count(*) as total_employee from employeesess group by department having total_employee>1;
select *from Employeesess limit 5;
select *from Employeesess where DEPARTMENT in ("IT","HR");
select *from Employeesess where age between 20 and 25;
select *from Employeesess where EmployeeNamr like "A%";
select avg(salary) from employeesess;
select *from employeesess where salary>37500.000000;
select *from employeesess where salary>(select avg(salary) from employeesess);
select *from employeesess where salary=(select max(salary) from employeesess);




