use sidan;
create table Employeesess (EmployeeID int PRIMARY KEY,EmployeeName varchar(50) NOT NULL,Age int,Gender varchar(10),Department varchar(30),Salary decimal(10,2),JoiningDate date,Email varchar(100) UNIQUE);
desc Employeesess;
insert into Employeesess values(101,"shemil",25,"M","IT",35000,"2024-01-15","shemil@gmail.com"),(102,"shibla",25,"F","HR",28000,"2024-02-23","shibla@gmail.com"),(103,"fuaad",25,"M","Finance",42000,"2024-04-16","fuaad@gmail.com"),(104,"ziya",25,"F","IT",50000,"2024-05-25","ziya@gmail.com"),(105,"anchana",25,"F","Marcheting",32000,"2024-03-11","anchena@gmail.com"),(106,"hajira",25,"F","Sales",38000,"2024-01-25","hajira@gmail.com");
select * from Employeesess;
insert into Employeesess values(101,"shemil",25,"M","IT",35000,"2024-01-15","shemil@gmail.com");
drop table Employeesess;
select year(JoiningDate)from Employeesess;
select month(JoiningDate)from Employeesess;
select day(JoiningDate)from Employeesess;
select monthname(JoiningDate)from Employeesess;
select dayname(JoiningDate)from Employeesess;
select datediff(joiningDate,"2006,02,23")from Employeesess;
select distinct date_add("2016,02,11",interval 2 day)from Employeesess;
select date_sub("2016,02,11",interval 10 day)from Employeesess;
select last_day("2016,02,11");

