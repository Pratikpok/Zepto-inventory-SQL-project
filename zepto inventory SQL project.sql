drop table if exists zepto;	

create table zepto(
sku_id serial primary key,
category varchar(120),
name varchar(150)not null,
mrp numeric(8,2),
discountPercent numeric(5,2),
available_quantity int,
discounted_selling_price numeric(8,2),
Weight_in_gms int,
out_of_stock int,
quantity integer
);

-- Data exploration
-- count of rows
select	count(*) from zepto;

-- sample of data
select * from zepto
limit 10	;

-- null values
select * from zepto
where category is null or
name is null or
mrp is null or
discountPercent is null or
available_quantity is null or
discounted_selling_price is null or
Weight_in_gms is null or
out_of_stock is null or
quantity is null ;

-- different product category desc 	
select distinct category from zepto
order by category;

-- 	products in-stock vs out of stock
select out_of_stock, count(sku_id)
from zepto 
group by out_of_stock;

-- product name present multiple times
select name , count(sku_id) as "Number of SKU's"
from zepto
group by name 
having count(sku_id) >1
order by count(sku_id) desc;

-- data cleaning
-- products with 0 pricing

select name,mrp,discounted_selling_price from zepto 
where mrp = 0 or discounted_selling_price = 0;

delete from zepto 
where mrp= 0;
 
 select * from zepto;

-- convert pprice paise into rupees
update zepto
set mrp= mrp/100.0, discounted_selling_price= discounted_selling_price/100.0;

select mrp,discounted_selling_price from zepto;


-- Business insights
-- Q1. find the top 10 best-value products based on the discount percentage.
select distinct name, mrp,discountPercent 
from zepto
order by discountPercent desc
limit 10;

-- Q2. What are the products with high MRP but out of stock
select distinct name, mrp 
from zepto
where out_of_stock = 1 and mrp > 200
order by mrp desc;

-- Q3. Calculated estimated revenue for each category
select * from zepto;
select distinct category, sum(discounted_selling_price * available_quantity) as Total_revenue
from zepto
group by category 
order by Total_revenue;

-- Q3. find all products where MRP is greater than 500 and discount is less than 10%.
select * from zepto;
select distinct name, mrp, discountPercent from zepto
where mrp > 500 and discountPercent < 10
order by mrp desc ;

 -- Q5. Identify the top 5 categories offering the highest average discount percentage.
 select category, round(avg(discountPercent),2) as avg_discount
 from zepto
 group by category
 order by avg_discount desc
 limit 5;

-- Q6. find the price per gram for produts above 100g and sort by best value.
select * from zepto;
select distinct name, discounted_selling_price, Weight_in_gms, round((discounted_selling_price/Weight_in_gms),2) as price_per_gram
from zepto
where Weight_in_gms  
order by price_per_gram;

-- Q7. Group the products into categories like Low, Medium, Bulk based on their weights. 
select distinct name, weight_in_gms,
case when weight_in_gms <1000 then 'Low'
	when weight_in_gms <5000 then 'Medium'
    else "Bulk"
end as weight_category
from zepto; 

-- Q8. what is the total inventory weight per category. 
select * from zepto;

select distinct category, sum(weight_in_gms * available_quantity) as total_weight 
from zepto
group by category 
order by total_weight desc;

 

