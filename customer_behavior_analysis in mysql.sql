select*from customer limit 20;
/* 1.what is the total revenue of male and female?*/  
select gender,sum(purchase_amount) as total_revenue from customer group by gender;
-- 2.which customer used discount but still purchased more than avg purchase amount?
 select customer_id, purchase_amount as pur_more_than_avg from customer 
 where discount_applied ='Yes' and purchase_amount>=(select avg(purchase_amount) from customer);
 -- 3.which are the top 5 products with highest average review rating? 
 select item_purchased,round(avg(review_rating),2) as avg_rating from customer 
 group by item_purchased
 order by avg_rating desc limit 5;
 
-- #(using window function)  select item_purchased, review_rating, avg(review_rating) over (partition by item_purchased ) as avg_rating from customer;
-- 4.compare the avg purchase amounts between standard and express shipping? 
select avg(purchase_amount) as amt_spend, shipping_type from customer where (shipping_type='Express' or shipping_type='Standard') group by shipping_type;
-- select round(avg(purchase_amount),2) as amt_spend, shipping_type from customer where shipping_type in ('Express','Standard') group by shipping_type;

-- 5.do subscribed customer spend more? compare avg spend and total revenue between sub and non-sub 
select subscription_status,round(avg(purchase_amount),2) as avg_spend ,count(customer_id) as customer_count,
round(sum(purchase_amount),2) as total_revenue from customer group by subscription_status order by avg_spend,total_revenue desc;

-- 6. which 5 prod have the highest percentage of purchases with disc applied?
/* select item_purchased,round(avg(discount_applied='Yes')*100,2) as discount_rate
 from customer group by item_purchased order by discount_rate desc limit 5; */
  select item_purchased , round(100*sum(case when discount_applied='Yes' then 1 else 0 end) /count(*),2) as discount_rate
  from customer group by item_purchased order by discount_rate desc limit 5;
  -- 7. segment customer into new,returning and loyal based on their previous purchases and show count of each purchases
 /* select 
  case
  when previous_purchases = 1 then 'New'
  when previous_purchases between 2 and 10 then 'returning'
  when previous_purchases >10 then 'loyal'
  end as customer_segmentation,
  count(*) as no_of_customer
  from customer group by customer_segmentation  order by no_of_customer ; */
  
 with customer_segmentation1 as (
 select 
 case
  when previous_purchases = 1 then 'New'
  when previous_purchases between 2 and 10 then 'returning'
  when previous_purchases >10 then 'loyal'
  end as customer_segmentation
  from customer
  
  ),
  customer_segment as (
  select customer_segmentation , count(*) as no_of_customer from customer_segmentation1
  group by customer_segmentation 
  order by no_of_customer 
  )
  select * from customer_segment;
  
  -- 8.what are the top 3 most purchased products with each category?
  with pur_category as (
  select item_purchased,category,count(customer_id) as no_of_customer,
  row_number() over (partition by category order by count(customer_id) desc) as rank_purchase
  from customer
  group by item_purchased,category
  )
  select item_purchased,category,no_of_customer,rank_purchase from pur_category where rank_purchase<=3;
  
  -- 9. are customers who are repeat buyers (more than 5 prev perchases) are likely to subscribe?
  select subscription_status,count(customer_id) as repeated_cust from customer where
   previous_purchases >5 
  group by subscription_status;

-- 10. what is the revenue contributed by each age group?
 select age_category, sum(purchase_amount) as revenue
 from customer
 group by age_category
 order by revenue desc;
 
 /*select age_category, sum(purchase_amount) as revenue,row_number()
 over (partition by age_category order by sum(purchase_amount) ) as revenue_num
 from customer
 group by age_category;*/
 
 -- 11.which season generate the most revenue and which product category leads in each season?
 
 with seasonal_category as (
 select season,category,sum(purchase_amount) as total_revenue ,
 rank() over(partition by season order by sum(purchase_amount)desc) as season_rank
 from customer group by season,category)
 
 select season,category as top_category , total_revenue from seasonal_category where season_rank=1
 order by total_revenue desc;
 
 -- 12. top 5 highest revenue location?
 select location,sum(purchase_amount) as tot_revenue from customer
 group by location order by tot_revenue desc limit 5;
 
 select location,count(customer_id) as tot_cust,sum(purchase_amount) as tot_revenue,
 round(avg(purchase_amount),2) as avg_spent from customer group by location 
 order  by  tot_revenue desc limit 5;

-- 13. does purchase frequency correlate with high spend or rating ?
/*select  frequency_of_purchases,purchase_frequency_days,count(customer_id) as tot_cust,
round(avg(purchase_amount),2) as avg_spent,round(avg(review_rating),2) as avg_rating
from customer
group by frequency_of_purchases,purchase_frequency_days
order by purchase_frequency_days asc;*/

with correlation as (
select  frequency_of_purchases,purchase_frequency_days,count(customer_id) as tot_cust,
round(avg(purchase_amount),2) as avg_spent,round(avg(review_rating),2) as avg_rating
from customer
group by frequency_of_purchases,purchase_frequency_days
)
select frequency_of_purchases,purchase_frequency_days,tot_cust,avg_spent,round(avg_spent-avg(avg_spent)over(),2) as effect_on_avg_spend_corresponding_to_overall_avg,
round(avg_rating-avg(avg_rating)over(),2) as effect_on_avg_rating_corresponding_to_overall_rating
from correlation order by purchase_frequency_days asc;


-- 14. payment method preferemce based on age group?

with pref_payment_method as(
select age_category,payment_method,dense_rank() over(partition by age_category order by count(payment_method)) as tot_count
from customer
group by age_category,payment_method)

select age_category,payment_method as prefered_payment_method  from pref_payment_method where tot_count=1 
group by age_category,payment_method;