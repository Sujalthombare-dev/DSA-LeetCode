CREATE OR REPLACE FUNCTION NthHighestSalary(N INT) RETURNS TABLE (Salary INT) AS $$
BEGIN
  RETURN QUERY (
    
    
with high_sal as(
        select e.salary, dense_rank() over(order by e.salary desc) as rank from Employee e
    )
    select h.salary from high_sal h where rank=N limit 1
      
  );
END;
$$ LANGUAGE plpgsql;