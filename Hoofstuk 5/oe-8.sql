use Firm

-- 1.
-- a) Schrijf een view vRepsNoReplacement die het nummer, de naam, het salaris en de
-- vestiging (branchName) weergeeft van de vertegenwoordigers die geen vervanging
-- uitvoeren.
create view vRepsNoReplacement
as
select E.employeeNumber,E.employeeName,E.salary,E.branchName
from Employees E
where E.employeeNumber not in (select R.replacementNumber
from Replacements R)

select *
from vRepsNoReplacement
    
    
-- b) Test de view door ze te gebruiken in een SELECT-statement. Geef enkel de naam van
-- de vertegenwoordigers die geen vervanging uitvoeren.
-- c) Gebruik de view in een query om ook de organizationCode van de vertegenwoordigers
-- die geen vervanging uitvoeren weer te geven. Geef naam, vestiging (BranchName) en
-- organizationCode.
-- d) Gebruik het ALTER VIEW-statement om de view aan te passen en ervoor te zorgen
-- dat enkel díe vertegenwoordigers getoond worden die geen vervanging uitvoeren én
-- die een salaris hebben tussen de 40000 en 70000 Euro. Zorg er ook voor dat er bij een
-- update van gegevens via deze view een controle uitgevoerd wordt op de voorwaarden.
-- e) Voer een update door via bovenstaande view. Wijzig het salaris naar 71000 bij de
-- werknemers die 66000 verdienen. Wat gebeurt er en waarom?



create database GradTest

-- Wijzigen
alter database GradTest
modify name = GradDataBase

-- Verwijderen van database
drop database GradDataBase

use GradTest

drop database GradTest

use master

create database GradTest
alter database GradTest 
set single_user with rollback immediate

drop database GradTest

create database GradDataBase

use GradDataBase

-- Aanmaken tabellen

create table Students(
    studentId uniqueidentifier,
    lastname varchar(50),
    firstname nvarchar(50),
    dateOfBirth date,
    registrationfee smallint)

select *
from Students

-- Data toevoegen

insert into Students(studentId, lastname, firstname, dateOfBirth, registrationfee)
values (newid(),'Delange','Pieten','1992-05-11',500)

-- Constraints
-- Default
-- Not Null
-- Primary Key
-- Foreign Key
-- Unique
-- Check

drop table Students

create table Students(
    studentId uniqueidentifier default newid() primary key,
    lastname nvarchar(50) not null,
    firstname nvarchar(50)not null,                     
    dateOfBirth date,
    registrationfee smallint default 400 not null
    constraint pk_Students primary key(studentId)
    )

insert into Students(studentId, lastname, firstname, dateOfBirth, registrationfee)
values (newid(),'Delange','Pieten','1992-05-11',600)


select *
from Students

-- Student - Department
-- Eerst department aanmaken
-- Dan student met verwijzing naar Depid

-- create table Departments(
--     DepartmentId int identity primary key,
--     DepartmentName
-- )


use Firm
-- Voeg de werknemer 30, Roovers, A1, Programmeur, 35000, Technica toe
insert into Employees(employeeNumber,employeeName,organizationCode,functionName,salary,branchName)
values (30,'Roovers','A1','Programmeur',35000,'Technica')



-- Voeg de werknemers uit Firm toe aan de auteurstabel uit MyBooks.
use MyBooks
insert into Firm.dbo.Employees



select *
from Students S
where paid
