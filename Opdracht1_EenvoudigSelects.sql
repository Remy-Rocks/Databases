USE Firm

-- 1.Welke vestigingen (branches) zijn gelokaliseerd in Antwerpen? Sorteer alfabetisch op de vestigingsnaam.

SELECT *
FROM Branches
WHERE location = 'antwerpen'
ORDER BY branchName

-- 2.Door wie kunnen de werknemers 5, 8 en 9 vervangen worden? Anders geformuleerd: geef de replacementNumbers voor de employeeNumbers  5, 8 en 9.
SELECT *
FROM Replacements
WHERE employeeNumber IN (5,8,9)

SELECT DISTINCT replacementNumber
FROM Replacements
WHERE employeeNumber IN(5,8,9)

SELECT DISTINCT replacementNumber
FROM Replacements
WHERE employeeNumber = 5 OR employeeNumber = 8 OR employeeNumber = 9

-- 3.Geef de 10 werknemers met het hoogste salaris.

SELECT TOP 10 WITH TIES *
FROM Employees
ORDER BY salary DESC

-- 4. Geef alle vestigingen (branches) met in de naam het woord ‘computer’. Sorteer alfabetisch op de vestigingsnaam.
SELECT *
FROM Branches
WHERE branchName LIKE '%Computer%'
ORDER BY branchName ASC

-- 5. Geef de werknemers met een salaris tussen 80000 en 120000 (beide grenzen inbegrepen).
SELECT *
FROM Employees
WHERE salary BETWEEN 80000 AND 120000
ORDER BY salary DESC

-- 6.Geef het nummer en de naam van de werknemers die ofwel programmeur ofwel lesgever zijn en meer verdienen dan 60000.
SELECT employeeNumber, employeeName
FROM Employees
WHERE salary >= 60000 AND (functionName = 'lesgever' OR functionName = 'programmeur')

-- 7.Geef de naam van alle vestigingen (branches) met in de 6de positie de letter t.
SELECT *
FROM Branches
WHERE branchName LIKE '_____t%'

-- 8.Van welke werknemer(s) is de organiztionCode onbekend?
SELECT *
FROM Employees
WHERE organizationCode IS NULL

-- 9.Van welke werknemer(s) is de organiztionCode bekend?
SELECT *
FROM Employees
WHERE organizationCode IS NOT NULL

-- 10.Geef een overzicht van alle vestigingen (branches) die niet gelegen zijn in Brussel of Antwerpen. Geef dit overzicht in stijgende volgorde van location en binnen location in dalende volgorde van branchName.
SELECT *
FROM Branches
WHERE location !='antwerpen' AND location != 'brussel'
ORDER BY location ASC, branchName DESC

USE MyBooks

-- 11.Geef een alfabetische lijst van de boeken uit de categorie ‘Roman’ waarvan de prijs 19 Euro is of meer.
SELECT *
FROM Books
WHERE category = 'roman' AND price >= 19
ORDER BY title

--12.Geef de 10 ‘oudste’ boeken (volgens publishingDate).
SELECT TOP 10 WITH TIES *
FROM Books
ORDER BY publishingDate

-- 13.Geef een lijst van de boeken uit de categorieën ‘Informatica’ en ‘Filosofie’. Sorteer de lijst eerst op categorie en binnen elke categorie op titel.

SELECT *
FROM Books
WHERE category IN('informatica','filosofie')
ORDER BY category,title

--14.Geef een alfabetische lijst van de auteurs die in San Francisco wonen en geboren zijn tussen 1950 (inbegrepen) en 1970 (niet inbegrepen).
SELECT *
FROM Authors
WHERE location = 'san francisco' AND dateOfBirth >= '1950-1-1' AND dateOfBirth < '1970-1-1'
ORDER BY lastname, firstname

-- 15.Geef een alfabetische lijst van de plaatsen waar een uitgever gevestigd is. Zorg dat de lijst beperkt wordt tot de plaatsen waarvan de naam begint met de letter A.

SELECT *
FROM Publishers
WHERE location LIKE 'a%'
ORDER BY location

-- 16.Geef een alfabetische lijst van de auteurs wiens geboortedatum ingevuld is.

SELECT *
FROM Authors
WHERE dateOfBirth IS NOT NULL
ORDER BY lastname,firstname

SELECT *
FROM Authors
where dateOfBirth is null