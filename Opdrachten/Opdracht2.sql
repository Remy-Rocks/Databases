-- Scalaire functies
USE Library
-- DateTimeFuncties

SELECT *, YEAR(lendingDate) AS 'Jaartal'
FROM Lendings
WHERE YEAR(lendingDate) = 2013

-- GETDATE()
SELECT GETDATE()

-- Geef de boeken die 9 jaar geleden zijn uitgeleend
SELECT *
FROM Lendings
WHERE YEAR(lendingDate) = YEAR(GETDATE())-9

SELECT YEAR(GETDATE())
-- Geef jaar, maand en datum van de uitleningen in de maand mei
SELECT *, YEAR(lendingDate) Jaartal, MONTH(lendingDate) Maand, DAY(lendingDate) Dag
FROM Lendings
WHERE MONTH(lendingDate) = 5
ORDER BY Dag DESC

SELECT *, DATEPART(Month,lendingDate)
FROM Lendings

SELECT *, LOWER(title) 'lower', UPPER(title) 'upper',RTRIM(title),UPPER(SUBSTRING(title,2,2)), REPLACE(title,'a','o')
FROM Books

-- Haal de spaties uit de titel voor de boeken
SELECT *, REPLACE(title,' ','') TitelZonderSpaties
FROM Books