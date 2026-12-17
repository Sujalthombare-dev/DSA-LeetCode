-- Write your PostgreSQL query statement b
with max_sal as (
select departmentId as dept_id,max(salary) as maximum from Employee
group by departmentId )

select d.name as Department ,e.name as Employee,e.salary as Salary from Employee e
join Department d
on e.departmentId=d.id
join max_sal m
on e.departmentId=m.dept_id
where e.salary=m.maximum;
