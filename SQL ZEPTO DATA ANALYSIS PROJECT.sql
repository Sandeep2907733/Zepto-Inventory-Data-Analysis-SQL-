create database zepto_invntry;

create table Zepto(
sku_id int primary key,
category varchar(120),
name varchar(150) not null,
mrp numeric(8,2),
discountPercent numeric(5,2),
availableQuantity integer,
discountedSellingPrice numeric(8,2),
weightInGms Integer,
quantity Integer
);
#--------------------------------------------------------
#-----data exploration-----;


#-----count of rows-------;
select count(*) from zepto;

#-----Sample Data-----
select * from zepto 
limit 10;

#----Checking null values------------

select * from zepto
where category is null
or
name is null
or 
mrp is null 
or
discountPercent is null 
or
availableQuantity is null
or
discountedSellingPrice is null
or
weightInGms is null
or
outOfStock is null
or
quantity is null;

#------Different Product Categories-----
select distinct category
from zepto
order by category;

#-------Products in stock vs out of stock---------
select outOfStock, count(sku_id)
from zepto
group by outOfStock;

#-----Product names present multiple times-----
Select name, count(sku_id) as "Number of SKUs"
from zepto
group by name
having count(sku_id)>1
order by count(sku_id) desc;

#---------Data Cleaning------------

#------Products with price=0------
select * from zepto 
where mrp=0 or discountedSellingPrice = 0;

delete from zepto where mrp=0 ;

#--------- Convert paise to rupees--------

update zepto 
set mrp = mrp/100.0,
discountedSellingPrice =discountedSellingPrice/100.0;

select mrp , discountedSellingPrice from zepto;

