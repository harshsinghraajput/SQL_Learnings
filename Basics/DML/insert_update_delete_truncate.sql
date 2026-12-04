--									INSERT
--INSERT INTO customers
--VALUES(8 , 'Harsh' , NULL , 200),
--(9 , 'Helli' , NULL , NULL),
--(10 , 'Bull' , NULL , NULL)

--select * from customers

----------------------------------------------------------------------------------
--									UPDATE

--UPDATE customers
---- score = 0 this will update all the scores to 0
--SET score = 0
--WHERE id = 6 -- because of this we are able to specify about where we have to put 0

-- Before executing the above code first for the safety
--select * 
--from customers
--where id  = 6 
-- check that is this the correct row we are pointing out


-- Change the score of 10 to 0 and country to UK 
--UPDATE customers
--SET score = 0 , country = 'UK'
--WHERE id = 10

--select * from customers
--WHERE id = 10

-- UPDATE ALL CX WITH NULL SCORE TO 0
--UPDATE customers
--SET score = 0
--WHERE score is null

----------------------------------------------------------------------------------
--									DELETE

-- DELETE ALL ROWS WHOSE ID IS > 5
--delete from customers
--where id > 5

--select * from customers

-- Delete all the data from the persons table no the whole table
--delete from customers -- In this rows in which code affected shows

--truncate table persons -- In this commands complete shows