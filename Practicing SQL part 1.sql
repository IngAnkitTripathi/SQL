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

Select 
Country, Sum(Score) AS TotalScore
from customers
Group by Country
HAVING SUM(Score) >= 800

------ USE OF WHERE AS WELL 

/*If you want to filter the data before aggregation use where 
example

select 
	country , 
	sum(score)

FROM  customers 
WHERE  score> 400

Group by  Country
Having Sum(Score)> 800

otherwise use having */

select 
	country , 
	sum(score)

FROM  customers 
WHERE  score> 400

Group by  Country
Having Sum(Score)> 800


/*
Question: 
Find the average score for each country considering only customers with a score not equal to 0

and return only those countries with an average scoore greater than 430
*/

Select 
	AVG(Score) As AverageScore, 
	country

FROM customers
Where Score != 0 

Group by country
Having AVG(Score) > 430

-----USE OF DISTINCT-----------
-----REMOVES duplicates------------
----Dont use distinct unless necessary , it slows down the query----
----Expensive operation------


Select DISTINCT country from customers 

----top or limit----

Select * from customers
where 1 = 1


Select Top 2 * from customers 
order by Score ASC


select * from Orders

Select Top 2 * 
from Orders 
Order by order_date DESC

--------------------------------------------- 1: 23: 16 ----------------
--starting again 
