USE Library

-- Commentaar
/*
Commentaar
*/

SELECT *
FROM Books

SELECT *
FROM Authors

SELECT *
FROM Categories

-- Geef enkel een titel een jaar van publicatie van de boeken
SELECT title, yearPublication
FROM Books

-- Geef een lijst van de woonplaatsen van de klanten.
SELECT residence
FROM Customers

-- Geef de unieke woonplaatsen van de klanten
SELECT DISTINCT residence, lastname
FROM Customers

-- ordenen van data => ORDER BY
-- Geef een alfabetische lijst van alle klanten
SELECT *
FROM Customers
ORDER BY lastname ASC, firstname
-- Geef een lijst van de boeken aflopend gesorteerd op uitgiftejaar
SELECT *
FROM Books
ORDER BY yearPublication DESC

-- Geef de lijst van uitleningen, gesorteerd dalend op uitleendatum en daarbinnen stijgend op boekid

SELECT *
FROM Lendings
ORDER BY lendingDate DESC, bookId

-- Geef de eerste 5 boeken volgens boekid
SELECT *
FROM Books
ORDER BY bookId
OFFSET 5 ROWS
FETCH NEXT 5 ROWS ONLY

-- Geef de eerste 6 boeken volgens boekid
SELECT TOP 6 *
FROM Books
ORDER BY bookId

-- Geef de 2 recents uitgegeven boeken
SELECT TOP 2 WITH TIES *
FROM Books
ORDER BY yearPublication DESC

-- Where Instructie
-- Geef een lijst van klanten die in brugge wonen
SELECT *
FROM Customers
WHERE residence != 'brugge'

-- WHERE vergelijking =, != , <, >, <= , >=

-- Geef mij de uitleningen van 1 mei 2013
SELECT *
FROM Lendings
WHERE lendingDate = '2013-5-1'

-- Geef de boeken uit categorie 2 die niet uitgegeven zijn in 1999
SELECT *
FROM Books
WHERE categoryId = 2 AND yearPublication!=1993


-- BETWEEN OPERATOR
-- Geef de boeken die uitgegeven zijn tussen 1970 en 1995 (beide grenzen inbegrepen)

SELECT *
FROM Books
WHERE yearPublication BETWEEN 1970 AND 1995
ORDER BY yearPublication

SELECT *
FROM Books
WHERE yearPublication >= 1970 AND yearPublication <= 1995
ORDER BY yearPublication

-- Geef de boeken uitgegeven in jaartallen 1963,1983,1993 of 1999

SELECT *
FROM Books
WHERE yearPublication = 1963 OR yearPublication = 1983 OR yearPublication = 1993 OR yearPublication = 1999

-- met de IN OPERATOR
SELECT *
FROM Books
WHERE yearPublication IN(1963,1983,1993,1999)
ORDER BY yearPublication

-- LIKE OPERATOR (stringvergelijkingen)
-- Geef alle klanten waarvan de eerste letter een V is
SELECT *
FROM Customers
WHERE lastname LIKE 'v%'

-- % vervangt meerdere tekens
-- _ vervangt 1 teken

-- Geef de klanten waarvan de 2e letter een e is
SELECT *
FROM Customers
WHERE lastname LIKE '_e%'

-- Geef de klanten waar een d in de naam zit
SELECT *
FROM Customers
WHERE lastname LIKE '%d%'

SELECT *
FROM Books

--UPDATE Books
--SET yearPublication = NULL
--WHERE bookId = 17

-- Geef mij de boeken waarvan het jaar van uitgifte niet is ingegeven

SELECT *
FROM Books
WHERE yearPublication IS NULL

-- Geef mij de boeken waarvan het jaar is ingegeven
SELECT *
FROM Books
WHERE yearPublication IS NOT NULL

-- Geef de boeken niet zijn uitgegeven in 1963,1983,1993 of 1999
SELECT *
FROM Books
WHERE yearPublication NOT IN(1963,1983,1993,1999)
ORDER BY yearPublication ASC

-- Geef de boeken die uitgegeven zijn tussen 1970 en 1995 (beide grenzen niet inbegrepen)

SELECT *
FROM Books
WHERE yearPublication NOT BETWEEN 1970 AND 1995
ORDER BY yearPublication