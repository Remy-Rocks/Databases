use Firm
-- 1. Geef een overzicht van de vestigingen (Branches)
-- met de werknemers (Employees)
-- die er werken. Sorteer de lijst alfabetisch op vestigingsnaam en binnen elke vestiging
-- alfabetisch op werknemersnaam.
select B.*,E.*
from Branches B
join Employees E on B.branchName = E.branchName
order by B.branchName,E.employeeName
-- 2. Geef een lijst van de werknemers die overbetaald zijn (meer verdienen dan het
-- maximumsalaris van hun functie). Sorteer de lijst volgens dalend salaris.
select E.*
from Employees E
join Functions F on E.functionName = F.functionName
where E.salary > F.maximumSalary
order by E.salary desc
-- 3. Geef een lijst van de werknemers die overbetaald zijn. Geef bij elke overbetaalde
-- werknemer ook de gegevens van de vestiging waar hij werkt. Sorteer de lijst volgens
-- dalend salaris.
select E.*,B.*
from Employees E
join Functions F on E.functionName = F.functionName
join Branches B on E.branchName = B.branchName
where E.salary > F.maximumSalary
order by E.salary desc
-- 4. Bereken voor elke werknemer het verschil van zijn salaris met het overeenkomstig
-- (volgens de functie) minimumsalaris. Geef het nummer van de werknemer, de naam
-- van de werknemer, het salaris, het minimumsalaris van zijn functie en het positieve of
-- negatieve verschil. Sorteer de lijst op het berekende verschil en daarna op naam.
select employeeNumber,employeeName, salary,minimumSalary,salary - minimumSalary as difference
from Employees E
join Functions F on E.functionName = F.functionName
order by difference,employeeName
-- 5. Idem vorige oefening, maar nu met uitzondering van de rijen waarin het salaris
-- hetzelfde is als het minimumsalaris.
select employeeNumber,employeeName, salary,minimumSalary,salary - minimumSalary as difference
from Employees E
join Functions F on E.functionName = F.functionName
where salary != minimumSalary
order by difference,employeeName
-- 6. Welke vestigingen zijn in dezelfde plaats gelegen? Plaats de vestigingen per 2 en geef
-- telkens de naam van de vestiging en de plaats.
select B1.branchName,B1.location,B2.branchName,B2.location
from Branches B1
join Branches B2 on B1.location = B2.location
where B1.branchName < B2.branchName
order by B1.branchName
-- 7. Geef alle gegevens van de werknemers die vervangen kunnen worden. Sorteer op
-- werknemersnaam.
select distinct E.*
from Employees E
join Replacements R on E.employeeNumber = R.employeeNumber
order by E.employeeName
-- 8. Geef een alfabetische lijst van alle analisten uit het department Verkoop.
select E.*
from Employees E
join Branches B on E.branchName = B.branchName
where E.functionName = 'Analist' and B.department = 'Verkoop'
order by E.employeeName
-- 9. Geef alle vestigingen met de werknemers. Merk op: er zijn vestigingen die nog geen
-- werknemers hebben: ook dat moet blijken uit de lijst. Sorteer de lijst alfabetisch op
-- vestigingsnaam en binnen elke vestiging alfabetisch op werknemersnaam.
select E.*
from Branches B
left join Employees E on B.branchName = E.branchName
order by b.branchName,E.employeeName
-- 10. Geef de vestigingen waarin geen enkele werknemer werkt.
select B.*
from Branches B
left join Employees E on B.branchName = E.branchName
where E.employeeNumber is null
-- 11. Geef per location het aantal werknemers dat overbetaald wordt (meer verdient dan het
-- overeenkomstige maximumsalaris).
select location,count(*)as Aantal
from Employees E
join Functions F on E.functionName = F.functionName
join Branches B on E.branchName = B.branchName
where E.salary > F.maximumSalary
group by location
use MyBooks
-- 12. Geef een lijst van de boeken met de gegevens van de uitgever (Books.* en
-- Publishers.*). Sorteer op boeknummer.
select B.*,P.*
from Books B
join Publishers P on B.publisherId = P.publisherId
order by B.bookId
-- 13. Geef een lijst van de boeken met de auteur(s) (Books.* en Authors.*). Sorteer op
-- boeknummer en auteurnummer.
select BA.*,A.*
from Books B
join BooksAuthors BA on B.bookId = BA.authorId
join Authors A on BA.authorId = A.authorId
order by B.bookId,A.authorId
-- 14. Geef een lijst van de boeken met de auteur(s) (Books.* en Authors.*). Geef enkel de
-- boeken waarvoor de prijs maximaal 20 Euro is. Sorteer op boeknummer en
-- auteurnummer.
select B.*,A.*
from Books B
join BooksAuthors BA on B.bookId = BA.bookId
join Authors A on BA.authorId = A.authorId
where B.price <= 20
order by B.bookId,BA.bookId
-- 15. Geef een lijst van de boeken met de auteur(s)
-- (Books.* en Authors.*). Geef ook de uitgevergegevens weer (Publishers.*)
-- Sorteer op boeknummer en auteurnummer.
select B.*,
       A.*,
       P.*
