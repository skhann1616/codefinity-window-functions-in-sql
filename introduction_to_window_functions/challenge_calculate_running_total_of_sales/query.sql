-- Write your code here
select employee_id,sale_id,sale_date,amount,
sum(amount) over(partition by employee_id order by sale_date,sale_id)  as running_total
from sales