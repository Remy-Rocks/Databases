use Firm
-- 1. Welke vestigingen (branches) zijn gelokaliseerd in Antwerpen? Sorteer alfabetisch op de vestigingsnaam.
select *
from Branches
where location = 'antwerpen'
order by branchName
-- 2. Door wie kunnen de werknemers 5, 8 en 9 vervangen worden? Anders geformuleerd:
-- geef de replacementNumbers voor de employeeNumbers  5, 8 en 9.
select distinct replacementNumber
from Replacements
where employeeNumber in(5,8,9)
-- 3. Geef de 10 werknemers met het hoogste salaris.
select top 10 *
from Employees
order by salary desc
-- 4. Geef alle vestigingen (branches) met in de naam het woord ‘computer’. Sorteer alfabetisch op de vestigingsnaam.
select *
from Branches
where branchName like '%computer%'
order by branchName
-- 5.	Geef de werknemers met een salaris tussen 80000 en 120000 (beide grenzen inbegrepen).
select *
from Employees
where salary between 80000 and 120000
-- 6.	Geef het nummer en de naam van de werknemers die ofwel programmeur ofwel lesgever zijn en meer verdienen dan 60000.
select *
from Employees
where (functionName = 'programmeur' or functionName = 'lesgever') and salary > 60000
-- 7. Geef de naam van alle vestigingen (branches)
-- met in de 6de positie de letter t.
select *
from Branches
where branchName like '_____t%'
-- 8. Van welke werknemer(s) is de organiztionCode onbekend?
select *
from Employees
where organizationCode is null
-- 9. Van welke werknemer(s) is de organiztionCode bekend?
select *
from Employees
where organizationCode is not null
-- 10. Geef een overzicht van alle vestigingen (branches)
-- die niet gelegen zijn in Brussel of Antwerpen.
-- Geef dit overzicht in stijgende volgorde van location en binnen location
-- in dalende volgorde van branchName.
select *
from Branches
where location not in('Brussel','Antwerpen')
order by location,branchName desc

use MyBooks
-- 11. Geef een alfabetische lijst van de boeken uit de categorie
-- ‘Roman’ waarvan de prijs 19 Euro is of meer.
select *
from Books
where category = 'Roman' and price >= 19
order by title
-- 12. Geef de 10 ‘oudste’ boeken (volgens publishingDate).
select top(10) *
from Books
order by publishingDate
-- 13. Geef een lijst van de boeken uit de categorieën
-- ‘Informatica’ en ‘Filosofie’. Sorteer de lijst eerst op categorie
-- en binnen elke categorie op titel.
select *
from Books
where category in('Informatica','Filosofie')
order by category,title
-- 14. Geef een alfabetische lijst van de auteurs die in San Francisco
-- wonen en geboren zijn tussen 1950 (inbegrepen) en 1970 (niet inbegrepen).
select *
from Authors
where location = 'San Francisco' and dateOfBirth between '1950' and '1969'
order by lastname,firstname
-- 15. Geef een alfabetische lijst van de plaatsen waar een uitgever gevestigd is.
-- Zorg dat de lijst beperkt wordt tot de plaatsen waarvan de naam begint met de letter A.
select distinct location
from Publishers
where location like '%a'
order by location
-- 16. Geef een alfabetische lijst van de auteurs wiens geboortedatum ingevuld is.
select *
from Authors
where dateOfBirth is not null
order by lastname,firstname