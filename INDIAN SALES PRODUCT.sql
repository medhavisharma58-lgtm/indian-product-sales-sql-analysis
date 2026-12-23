SELECT TOP (1000) [Order_ID]
      ,[Order_Date]
      ,[City]
      ,[Category]
      ,[Product]
      ,[Quantity]
      ,[Unit_Price]
      ,[Discount]
      ,[Sales_Amount]
      ,[PaymentMode]
      ,[Sales_Person]
  FROM [IndianProductSale].[dbo].[sales]
  select count(*) as total_records from dbo.sales;
  select*from dbo.sales;
  select column_name,data_type from information_schema.columns where table_name='sales';
  select top 10 * from sales;
 
-- q1. display all records from the sales table.
select * from sales;

-- q2. display the first 10 records.
select top 10 * from sales;

-- q3. display order id, city, product and sales amount.
select order_id, city, product, sales_amount from sales;

-- q4. find the total number of orders.
select count(*) as total_orders from sales;

-- q5. display all unique cities.
select distinct city from sales;

-- q6. display all unique product categories.
select distinct category from sales;

-- q7. calculate total sales.
select sum(sales_amount) as total_sales from sales;

-- q8. calculate average sales amount.
select avg(sales_amount) as average_sales from sales;

-- q9. find maximum and minimum sales amount.
select max(sales_amount) as maximum_sales, min(sales_amount) as minimum_sales from sales;

-- q10. display sales from highest to lowest.
select * from sales order by sales_amount desc;

-- q11. find all orders from delhi.
select * from sales where city = 'delhi';

-- q12. find orders where sales amount is greater than 50000.
select * from sales where sales_amount > 50000;

-- q13. find orders where payment mode is upi.
select * from sales where paymentmode = 'upi';

-- q14. find orders where sales amount is between 10000 and 50000.
select * from sales where sales_amount between 10000 and 50000;

-- q15. find products whose names start with s.
select * from sales where product like 's%';

-- q16. find orders from delhi, mumbai and chandigarh.
select * from sales where city in ('delhi', 'mumbai', 'chandigarh');

-- q17. find total sales city-wise.
select city, sum(sales_amount) as total_sales from sales group by city;

-- q18. find total revenue product-wise.
select product, sum(sales_amount) as total_revenue from sales group by product;

-- q19. find total sales category-wise.
select category, sum(sales_amount) as total_sales from sales group by category;

-- q20. count the number of orders for each payment mode.
select paymentmode, count(*) as total_orders from sales group by paymentmode;

-- q21. find total sales by each salesperson.
select sales_person, sum(sales_amount) as total_sales from sales group by sales_person;

-- q22. find average sales city-wise.
select city, avg(sales_amount) as average_sales from sales group by city;

-- q23. display cities where total sales are greater than 500000.
select city, sum(sales_amount) as total_sales from sales group by city having sum(sales_amount) > 500000;

-- q24. find the top 5 products based on total revenue.
select top 5 product, sum(sales_amount) as total_revenue from sales group by product order by total_revenue desc;

-- q25. find the salesperson with the highest total sales.
select top 1 sales_person, sum(sales_amount) as total_sales from sales group by sales_person order by total_sales desc;

-- q26. classify sales as high, medium or low.
select order_id, sales_amount, case when sales_amount > 50000 then 'high' when sales_amount >= 20000 then 'medium' else 'low' end as sales_category from sales;

-- q27. find orders where quantity is greater than 5.
update sales set quantity = null where quantity='not available';
select * from sales where quantity>5;

-- q28. check whether any duplicate order ids exist.
select order_id, count(*) as duplicate_count from sales group by order_id having count(*) > 1;

-- q29. find orders having sales greater than the overall average sales.
select * from sales where sales_amount > (select avg(sales_amount) from sales);

-- q30. find the second-highest distinct sales amount.
select max(sales_amount) as second_highest_sales from sales where sales_amount < (select max(sales_amount) from sales);

