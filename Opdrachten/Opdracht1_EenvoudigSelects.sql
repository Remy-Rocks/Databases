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

-- Geed de eerste 2 karakters van de boektitels
SELECT LEFT(title,2)
FROM Books

SELECT UPPER(RIGHT(title,2))
FROM Books

SELECT LOWER(RIGHT(UPPER(title),2))
FROM Books

-- Geef de auteurs en sorteer op naam deze zodat spaties geen invloed hebben op de sortering
SELECT *, REPLACE(lastname,' ','')
FROM Authors
ORDER BY REPLACE(lastname,' ','')

-- Geef een lijst van alle titels van de boeken, gevolgt door een code. Code is boekid, gevolgd door koppelteken, gevolgd door de titel
SELECT *, CONCAT(bookId,'-',title) Code
FROM Books

SELECT *, CONVERT(VARCHAR(5),bookId) + ' '+ title
FROM Books

-- Geef de titels van de boeken in hoofdletters, zonder voor of naloopspaties. Sorteer alfabetisch zonder rekening te houden met spaties
SELECT *, UPPER(RTRIM(title)) titelHoofdletters, LEN(title)
FROM Books
ORDER BY REPLACE(title,' ','')

-- AGGREGAATFUNCTIES
-- COUNT() => Aantal cellen
-- MIN() => Minimum uit een aantal cellen
-- COUNT (dv) => Aantal cellen - de lege cellen
-- MAX() => Maximum
-- SUM() => Telt de waarde op (getallen)
-- AVG() => Gemiddelde van een aantal waarden

-- Geef het aantal boeken in de Library
SELECT COUNT(*)
FROM Books

-- Onderstaande werkt niet combinatie aggregaatfunctie met een reeks van waarden
SELECT title, COUNT(*)
FROM Books

-- Geed van de boeken, het minimum jaar van uitgifte, het maximum jaar van uitgifte en het verschil tussen beiden
SELECT COUNT(*) Aantalboeken, MIN(yearpublication) oudste, MAX(yearpublication) jongste, MAX(yearPublication) - MIN(yearPublication)
FROM Books

-- Geef het aantal verschillende uitgiftejaren van de boeken
SELECT COUNT(DISTINCT yearpublication)
FROM Books

SELECT DISTINCT yearpublication
FROM Books
ORDER BY yearpublication

SELECT COUNT(DISTINCT *)
FROM Books

-- Houd geen rekening met lege cellen
SELECT COUNT(*)
FROM Books

-- Geef het aantal klanten uit brugge
SELECT COUNT(*) aantalbruggelingen
FROM Customers
WHERE residence = 'brugge'

-- Geef het aantal verschillende beginletters van de klanten
SELECT COUNT(DISTINCT LEFT(lastname,1))
FROM Customers

SELECT COUNT(DISTINCT SUBSTRING(lastname,1,1))
FROM Customers

-- Geef het gemiddelde uitgiftejaar van boeken uit categorie 3
SELECT AVG(yearpublication) gemiddeldJaartal
FROM Books
WHERE categoryId = 3

USE Library

SELECT SUM(yearPublication) / COUNT (yearpublication)
FROM Books
WHERE categoryId = 3