use sidan;
create table customers(customerID int primary key,customerName varchar(50));
create table order1(orderID int, product varchar(40),customerID int,foreign key(customerID) references customers(customerID));
insert into customers values(102,"riswan"),(103,"shanib"),(104,"abin"),(105,"afsal"),(106,"safna");
insert into order1 values(1011,"tap",101),(1012,"laptop",102),(1013,"tap",103),(1014,"phone",104),(1015,"laptop",105),(1016,"phone",105),(1017,"tap",103),(1018,"tab",104),(1019,"tap",101),(1020,"tv",101);
select *from customers;
select *from order1;
desc order1;
drop table order1;
select order1.orderID,customers.customerName from customers inner join order1 on order1.customerID=customers.customerID;
select order1.orderID,customers.customerName from customers right join order1 on order1.customerID=customers.customerID;
select order1.orderID,customers.customerName from customers  left join order1 on order1.customerID=customers.customerID union select order1.orderID,customers.customerName from customers right join order1 on order1.customerID=customers.customerID;
select order1.orderID,customers.customerName from customers cross join order1;

