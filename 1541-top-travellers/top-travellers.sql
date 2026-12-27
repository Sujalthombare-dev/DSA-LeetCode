-- Write your PostgreSQL query statement below
WITH dat AS (
    SELECT 
        r.user_id, 
        COALESCE(SUM(r.distance), 0) AS travelled_distance
    FROM Rides r
    GROUP BY r.user_id
)
select u.name,coalesce(d.travelled_distance,0) as travelled_distance
from Users u
left join  dat d
on u.id=d.user_id
order by travelled_distance desc ;
