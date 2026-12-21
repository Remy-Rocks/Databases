use Firm
-- 1. Geef de werknemers met het laagste salaris.
select *
from Employees
where salary = (select MIN(salary)
                from Employees)
-- 2. Geef de vestigingen die niet voorkomen in de werknemerstabel.
select *
from Branches
where branchName not in (select branchName
from Employees)
-- 3. Geef de analisten die het meest verdienen.
select employeeName,salary
from Employees
where functionName='analist' and salary = 
                                 (select MAX(salary)
                                             from Employees
                                             where functionName = 'analist')
select top 1 with ties *
from Employees
where functionName = 'analist'
order by salary desc
-- 4. Geef per vestiging het aantal werknemers dat kan vervangen worden.
select branchName, count(*) numberOfEmployees
from Employees e
where employeeNumber in (select employeeNumber
                         from Replacements)
group by branchName;

select branchName, count(*)
from Employees e
join Replacements r on e.employeeNumber = r.employeeNumber
group by branchName

-- 5. Geef per vestiging het aantal werknemers dat niet vervangen kan worden.
select branchName, count(*) canNotBeReplaced
from Employees e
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
select *
from Books B
join Publishers P on B.publisherId = P.publisherId
where price = (select max(price)
               from Books)
-- 8. Welke auteurs (Authors.*) staan met meer dan 1 boek in de databank? Sorteer
-- alfabetisch op familienaam en voornaam.
select *
from Authors
where authorId in (select authorId
                  from BooksAuthors
                  group by authorId
                  having count(*) > 1)


select authorId,count(*)
from BooksAuthors
group by authorId
having count(*) > 1
-- 9. Welke boeken (Books.*) hebben meer dan 1 auteur? Sorteer alfabetisch op titel.
select *
from Books
where bookId in (select bookId
                   from BooksAuthors
                   group by bookId
                   having count(Books.bookId) > 1)
-- 10. Geef de uitgevers (uitgevers.*) samen met de gegevens van de auteur(s) (auteurs.*)
-- die een boek bij hen uitgegeven hebben. Enkel de uitgevers die meer dan 1 boek
-- hebben uitgegeven worden weergegeven in de lijst. Sorteer op uitgever en naam van
-- de auteur.

select distinct P.*,A.*
from Publishers P
join Books B on P.publisherId = B.publisherId
join BooksAuthors BA on B.bookId = BA.bookId
join Authors A on A.authorId = BA.authorId
where P.publisherId in (select publisherId
                        from Books
                        group by publisherId
                        having count(*) > 1)
order by publisher, lastname,firstname


select *
from Publishers
