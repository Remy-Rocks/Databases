-- 1. Geef een lijst van alle werknemers. Geef voor elke werknemer alle kolommen en een berekende code. Deze code bestaat uit de eerste 3 letters van de naam (in hoofdletters), gevolgd door een koppelteken, gevolgd door het werknemersnummer. Bijvoorbeeld: BUY-1 voor werknemer 1 Buylaert.
USE Firm
SELECT *, CONCAT(UPPER(LEFT(employeeName, 3)), '-',employeeNumber) AS code
FROM Employees
-- 2. Geef een alfabetische lijst van de werknemers waarvan de naam begint met een letter uit het bereik A-O (kleiner dan de letter P).
SELECT employeeName
FROM Employees
WHERE employeeName < 'P'
ORDER BY employeeName ASC
-- 3. Geef de gegevens van de werknemers waarvan de naam klinkt als Luthenborgh.
SELECT *
FROM Employees
WHERE SOUNDEX(employeeName) = SOUNDEX('Luthenborgh')
-- 4. Hoeveel werknemers werken in de vestiging Computerland (branchName)?
SELECT COUNT(*) employeesWorking, branchName
FROM Employees
WHERE branchName = 'Computerland'
GROUP BY branchName
-- 5. Hoeveel programmeurs werken in de vestiging Technica (branchName)?
SELECT *
FROM Employees
WHERE branchName = 'technica' AND functionName = 'programmeur'

-- 6. Wat is het gemiddelde salaris van de analisten? Rond wiskundig af op 0 decimalen.
SELECT ROUND(AVG (salary), 0)
FROM Employees
WHERE functionName = 'analist'

-- 7. Wat is het totale salaris van de programmeurs? Oefeningenreeks 2 Scalaire functies en aggregaatfuncties 2 Databank MyBooks
SELECT SUM(salary) totalSalaryProgrammeurs 
FROM Employees
WHERE functionName = 'programmeur'

USE MyBooks
-- 8. Hoeveel boeken uit de categorie Roman zijn er?
SELECT COUNT(*) numberofRomans
FROM Books
WHERE Books.category='roman'
-- 9. Geef de boeken die ten hoogste 10 jaar geleden werden uitgegeven, gesorteerd op titel.
SELECT *
FROM Books
WHERE YEAR(publishingDate) >= YEAR(GETDATE())-15
ORDER BY title
-- 10. Geef een alfabetische lijst van de auteurs die dit jaar een leeftijd hebben die deelbaar is door 5 (bijvoorbeeld 45, 50, …).
SELECT lastname, firstname
FROM Authors
WHERE (YEAR(GETDATE()) - YEAR(dateOfBirth)) % 5 = 0
ORDER BY lastname, firstname

-- Oefening 1 — Aggregaatfuncties combineren

-- Geef per vestiging (branchName) het aantal werknemers, het gemiddelde salaris en het totale salaris.
-- Toon alleen de vestigingen waar het gemiddelde salaris hoger is dan € 3.000. Sorteer op het gemiddelde salaris, van hoog naar laag.
USE Firm
SELECT branchName, 
       COUNT(employeeNumber) AS aantal_werknemers,
       AVG(salary) AS gemiddeld_salaris,
       SUM(salary) AS totaal_salaris       
FROM Employees
GROUP BY branchName
HAVING AVG(salary) > 3000
ORDER BY gemiddeld_salaris DESC

-- Oefening 1 — Werknemerscode
-- Geef alle kolommen van alle werknemers, check
-- aangevuld met een berekende kolom werknemerscode.
-- Deze code bestaat uit de eerste twee letters van de vestigingsnaam in hoofdletters,
-- gevolgd door een koppelteken en het werknemersnummer. Sorteer op de werknemerscode.

use Firm
select *,
       CONCAT(UPPER(LEFT(branchName, 2)), '-', employeeNumber) AS employee_number
from Employees
order by employee_number