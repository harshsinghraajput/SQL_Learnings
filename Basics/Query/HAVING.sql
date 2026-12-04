/* 
Find the average score of the country
Considering only cx whose score is greater than 0 and 
return only those countries whole avg score is greater than 430
*/
SELECT 
	country,
	AVG (score) AS average_score
FROM customers
WHERE score != 0
GROUP BY country
HAVING AVG(score) > 430