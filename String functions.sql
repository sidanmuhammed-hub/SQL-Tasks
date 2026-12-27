USE sidan;
select upper(product)from ElectronicsSales group by product;
select distinct upper(product)from ElectronicsSales;
select distinct lower(Customer)from ElectronicsSales;
select distinct length(city)from ElectronicsSales;
select distinct concat(Customer," Work in ", city)from ElectronicsSales;
select substring(city,1,3)from ElectronicsSales;
select left(product,3)from ElectronicsSales;
select upper("muzamil");
select right(customer,3)from ElectronicsSales;
select " rahul ";
select trim(" rahul ");
select replace(customer,"a","@") from ElectronicsSales;
select reverse(customer) from ElectronicsSales;
select distinct instr(customer,"a") from ElectronicsSales;
select now();
select curdate();
select curtime();