-- q31. find year-wise total sales.
select year(order_date) as sales_year, sum(sales_amount) as total_sales from sales group by year(order_date) order by sales_year;

-- q32. find year-wise and month-wise total sales.
select year(order_date) as sales_year, month(order_date) as sales_month, sum(sales_amount) as total_sales from sales group by year(order_date), month(order_date) order by sales_year, sales_month;

-- q33. rank cities based on total sales using a cte and dense_rank.
with citysales as (select city, sum(sales_amount) as total_sales from sales group by city) select city, total_sales, dense_rank() over (order by total_sales desc) as sales_rank from citysales;

-- q34. rank salespeople based on total sales using a cte and rank.
with personsales as (select sales_person, sum(sales_amount) as total_sales from sales group by sales_person) select sales_person, total_sales, rank() over (order by total_sales desc) as sales_rank from personsales;

-- q35. calculate the running total of sales by order date.
select order_id, order_date, sales_amount, sum(sales_amount) over (order by order_date, order_id rows between unbounded preceding and current row) as running_total from sales;

-- q36. create the customers table and insert customer details.
create table customers (customer_id int primary key, customer_name varchar(50), city varchar(50));

insert into customers (customer_id, customer_name, city) values (101, 'aman sharma', 'delhi'),(102, 'priya mehta', 'mumbai'), (103, 'rahul verma', 'chandigarh'), (104, 'neha gupta', 'pune'), (105, 'simran kaur', 'jaipur'), (106, 'rohan singh', 'panipat'), (107, 'ananya sharma', 'bengaluru'), (108, 'karan malhotra', 'ahmedabad'), (109, 'isha kapoor', 'hyderabad'), (110, 'arjun patel', 'chennai'), (111, 'meera joshi', 'kolkata'), (112, 'kabir anand', 'lucknow');

-- q37. create the customer_orders table and insert order details.
create table customer_orders (order_id varchar(20), customer_id int, product varchar(50), amount decimal(12,2));

insert into customer_orders (order_id, customer_id, product, amount) values ('ord-0001', 101, 'mobile phone', 204209.91), ('ord-0002', 102, 'marker set', 254.11), ('ord-0003', 103, 'marker set', 12996.72), ('ord-0004', 104, 'jeans', 27572.36), ('ord-0005', 105, 'shoes', 21382.30), ('ord-0006', 106, 'tablet', 215679.32), ('ord-0007', 107, 'laptop', 304190.66), ('ord-0008', 108, 'jeans', 15452.15), ('ord-0009', 109, 'pen pack', 10028.37), ('ord-0010', 110, 'laptop', 44487.06), ('ord-0011', 101, 'iron', 42131.47), ('ord-0012', 102, 'files', 25430.72), ('ord-0013', 103, 'microwave', 6036.40), ('ord-0014', 104, 'notebook', 18275.48), ('ord-0015', 105, 'printer paper', 27137.88), ('ord-0016', 106, 'handbag', 12228.66), ('ord-0017', 107, 'jeans', 54931.61), ('ord-0018', 108, 'mobile phone', 308464.15), ('ord-0019', 109, 'smartwatch', 101712.14), ('ord-0020', 999, 'handbag', 32322.89);

-- q38. display customer details along with their orders using inner join.
select customers.customer_id, customers.customer_name, customers.city, customer_orders.order_id, customer_orders.product, customer_orders.amount from customers inner join customer_orders on customers.customer_id = customer_orders.customer_id;

-- q39. display all customers, including those who have not placed any orders, using left join.
select customers.customer_id, customers.customer_name, customers.city, customer_orders.order_id, customer_orders.product, customer_orders.amount from customers left join customer_orders on customers.customer_id = customer_orders.customer_id;

-- q40. display customer names and their orders where the order amount is greater than 50000.
select customers.customer_name, customer_orders.order_id, customer_orders.product, customer_orders.amount from customers inner join customer_orders on customers.customer_id = customer_orders.customer_id where customer_orders.amount > 50000;