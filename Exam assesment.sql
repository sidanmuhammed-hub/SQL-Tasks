create database Exam;
use Exam;
create table exam(EmployeeID int PRIMARY KEY,EmployeeName varchar(50) NOT NULL, Age int,Email varchar(50) UNIQUE, Department varchar(50) default 'Data Analytics',Salary int NOT NUll);
desc Exam;
insert into Exam (EmployeeID,EmployeeName,Age,Email,Salary)values(101,"shemil",25,"shemil@gmail.com",35000),(102,"rinza",22,"rinzza@gmail.com",35000),(103,"safnna",23,"safnna@gmail.com",28000),(104,"shanib",23,"shanib@gmail.com",45000);
select * from Exam;
select * from ElectronicsSales;
select * from ElectronicsSales order by totalamount desc;
select product,sum(totalamount) as totalrevenue from ElectronicsSales group by product;
select product,sum(totalamount) as totalrevenue from ElectronicsSales group by product order by totalrevenue desc;
select	city,avg(totalamount) as avgsales from ElectronicsSales group by city;
select customer,sum(totalamount)as totalspend from ElectronicsSales group by customer order by totalspend desc;

											