from Books B
join BooksAuthors BA
    on B.bookId = BA.bookId
join Authors A
    on BA.authorId = A.authorId
join Publishers P
    on B.publisherId = P.publisherId
order by B.bookId, A.authorId
-- Wat moet ik zien?: ik wil een lijst met de boeken van de auteurs zien
-- Wat heb ik nodig?: de uitgevergegevens
-- Wat zijn de regels?: sorteer eerst boeknummer dan auteurnummer?


-- 17. Geef de uitgevers die geen enkel boek hebben uitgegeven.





-- 20. Geef een lijst van de uitgevers (kolommen publisherId en publisher) die het hoogste
-- aantal boeken hebben uitgegeven.
select P.publisher,P.publisherId, count(*) as Amount
from Books B
join Publishers P 
on B.publisherId = P.publisherId
group by P.publisher, P.publisherId
order by Amount desc
-- 2) WAAR START IK? (De FROM-fase: wat is het hoofdonderwerp?)
    -- het hoofd onderwerp is boeken dus
-- 3) WAT PLAK IK ERBIJ? (De JOIN-fase: welke extra tabellen en via welke relatie?)
    --Tabel 1 books
    --Tabel 2 publishers

-- 4) WAT ZIJN DE REGELS? (De ORDER BY-fase: hoe moet het gesorteerd worden?)


-- Oefening 1 – Meerdere JOINs
-- Opdracht: Geef de volgende gegevens van iedere werknemer:
-- - employeeName
-- - branchName
-- - location
-- - functionName
-- - minimumSalary
-- - maximumSalary
-- Vereisten:
--     - Gebruik alleen de tabellen die noodzakelijk zijn.
-- - Gebruik aliassen.
-- - Sorteer op branchName en employeeName.

-- OEFINGEN
use Firm
select E.employeeName,E.branchName,B.location,E.functionName,F.minimumSalary,F.maximumSalary
from employees E
join Branches B on E.branchName = B.branchName
Join Functions F on E.functionName = F.functionName
order by E.branchName,E.employeeName

select 
    B.branchName,
    B.department,
    B.location,
    count(E.employeeNumber) as Amount
from Branches B
left join Employees E 
    on B.branchName = E.branchName
group by B.branchName,
         B.department,
         B.location
order by Amount













-- 16. Geef alle uitgevers met de boeken die ze uitgegeven hebben (Publishers.* en Books.*).
-- Merk op: er zijn uitgevers die nog geen boeken hebben uitgegeven: ook dat moet
-- blijken uit de lijst. Sorteer op uitgeversnummer.
use MyBooks
select P.*,B.*
from Publishers P
left join Books B on P.publisherId = B.publisherId
order by P.publisherId




-- 20. Geef een lijst van de uitgevers (kolommen publisherId en publisher) die het hoogste
-- aantal boeken hebben uitgegeven.

select P.publisher,P.publisherId,count(B.bookId) as amount
from Publishers P
join Books B on P.publisherId = B.publisherId
group by P.publisher,P.publisherId
order by amount


-- 18. Geef een lijst van de boeken met de gegevens van de uitgever (Books.* en
-- Publishers.*). Enkel de boeken waarvan de titel begint met ‘De’ worden weergegeven.
-- Sorteer op boeknummer.

select B.*,P.*
from Books B
join Publishers P on B.publisherId = P.publisherId
where B.title like 'De%'
order by B.bookId





























use MyBooks

-- 19. Geef een lijst van alle uitgevers (kolommen publisherId en publisher) met het aantal
-- boeken dat ze hebben uitgegeven.

select p.publisher,P.publisherId, count(B.publisherId) as amount
from Publishers P
join Books B on P.publisherId = B.publisherId
group by p.publisher,P.publisherId
order by amount



use GameStore
-- 1. Welke klanten hebben meer dan 2 bestellingen geplaatst?
-- Toon hun voornaam, achternaam en het aantal bestellingen.
-- Sorteer aflopend op het aantal bestellingen.
select C.firstname,C.lastname,count(O.orderId) as amount
from Customers C
join Orders O on C.customerId = O.customerId
group by C.lastname, C.firstname
having count(O.orderId) > 2
order by amount desc

-- 2. Welke klanten hebben minstens 2 bestellingen geplaatst?
-- Toon hun voornaam, achternaam en het aantal bestellingen.
-- Toon enkel klanten waarvan het aantal bestellingen groter
-- dan of gelijk aan 2 is.
-- Sorteer aflopend op het aantal bestellingen.