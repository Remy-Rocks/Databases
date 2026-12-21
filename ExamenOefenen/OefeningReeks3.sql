-- 1. Geef voor elke functie het laagste salaris en het hoogste salaris dat wordt uitbetaald.
use Firm
select functionName,min(salary) as LowestSalary,max(salary) as HighestSalary
from Employees
group by functionName
-- 2. Welke werknemers (geef het employeeNumber) kunnen door 2 of meer werknemers
-- vervangen worden?
select employeeNumber,count(*) AS Amount
from Replacements
group by employeeNumber
having count(*) >= 2
-- 3. Geef per functie het aantal werknemers.
select functionName,count(*) as Amount
from Employees
group by functionName
-- 4. Geef per vestiging het aantal werknemers met een salaris tussen 50000 en 100000.
select branchName, count(*) as amount
from Employees
where salary between 50000 and 100000
group by branchName
-- 5. Geef per vestiging het gemiddelde salaris. Sorteer op het gemiddelde.
select branchName,avg(salary) as avarage
from Employees
group by branchName
order by avarage
-- 6. Geef de vestiging(en) met het hoogste gemiddelde salaris.
select top 1 with ties branchName, avg(salary) as Avarage
from Employees
group by branchName
order by Avarage desc

use MyBooks
-- 7. Geef per categorie boeken de gemiddelde prijs. Rond de gemiddelde prijs af op 2
-- decimalen. Sorteer volgens stijgende gemiddelde prijs.
select category,round(avg(price),2) as avarage
from Books
group by category
order by avarage
-- 8. Geef per woonplaats (location) het aantal auteurs. Sorteer alfabetisch op woonplaats.
select location,count(*) as TotalAmount
from Authors
group by location
-- 9. Geef per uitgever (publisherId) het aantal boeken uit de categorie Roman dat hij
-- uitgegeven heeft.
select publisherId, count(*) as Amount
from Books
where category = 'Roman'
group by publisherId
-- 10. Geef per uitgever (publisherId) het aantal boeken uit de categorie Roman dat hij
-- uitgegeven heeft. Enkel de uitgevers die meer dan 1 roman uitgaven, worden
-- weergegeven.
select publisherId,count(*) as amount
from Books
where category = 'Roman'
group by publisherId
having count(*) > 1