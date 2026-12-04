create database ocean_db;

use ocean_db;

-- Parent Table
create table Species(
	SpeciesID INT PRIMARY KEY,
	SpeciesName VARCHAR(50)
);

INSERT INTO Species 
values(1 , 'Cat Fish'),(2,'Shark'),(33,'Whale')

--Child Table
create table child_fish(
	fishID int identity(1,1) primary key,
	FishName varchar(30),
	Email varchar(100) unique,
	SpeciesID INT,
	FOREIGN KEY (SpeciesID) references Species(SpeciesID)
);

insert into child_fish(FishName,Email , SpeciesID)
values ('Bubble' , 'bubble@email.com' , 1),
('Nobbi' , 'nobi@email.com' , 2), 
('Dupi' , 'dupi@email.com' , 33)

insert into child_fish(FishName,Email , SpeciesID)
values('nu' , 'nu@email.com' , NULL)

select * from child_fish