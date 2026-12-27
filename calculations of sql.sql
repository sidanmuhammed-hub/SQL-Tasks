use sidan;
show tables;
select * from sales;
select Customer,product from sales;
select Customer,product,OrderID from sales;
select * from sales where totalamount>20000;
select * from sales where product="laptop";
select sum(totalamount) from sales;
select avg(totalamount) from sales;
select count(*) from sales;
select sum(totalamount) from sales;
select avg(totalamount) from sales;
select count(*) from sales;
select max(quantity) from sales;
select min(quantity) from sales;
select * from sales order by totalamount asc;
select * from sales order by totalamount desc;
select  product,quantity from sales order by totalamount asc;
select product,sum(totalamount) from sales group by product;
select customer,avg(totalamount) as AVG_Amount from sales group by customer;
select product,sum(quantity)as quantity from sales group by product order by quantity asc;







