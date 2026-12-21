use Firm
-- 1. Geef een lijst van alle werknemers. Geef voor elke werknemer alle kolommen en een
-- berekende code. Deze code bestaat uit de eerste 3 letters van de naam (in
-- hoofdletters), gevolgd door een koppelteken, gevolgd door het werknemersnummer.
-- Bijvoorbeeld: BUY-1 voor werknemer 1 Buylaert.
select *, upper(left(employeeName,3)) + '-' + convert(char,employeeNumber) as code
from Employees
-- 2. Geef een alfabetische lijst van de werknemers waarvan de naam begint met een letter
-- uit het bereik A-O (kleiner dan de letter P).
select *
from Employees
where left(employeeName,1) < 'P'
order by employeeName
-- 3. Geef de gegevens van de werknemers waarvan de naam klinkt als Luthenborgh.
select *
from Employees
where difference(employeeName,'Luthenborgh') = 4
-- 4. Hoeveel werknemers werken in de vestiging Computerland (branchName)?
select count(*) as Amount
from Employees
where branchName = 'Computerland'
-- 5. Hoeveel programmeurs werken in de vestiging Technica (branchName)?
select count(*) as Amount
from Employees
where functionName = 'Programmeur' and branchName = 'Technica'
-- 6. Wat is het gemiddelde salaris van de analisten? Rond wiskundig af op 0 decimalen.
select round(avg(salary),0) as AvarageSalary
from Employees
where functionName = 'Analist'
-- 7. Wat is het totale salaris van de programmeurs?
select max(salary) as TotalSalary
from Employees
where functionName = 'Programmeur'
use MyBooks
-- 8. Hoeveel boeken uit de categorie Roman zijn er?
select count(*)
from Books
where category = 'Roman'
-- 9. Geef de boeken die ten hoogste 10 jaar geleden werden uitgegeven, gesorteerd op
-- titel.
select *
from Books
where YEAR(publishingDate) >= YEAR(getdate()) -10
order by title
-- 10. Geef een alfabetische lijst van de auteurs die dit jaar een leeftijd hebben die deelbaar
-- is door 5 (bijvoorbeeld 45, 50, …).
select *
from Authors
where (year(getdate()) - year(dateOfBirth)) % 5 = 0
order by lastname,firstname