-- Write your PostgreSQL query statement below
select product_id from Products p1 
where
p1.low_fats='Y' and p1.recyclable='Y';