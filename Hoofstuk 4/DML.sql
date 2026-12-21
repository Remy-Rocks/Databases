-- DML instructies

-- (READ) Select
-- (CREATE) Insert
-- (UPDATE) Update
-- (DELETE) DELETE


-- Insert

-- Voeg volgende uitgevers toe McGraw Hill en Van Duuren Media

select *
from Publishers

insert into Publishers(publisherId, publisher)
values(20,'Mc Graw Hill'),(21,'Van Duuren')

delete from Publishers
where publisherId = 2

-- Voeg een uitlening toe voor boekid 2 en customerid 1

select *
from Lendings

insert into Lendings(lendingId, bookId, customerId, lendingDate)
values(50,2,1,'2015-01-01')

insert into Lendings(lendingId, customerId, bookId,lendingDate) 
values (51,1,2,'2016-01-01')

insert into Lendings(lendingDate, customerId,bookId, lendingId)
values ('2016-11-01',100,1,53)

-- Voeg een klant toe zonder woonplaats
insert into Customers(customerId, lastname, firstname, residence)
values(30,'De Donker','Bob',null)

select *
from Customers


-- Voeg een auteur toe
insert into Authors(authorId, lastname, firstname)
values(30,'Dusan','Petkovic')

insert into Books(bookId, authorId,title, categoryId, publisherId)
values (80,30,'SQL for beginners',3,20)

select *
from Books


-- Update

select *
from Customers


update Customers
set residence = 'De Haan'
where customerId = 10

update Customers
set lastname= 'Arno',firstname= 'bob'
where customerId = 10

--Verhoog de lendingdate met 5 dagen voor klant met id 3
update Lendings
set lendingDate = dateadd(day ,5,lendingDate)
where customerId = 3

select *
from Lendings

update Books
set yearPublication = yearPublication +1
from Books B
join Categories C on B.categoryId = C.categoryId
where category = 'wetenschappelijk'



-- DELETE

-- Verwijder het boek met id 10

delete from Books
where bookId = 10

-- Verwijder de auteurs die geen boeken hebben in mijn bibliotheek
delete from Authors
where authorId not in (select authorId from Books)





use Firm

-- 1. Geef de werknemers met het laagste salaris.
select *
from Employees
where salary = (select min(salary)
                from Employees)


-- 2. Geef de vestigingen die niet voorkomen in de werknemerstabel.
select *
from Branches
where branchName not in (select branchName
                    from Employees)

-- 3. Geef de analisten die het meest verdienen.
select *
from Employees
where functionName = 'Analist' and salary = (select max(salary)
                                             from Employees
                                             where functionName = 'Analist')



-- 4. Geef per vestiging het aantal werknemers dat kan vervangen worden.

select branchName,count(*) as amount
from Employees
where employeeNumber in (select employeeNumber
                         from Replacements)
group by branchName
-- 5. Geef per vestiging het aantal werknemers dat niet vervangen kan worden.
select branchName,count(*) as amount
from Employees
where employeeNumber not in (select employeeNumber
                             from Replacements)
group by branchName

use MyBooks
-- 6. Welke uitgevers (Publishers.*) hebben geen boek uitgegeven? Sorteer alfabetisch op
-- uitgeversnaam.
select *
from Publishers
where publisherId not in (select publisherId
                          from Books)
order by publisher

-- 7. Geef de gegevens van de duurste boeken. Vermeld ook de gegevens van de uitgever
-- bij deze boeken.
select Books.*,Publishers.*
from Books
join Publishers  on Books.publisherId = Publishers.publisherId
where price = (select max(price)
                 from Books)
order by title
-- 8. Welke auteurs (Authors.*) staan met meer dan 1 boek in de databank? Sorteer
-- alfabetisch op familienaam en voornaam.
select *
from Authors
where authorId in (select authorId
                  from BooksAuthors
                  group by authorId
                  having count(*) > 1)
order by lastname,firstname

-- 9. Welke boeken (Books.*) hebben meer dan 1 auteur? Sorteer alfabetisch op titel.
select *
from Books
where bookId in (select bookId
                 from BooksAuthors
                 group by bookId
                 having count(*) > 1)
order by title
-- 10. Geef de uitgevers (uitgevers.*) samen met de gegevens van de auteur(s) (auteurs.*)
-- die een boek bij hen uitgegeven hebben. Enkel de uitgevers die meer dan 1 boek
-- hebben uitgegeven worden weergegeven in de lijst. Sorteer op uitgever en naam van
-- de auteur.
select distinct P.*,A.*
from Publishers P
join Books B on P.publisherId = B.publisherId
join BooksAuthors BA on B.bookId = BA.bookId
join Authors A on BA.authorId = A.authorId
where P.publisherId in (select publisherId
                        from Books
                        group by publisherId
                        having count(*) > 1)
order by publisher,lastname,firstname

use Firm

-- 1. Geef van alle vestigingen alle gegevens samen met het aantal werknemers uit die
-- vestiging. Zorg dat de lijst gesorteerd wordt volgens dalend aantal werknemers. Indien
-- er vestigingen zijn met hetzelfde aantal werknemers, sorteer deze alfabetisch op plaats
-- (location).
select *, (select count(*)
           from Employees
           where Employees.branchName = Branches.branchName) as amount
from Branches
order by amount desc, location

-- 2. Geef de gegevens van de werknemers die kunnen vervangen worden door een
-- werknemer met een andere functie. Sorteer volgens werknemersnummer.
select *
from Employees E





































use MyBooks

select *
from Books