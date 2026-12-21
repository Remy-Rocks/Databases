use Firm
-- 1. Geef een overzicht van de vestigingen (Branches) met de werknemers (Employees)
-- die er werken. Sorteer de lijst alfabetisch op vestigingsnaam en binnen elke vestiging
-- alfabetisch op werknemersnaam.
select *
from Branches B
join Employees E on B.branchName = E.branchName
order by B.branchName,employeeName

select B.branchName,count(employeeNumber) numberOfEmployees
from Employees E
join Branches B on B.branchName = E.branchName
group by B.branchName

-- 2. Geef een lijst van de werknemers die overbetaald zijn (meer verdienen dan het
-- maximumsalaris van hun functie). Sorteer de lijst volgens dalend salaris.
select E.*
from Employees E
join Functions F on F.functionName = E.functionName
where salary > maximumSalary
order by salary desc
    
-- 3. Geef een lijst van de werknemers die overbetaald zijn. Geef bij elke overbetaalde
-- werknemer ook de gegevens van de vestiging waar hij werkt. Sorteer de lijst volgens
-- dalend salaris.

select E.*,B.*
from Employees E
join Functions F on F.functionName = E.functionName
join Branches B on B.branchName = E.branchName
where salary > maximumSalary and location = 'antwerpen'
order by salary desc 
    
-- 4. Bereken voor elke werknemer het verschil van zijn salaris met het overeenkomstig
-- (volgens de functie) minimumsalaris. Geef het nummer van de werknemer, de naam
-- van de werknemer, het salaris, het minimumsalaris van zijn functie en het positieve of
-- negatieve verschil. Sorteer de lijst op het berekende verschil en daarna op naam.
select employeeNumber,employeeName,salary - minimumSalary salary,(salary - minimumSalary) diffSalary
from Employees E
join Functions F on F.functionName = E.functionName
order by  diffSalary, employeeName

    
-- 5. Idem vorige oefening, maar nu met uitzondering van de rijen waarin het salaris
-- hetzelfde is als het minimumsalaris.

select employeeNumber,employeeName,salary - minimumSalary salary,(salary - minimumSalary) diffSalary
from Employees E
    join Functions F on F.functionName = E.functionName
where salary != minimumSalary
order by  diffSalary, employeeName
    
-- 6. Welke vestigingen zijn in dezelfde plaats gelegen? Plaats de vestigingen per 2 en geef
-- telkens de naam van de vestiging en de plaats.
select B1.branchName,B1.location,B2.branchName
from Branches B1
join Branches B2 on B1.location = B2.location
where B1.branchName < B2.branchName
order by B1.branchName
-- 
-- 7. Geef alle gegevens van de werknemers die vervangen kunnen worden. Sorteer op
-- werknemersnaam.
select E.*
from Replacements R
join Employees E on E.employeeNumber = R.employeeNumber
order by employeeName

-- 8. Geef een alfabetische lijst van alle analisten uit het department Verkoop.
select E.*
from Branches B
join Employees E on E.branchName = B.branchName
where functionName = 'analist' and department = 'verkoop'
order by employeeName
-- 9. Geef alle vestigingen met de werknemers. Merk op: er zijn vestigingen die nog geen
-- werknemers hebben: ook dat moet blijken uit de lijst. Sorteer de lijst alfabetisch op
-- vestigingsnaam en binnen elke vestiging alfabetisch op werknemersnaam.

select *
from Branches B
left join Employees E on E.branchName = B.branchName
order by B.branchName, employeeName
    
-- 10. Geef de vestigingen waarin geen enkele werknemer werkt.

select B.*
from Branches B 
left join Employees E on E.branchName = B.branchName
where employeeName is null 
    
-- 11. Geef per location het aantal werknemers dat overbetaald wordt (meer verdient dan het
-- overeenkomstige maximumsalaris).

select b.location,count(*) numberOfEmployees
from Employees e
join Functions f on f.functionName = e.functionName
join Branches b on b.branchName = e.branchName
where salary > maximumSalary
group by b.location

-- Toon alle branches met het aantal werknemers,
-- ook als er geen werknemers zijn moet dit worden weergegeven
select b.branchName,count(employeeNumber) as numberOfEmployees
from Branches b
left join Employees e on e.branchName = b.branchName
group by b.branchName


-- 12. Geef een lijst van de boeken met de gegevens van de uitgever
-- (books en publishers. *) Sorteer op boeknummer
use MyBooks

select B.*, p.*
from Books B
join Publishers p on p.publisherId = B.publisherId
order by bookId

--13. Geef een lijst van de boeken met de auteurs(s)
-- (Books.* en Authors.*). Sorteer op boeknummer en auteurnummer.

select b.*,a.*
from Books b
join dbo.BooksAuthors ba on b.bookId = ba.bookId
join Authors a on a.authorId = ba.authorId
order by b.bookId,a.authorId

-- 14. Geef een lijst van de boeken met de auteurs(s)
-- books.* en authors.*). Geef enkel de boeken waarvoor
-- de prijs maximaal 20 euro is. Sorteer op boeknummer en auteurnummer.

select b.*, a.*
from Books b
join BooksAuthors ba on ba.bookId = b.bookId
join Authors a on a.authorId = ba.authorId
where price <= 20
order by b.bookId,a.authorId

-- 15. Geef een lijst van de boeken met de auteur(s)
-- Books.* en Authors.*). Geef ook de uitgeversgegevens en weer
-- (publishers.*) Sorteer op boeknummer en auteursnummer.

select b.*, a.*, p.*
from Books b
join BooksAuthors ba on b.bookId = ba.bookId
join Authors a on a.authorId = ba.authorId
join Publishers p on p.publisherId = b.publisherId
order by b.bookId, a.authorId

-- 16. Geef alle uitgevers met de boeken die ze uitgeven hebben
-- (publishers.* en books.*) merk op: er zijn uitgevers die nog geen boeken hebben uitgegeven:
-- ook dat moet blijken uit de lijst.
-- Sorteer op uitgeversnummer
select *
from Publishers p
left join Books b on p.publisherId = b.publisherId
order by p.publisherId

-- 17. Geef de uitgevers die geen enkel boek hebben uitgegeven.

select p.*
from Books b
right join Publishers p on b.publisherId = p.publisherId
where b.bookId is null

-- 18. Geef een lijst van de boeken met de gegevens van de uitgever (Books.* en publishers.*)
-- Enkel de boeken waarvan de titel begint met 'de' worden weergegeven. Sorteer op boeknummer.
select *
from Books b
join Publishers p on b.publisherId = p.publisherId
where b.title like 'De%'
order by bookId

-- 19. Geef een lijst van alle uitgevers
-- (kolommen en publisherId en publisher)
-- met het aantal boeken dat ze hebben uitgegeven.
select p.publisherId,publisher,count(b.bookId) numberOfBooks
from Books b
right join Publishers p on p.publisherId = b.publisherId
group by p.publisherId, publisher


-- 20. Geef een lijst van de uitgevers
-- (kolommen publisherId en publisher)
-- die het hoogste aantal boeken hebben uitgegeven.

select top 1 with ties p.publisherId,publisher,count(b.bookId) numberOfBooks
from Books b
right join Publishers p on p.publisherId = b.publisherId
group by p.publisherId, publisher
order by numberOfBooks desc

