 ------------------Practice of SQL -------------

---------------Beginner to Advanced------------------------

Select Top 100 * 
FROM AdventureWorksDW2025.dbo.DimCustomer

---- To check detail ALT and F1 

Select * from MyDatabase.dbo.customers


/* this is a multi line comment */

select * from customers
select * from orders

Select id, first_name from customers

Select order_id, customer_id from orders


Select first_name, country  from customers where score >= 500


-------------not equal to 0 ----------


select *  from customers 
Where score > 0

-- OR

Select * from customers 
where score != 0

---------- Customers must be from Germany 

Select id, first_name, score from customers where country = 'Germany'

Select id, first_name, score from customers where country like 'G%'

Select id, first_name, score from customers where country in ('Germany')

/* Sort 
note: default is asc
*/

Select id, first_name, score from customers where country like 'G%'
order by score DESC


select * from customers 
order by score desc 

select id, first_name, score from customers
order by score asc

-------NESTED SORTING -----
---only makes sense if there are duplicates-----


select * from customers 
order by country ASC , Score DESC


---- Getting all the customers by country asc and score desc or highest score amongst them

select * from customers 
order by country ASC , Score DESC

----


/* Group by */

-- combines rows with the same value 
-- aggregates a column by another column 


--- example total score by country 

Select 
	Country,
	SUM(Score) As TotalScore
from customers 
group by country 

---Aggregate function 
--when using group by make sure either the column is in an aggregate function like sum(here)
--or is used with group by like group by country, score

Select 
Country, 
Count(*) As NumberofRecords
FROM customers
group by country 


-- total score and total number of customers in each country 

select 
SUM(score) As totalScore, 
count(id) AS TotalNumberofCustomers,
country
from customers
group by country


-----USE OF HAVING--------------------------------
---Can be only use with group by -----------







