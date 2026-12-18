-- Write your PostgreSQL query statement below
with t_sal as (
    select 
    d.name as Department,
    e.name as Employee,
    e.salary as Salary,
    dense_rank() over(partition by d.name
    order by e.salary desc) as Ranking
    from Employee e 
    left join Department d
    on e.departmentId=d.id
)

select Department ,Employee,Salary from t_sal
where Ranking<=3;

