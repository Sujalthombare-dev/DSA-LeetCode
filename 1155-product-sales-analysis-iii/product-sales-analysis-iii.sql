-- Write your PostgreSQL query statement below
with fy as(
    select product_id,min(year) as F1 from Sales group by product_id 
)
select s.product_id,s.year as first_year,s.quantity,s.price from Sales s
join fy f
on s.product_id=f.product_id
where s.year=f.F1 and s.product_id=f.product_id;