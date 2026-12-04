-- Sum all the country scores and make them in a group
--SELECT 
--	country, 
--	SUM (score) AS total_score
--FROM customers
--GROUP BY country

-- Group total number of cx in each country and total number of score and group them

SELECT 
	country, 
	SUM (score) AS total_score,
	COUNT (id) AS count
FROM customers
GROUP BY country


