create database Walmart;
show databases;

use Walmart;
show tables;
select * from walmart 
limit 10;

select count(*) from walmart;
select distinct payment_method from walmart;

select payment_method,count(*) 
from walmart
group by payment_method;

SELECT COUNT(DISTINCT Branch) AS Total_Distinct_Branches
FROM walmart;

select max(quantity)from walmart;

##Find different payment method and number of transaction  number of quanty sold
select payment_method, count(*)  as totpayment,
sum(quantity)as tot_quantity
from walmart
group by payment_method 
order by totpayment desc;

####identify the highest rated category in each branch,displaying the branch,category avg rating
select * from
(
select Branch,category,
avg(rating)as avg_rating,
rank()over(partition by Branch order by avg(rating) desc)as rnk
from walmart
group by Branch,category
order by Branch) as ranked_data
where rnk=1;

###identify the busiests day fro each branch based on the number of transactions
select * from
(SELECT
    branch,
    DATE_FORMAT(
        STR_TO_DATE(date, '%d/%m/%y'),'%W') AS day_name,
    COUNT(*) AS no_transactions,
    rank()over(partition by branch order by count(*) desc) as rnk
FROM walmart
GROUP BY branch,day_name
)as rank_transaction_data
where rnk =1;

####calculate total quantity of items  sold per payment method.list payment method and total qntyt

select payment_method,
sum(quantity) as total_quantity
from walmart 
group by payment_method;


###Determine the average,minimum and maximum rating of products for each city.list the city,aeragr rating min rating and max raating

select city,category,
min(rating) as min_rating,
max(rating) as max_rating,
avg(rating) as avg_rating
from walmart
group by city,category;

select * from walmart;
##calculate the total profit for each category by consiering total_profit as(unit_prie*qunatity*profit_margint).list category and totalprofit, ordred from highest to lowest profit

select category,sum(total_amount* profit_margin) as profit,
sum(total_amount)as total_revnue,
dense_rank()over(order by sum(total_amount* profit_margin)desc)as cat_rank
from walmart
group by category;

##detemine most common payment method fpr each branch.display branch and preffered payment_method
with rnk_tble as
(
select Branch,payment_method,
count(*) as tot_count,
rank()over(partition by Branch order by count(*)desc)as rnk
from walmart
group by Branch,payment_method)
select * from rnk_tble
where rnk =1;

##categorize sales into 3 groups morning,afternoon evenin find out each of the  shift and number of invoices
with rnk_sale as(
SELECT Branch,
    CASE
        WHEN HOUR(time) < 12 THEN 'Morning'
        WHEN HOUR(time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS day_time  ,
    count(distinct invoice_id) as tot_invoice,
    dense_rank()over(partition by Branch order by count(distinct invoice_id)desc)as rnk
FROM walmart
GROUP BY Branch,day_time
order by branch,tot_invoice desc)
select * from rnk_sale
where rnk=1;


#9.identify the 5 branch with hifhest decrese ratio  in revenvue compare to last year (current year 2023 and last year 2022)
##formula-> Revenue_Decrease_Ratio=lastY_rev - curntY_rev/lstY_rev*10

SELECT
    EXTRACT(YEAR FROM STR_TO_DATE(date, '%d/%m/%y')) AS year
FROM walmart;

##for 2022 revenue
with revenue_2022 as(
select Branch,sum(total_amount)as revenue
from walmart
where extract(year from str_to_date(date, '%d/%m/%y'))=2022
group by Branch),

revenue_2023 as
(
select Branch,sum(total_amount)as revenue
from walmart
where EXTRACT(YEAR FROM STR_TO_DATE(date, '%d/%m/%y'))=2023
group by Branch
)
select 
ls.Branch,
ls.revenue as last_year_revenue,
cs.revenue as cr_year_revenue,
round(CAST((ls.revenue - cs.revenue) AS DECIMAL(10,2))/ CAST(ls.revenue AS DECIMAL(10,2)) * 100,2)as decrease_ratio
from revenue_2022 as ls
join 
revenue_2023 as cs
on ls.Branch=cs.Branch
where ls.revenue >cs.revenue
order by decrease_ratio desc;
