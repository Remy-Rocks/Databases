USE FIRM
-- 1. Geef voor elke functie het laagste salaris en het hoogste salaris dat wordt uitbetaald.
SELECT functionName, MIN(salary) laagsteSalaris, MAX(salary) hoogsteSalaris
FROM Employees
GROUP BY functionName
-- 2. Welke werknemers (geef het employeeNumber) kunnen door 2 of meer werknemers vervangen worden?
SELECT employeeNumber
FROM Replacements
GROUP BY employeeNumber
HAVING COUNT(*) >=2
-- 3. Geef per functie het aantal werknemers.
SELECT functionName, COUNT(*) numberOfEmployees
FROM Employees
GROUP BY functionName
-- 4. Geef per vestiging het aantal werknemers met een salaris tussen 50000 en 100000.
SELECT branchName, COUNT(*) numberOfEmployees
FROM Employees
WHERE Employees.salary BETWEEN 50000 AND 100000
GROUP BY Employees.branchName

-- 5. Geef per vestiging het gemiddelde salaris. Sorteer op het gemiddelde.
SELECT branchName, AVG(salary) gemiddeldSalaris
FROM Employees
GROUP BY branchName


-- 6. Geef de vestiging(en) met het hoogste gemiddelde salaris.
SELECT TOP 1 WITH TIES branchName, AVG(salary) meansalaris
FROM Employees
GROUP BY branchName
ORDER BY meansalaris DESC
-- 7. Geef per categorie boeken de gemiddelde prijs. Rond de gemiddelde prijs af op 2
-- decimalen. Sorteer volgens stijgende gemiddelde prijs.
USE MyBooks
SELECT category, ROUND(AVG(price),2) gemiddeldeprijs
FROM Books
GROUP BY category
-- 8. Geef per woonplaats (location) het aantal auteurs. Sorteer alfabetisch op woonplaats.
USE MyBooks
SELECT location,COUNT(*) numberOfAuthors
FROM Authors
GROUP BY location
ORDER BY location

-- 9. Geef per uitgever (publisherId) het aantal boeken uit de categorie Roman dat hij
-- uitgegeven heeft.
SELECT publisherId,COUNT(*) numberofBooks
FROM Books
WHERE category = 'roman'
GROUP BY publisherId

-- 10. Geef per uitgever (publisherId) het aantal boeken uit de categorie Roman dat hij
-- uitgegeven heeft. Enkel de uitgevers die meer dan 1 roman uitgaven, worden
-- weergegeven.

SELECT PublisherId,COUNT(*) numberofBooks
FROM Books
WHERE category = 'roman'
GROUP BY publisherId
HAVING COUNT(*) > 1