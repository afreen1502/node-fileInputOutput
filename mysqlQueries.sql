-- MAC installation guide: https://www.google.com/search?q=INSTALL+MYSQL+ON+MAC+MACHINE&oq=INSTALL+MYSQL+ON+MAC+MACHINE&gs_lcrp=EgZjaHJvbWUyBggAEEUYOTIICAEQABgWGB4yCAgCEAAYFhgeMgoIAxAAGAoYFhgeMgoIBBAAGAoYFhgeMg0IBRAAGIYDGIAEGIoFMg0IBhAAGIYDGIAEGIoFMg0IBxAAGIYDGIAEGIoFMgoICBAAGKIEGIkFMgoICRAAGKIEGIkF0gEINzM1N2owajSoAgKwAgHxBb6dTaS2Y6Fb&sourceid=chrome&ie=UTF-8#fpstate=ive&vld=cid:261b4298,vid:ODA3rWfmzg8,st:0

-- REPL -  Read Evaluate Print Loop

-- MYSQL - case insensitive

create database filmdb;
show databases;
DROP DATABASE FILMDB;
show databases;

create database filmdb;
use filmdb;
create table Movies (name varchar(50), rating integer);
desc movies;

insert into movies(rating, name) values(1,'abc');
insert into movies(rating, name) values(3,'pqr'),(2, 'xyz');
select * from movies;
select name from movies;
select rating from movies;
select * from movies where rating > 1;
insert into movies(rating, name) values(4,'rrr');
delete from movies where rating = 4;
update movies set rating = 4 where rating =2;
drop table movies;
show tables;

-- string matching 
use filmdb;
show tables;
drop table actors;
create table Actors (name varchar(50), gender varchar(10), charges integer, id integer);
insert into actors values('sharukh khan', 'm',1000000, 1);
insert into actors values('salman khan', 'm',1030000, 2);
insert into actors values('khan Azeem', 'm',90000, 3);
insert into actors values('khan Azeem zahidi', 'm',102000, 3);
select * from actors;
select * from actors where name like '%khan';
select * from actors where name like 'khan%';
select * from actors where name like '%khan%';
show databases like '%schema%';
select * from actors order by charges;
select * from actors order by charges desc;
select * from actors where name like '%khan' order by charges desc;
select * from actors where name like '%khan' order by name desc;
select * from actors where name like 'kh%' order by name, charges desc; -- to resolve conflict if name is same then sort based on charges in desc order

-- pagination
select * from actors limit 3 offset 1;

-- alias
select name as fullname from actors;

-- primary key [non null, unque value]
drop table actors;
create table Actors (firstname varchar(50), lastname varchar(50),gender varchar(10), networth integer, id int NOT NULL AUTO_INCREMENT PRIMARY KEY);
desc actors;
insert into actors(firstname, lastname,gender,networth) values('salman', 'khan','m',1000000);
insert into actors(firstname, lastname,gender,networth) values('sharukh', 'khan','m',1300000);
insert into actors(firstname, lastname,gender,networth) values('rekha', '','m',300000);
select * from actors;

-- alter table , db, table column(add , drop , update)
alter table actors add dob datetime;
alter table actors drop dob;

-- distinct values
select  distinct lastname from actors;

-- join (inner join), left outer join, right outer join
-- join on commoin column i.e primary key in 1 table and foreign key in another table.

-- aggregator functions
select count(*) from actors;
select count(distinct firstname) from actors;
select max(networth) from actors;
select min(networth) from actors;
select avg(networth) from actors;
select sum(networth) from actors;

-- group by - one ans per group
select lastname, count(*) from actors group by lastname;
select lastname, count(*) as count_lastname from actors group by lastname order by count_lastname desc;


-- having clause used with group by instead of where clause
select lastname, count(*) from actors group by lastname having lastname='khan' or lastname='shekh';