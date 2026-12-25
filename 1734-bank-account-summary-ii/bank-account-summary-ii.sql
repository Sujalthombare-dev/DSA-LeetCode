-- Write your PostgreSQL query statement below
with acc as (
    select t.account,sum(t.amount) as balance from Transactions t
    group by t.account
    having sum(t.amount)>10000
)
select u.name,a.balance from Users u
join acc a
on u.account=a.account;
