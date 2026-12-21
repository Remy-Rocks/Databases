/*
================================================================================
  ANTWOORDEN & UITLEG - OEFENPAKKET (H01 - H12) + PROEFEXAMEN
================================================================================
  Dialect     : Microsoft SQL Server (T-SQL)
  Databanken  : Library & GradSchool
  Opgaven     : Zie [Oefeningen.sql]

  Let op:
  - Voer bij voorkeur enkel de statements van de oefening die je nakijkt uit
    (cursor op query + Ctrl+Enter, of selecteer per blok).
  - Testprocedures, views, functies, triggers en extra databanken worden bij de
    desbetreffende oefeningen netjes opgeruimd zodat Library en GradSchool schoon blijven.
================================================================================
*/


/* ============================================================================
   DEEL 1 - THEORIE, SLEUTELS & DATATYPES (H01 & H03)
   ============================================================================ */

/*
Oefening 1.1 - Sleutels & integriteit
  a) Primaire sleutel (PK):
     Een kolom (of combinatie van kolommen) die elke rij in de tabel uniek identificeert.
     Mag nooit NULL zijn en geen duplicaten bevatten.
     Voorbeeld: bookId in Books, of (studentId, courseId) in StudentsCourses.
  b) Kandidaatsleutel:
     Elke kolom (of combinatie van kolommen) die de eigenschappen van een PK heeft
     (uniek en niet NULL). Een tabel heeft altijd minstens 1 kandidaatsleutel.
     Voorbeeld: zowel studentId als (hypothetisch) rijksregisternummer / uniek e-mailadres in Students.
  c) Alternatieve sleutel:
     Een kandidaatsleutel die NIET gekozen is als de primaire sleutel (wordt vaak afgedwongen met UNIQUE).
     Voorbeeld: als studentId de PK is, dan is een verplicht uniek e-mailadres een alternatieve sleutel.
  d) Refererende / vreemde sleutel (FK):
     Een kolom (of combinatie) waarvan elke niet-NULL waarde moet voorkomen in de PK (of UNIQUE kolom)
     van een andere (of dezelfde) tabel. Legt de relatie tussen tabellen en dwingt referentiële integriteit af.
     Voorbeeld: authorId in Books refereert naar authorId in Authors.
*/

/*
Oefening 1.2 - SQL Server datatypes kiezen (H03)
  a) DECIMAL(6, 2) of NUMERIC(6, 2) (evt. SMALLMONEY als geldbedrag tot 4 decimalen mag):
     Exacte kommagetallen zonder benaderingsfouten zoals bij FLOAT/REAL.
     Met p=6 (max 6 cijfers totaal: 4 voor en 2 na de komma) past 9999,99 exact.
  b) CHAR(2):
     Vaste lengte van 2 non-Unicode karakters (2 bytes). Voor vaste codes van gelijke lengte
     is CHAR efficiënter dan VARCHAR.
  c) NVARCHAR(50):
     Variabele lengte tot 50 Unicode-tekens (2 bytes per teken), zodat ook tekens uit andere talen
     ondersteund worden.
  d) BIT:
     Aanvaardt 1, 0 of NULL (1 byte voor 1 t.e.m. 8 bit-kolommen).
  e) UNIQUEIDENTIFIER:
     16-byte GUID (Global Unique Identifier) die met NEWID() uniek gegenereerd wordt.
*/

/*
Oefening 1.3 - Verwerkingsvolgorde van SELECT (H04.2)
  Volgorde:
    1. FROM / JOIN
    2. WHERE
    3. GROUP BY
    4. HAVING
    5. SELECT
    6. ORDER BY

  a) WHERE wordt uitgevoerd VÓÓRdat rijen gegroepeerd en geaggregeerd zijn (stap 2 vs stap 3/4).
     Om groepen op basis van aggregaatfuncties te filteren moet je HAVING gebruiken (stap 4),
     of een subquery gebruiken.
  b) Een kolomalias wordt pas aangemaakt in de SELECT-clausule (stap 5). WHERE (stap 2) kent
     die alias dus nog niet, terwijl ORDER BY (stap 6) na SELECT komt en de alias wél kent.
*/

/*
Oefening 1.4 - View, Stored Procedure, Scalar UDF, Inline TVF of Trigger? (H10.4 & H11)
  a) Scalar User-Defined Function (UDF):
     Ontvangt een parameter, levert 1 scalaire waarde op en kan rechtstreeks in SELECT en WHERE gebruikt worden.
  b) View:
     Opgeslagen SELECT-statement zonder parameters dat zich als virtuele tabel gedraagt en complexiteit verbergt.
  c) Stored Procedure:
     Kan gegevens wijzigen (INSERT/UPDATE/DELETE), meerdere statements bevatten en een RETURN-statuscode teruggeven
     (een functie mag geen data of databankstructuur wijzigen).
  d) DML-Trigger (AFTER INSERT, UPDATE):
     Wordt automatisch geactiveerd bij een INSERT of UPDATE. (Opmerking: als de voorwaarde enkel van de
     huidige rij afhangt zoals yearPublication <= YEAR(GETDATE()), kan een CHECK-constraint of trigger allebei,
     al wordt voor het vergelijken met functies zoals GETDATE() of andere rijen vaak een trigger gebruikt.)
*/


/* ============================================================================
   DEEL 2 - RAADPLEGEN VAN DATA MET SELECT (H04)
   ============================================================================ */

USE Library;
GO

-- Oefening 2.1 - TOP WITH TIES en OFFSET / FETCH
-- a) 2 oudste boeken inclusief gelijke waarden op de 2e plaats:
SELECT TOP (2) WITH TIES *
FROM Books
ORDER BY yearPublication ASC;

-- b) Boeken 6 t.e.m. 10 volgens bookId:
SELECT *
FROM Books
ORDER BY bookId ASC
OFFSET 5 ROWS
FETCH NEXT 5 ROWS ONLY;
GO

-- Oefening 2.2 - WHERE met LIKE wildcards (_ en %), IN en haakjes
-- Valkuil: AND heeft voorrang op OR! Zonder haakjes rond de OR-voorwaarde krijg je alle
-- klanten wiens naam begint met 'Van', ongeacht de woonplaats!
SELECT *
FROM Customers
WHERE residence IN ('Brugge', 'Gent')
  AND (firstname LIKE '____' OR lastname LIKE 'Van%')
ORDER BY lastname, firstname;
GO

-- Oefening 2.3 - Stringfuncties & sortering zonder spaties
SELECT
    customerId,
    CONCAT(firstname, ' ', UPPER(lastname)) AS fullName,
    LEFT(lastname, CHARINDEX(' ', lastname) - 1) AS firstPartLastname
FROM Customers
WHERE CHARINDEX(' ', lastname) > 0
ORDER BY REPLACE(lastname, ' ', ''), firstname;
GO

-- Oefening 2.4 - Datumfuncties & CONVERT
SELECT
    lendingId,
    bookId,
    CONVERT(VARCHAR(10), lendingDate, 105) AS formattedDate,
    DATEDIFF(MONTH, lendingDate, GETDATE()) AS monthsAgo
FROM Lendings
WHERE MONTH(lendingDate) IN (5, 9)
ORDER BY lendingDate ASC;
GO

-- Oefening 2.5 - Soundex-functies
SELECT *, SOUNDEX(lastname) AS soundexCode
FROM Authors
WHERE DIFFERENCE(lastname, 'Claes') = 4
ORDER BY lastname, firstname;
GO

-- Oefening 2.6 - Aggregaatfuncties, GROUP BY en HAVING
SELECT
    C.category,
    COUNT(B.bookId) AS numberOfBooks,
    MIN(B.yearPublication) AS oldestYear,
    MAX(B.yearPublication) AS newestYear
FROM Categories AS C
JOIN Books AS B ON C.categoryId = B.categoryId
GROUP BY C.categoryId, C.category
HAVING COUNT(B.bookId) >= 8
ORDER BY numberOfBooks DESC;
GO

-- Oefening 2.7 - INNER JOIN over meerdere tabellen
SELECT
    L.lendingDate,
    B.title,
    A.firstname,
    A.lastname,
    P.publisher,
    C.residence
FROM Lendings AS L
JOIN Books AS B ON L.bookId = B.bookId
JOIN Authors AS A ON B.authorId = A.authorId
JOIN Publishers AS P ON B.publisherId = P.publisherId
JOIN Customers AS C ON L.customerId = C.customerId
WHERE YEAR(L.lendingDate) IN (2017, 2020)
ORDER BY L.lendingDate DESC, B.title ASC;
GO

-- Oefening 2.8 - Self-join
SELECT
    C1.customerId AS customerId1,
    C1.firstname AS firstname1,
    C1.lastname AS lastname1,
    C2.customerId AS customerId2,
    C2.firstname AS firstname2,
    C2.lastname AS lastname2,
    C1.residence
FROM Customers AS C1
JOIN Customers AS C2
    ON C1.residence = C2.residence
   AND LEFT(C1.lastname, 1) = LEFT(C2.lastname, 1)
   AND C1.customerId < C2.customerId
ORDER BY C1.residence, C1.lastname, C2.lastname;
GO

-- Oefening 2.9 - LEFT JOIN + COUNT(kolom) vs COUNT(*)
-- Let op: gebruik COUNT(B.bookId) i.p.v. COUNT(*), anders krijgen uitgevers zonder boeken
-- verkeerdelijk het getal 1! COUNT(DISTINCT B.authorId) negeert eveneens NULLs.
SELECT
    P.publisherId,
    P.publisher,
    COUNT(B.bookId) AS numberOfBooks,
    COUNT(DISTINCT B.authorId) AS numberOfDistinctAuthors
FROM Publishers AS P
LEFT JOIN Books AS B ON P.publisherId = B.publisherId
GROUP BY P.publisherId, P.publisher
ORDER BY numberOfBooks DESC, P.publisher ASC;
GO

-- Oefening 2.10 - Auteurs waarvan nooit een boek werd uitgeleend
-- Oplossing 1 (aanbevolen: gecorreleerde subquery met NOT EXISTS):
SELECT A.*
FROM Authors AS A
WHERE NOT EXISTS (
    SELECT *
    FROM Books AS B
    JOIN Lendings AS L ON B.bookId = L.bookId
    WHERE B.authorId = A.authorId
)
ORDER BY A.lastname, A.firstname;

-- Oplossing 2 (met LEFT JOIN + GROUP BY + HAVING):
-- Valkuil: een simpele LEFT JOIN met WHERE L.lendingId IS NULL zou foutief ook auteurs
-- zoals Jordan (auteur 14) tonen die 2 boeken schreven waarvan 1 wel en 1 niet uitgeleend werd!
SELECT A.authorId, A.lastname, A.firstname
FROM Authors AS A
LEFT JOIN Books AS B ON A.authorId = B.authorId
LEFT JOIN Lendings AS L ON B.bookId = L.bookId
GROUP BY A.authorId, A.lastname, A.firstname
HAVING COUNT(L.lendingId) = 0
ORDER BY A.lastname, A.firstname;
GO

-- Oefening 2.11 - Niet-gecorreleerde subquery
SELECT *
FROM Books
WHERE publisherId = (
    SELECT publisherId
    FROM Books
    WHERE title = 'Kartonnen dozen'
)
  AND yearPublication > (
    SELECT AVG(yearPublication)
    FROM Books
)
ORDER BY yearPublication DESC;
GO

-- Oefening 2.12 - Gecorreleerde subquery in WHERE en SELECT
SELECT
    B1.bookId,
    B1.title,
    B1.categoryId,
    B1.yearPublication,
    (
        SELECT COUNT(*)
        FROM Lendings AS L
        WHERE L.bookId = B1.bookId
    ) AS timesLent
FROM Books AS B1
WHERE B1.yearPublication = (
    SELECT MIN(B2.yearPublication)
    FROM Books AS B2
    WHERE B2.categoryId = B1.categoryId
)
ORDER BY B1.categoryId ASC;
GO

-- Oefening 2.13 - SELECT INTO
SELECT B.bookId, B.title, B.yearPublication, P.publisher
INTO BooksArchive2000
FROM Books AS B
JOIN Publishers AS P ON B.publisherId = P.publisherId
WHERE B.yearPublication < 2000;

SELECT * FROM BooksArchive2000;

DROP TABLE IF EXISTS BooksArchive2000;
GO

USE GradSchool;
GO

-- Oefening 2.14 - Aggregaten & HAVING over meerdere tabellen
SELECT
    S.studentId,
    S.firstname,
    S.lastname,
    S.paid,
    SUM(C.fee) AS totalFee,
    SUM(C.fee) - S.paid AS balanceDue
FROM Students AS S
JOIN StudentsCourses AS SC ON S.studentId = SC.studentId
JOIN Courses AS C ON SC.courseId = C.courseId
GROUP BY S.studentId, S.firstname, S.lastname, S.paid
HAVING S.paid < SUM(C.fee)
ORDER BY balanceDue DESC;
GO


/* ============================================================================
   DEEL 3 - DATA TOEVOEGEN, WIJZIGEN EN VERWIJDEREN (H05)
   ============================================================================ */

USE Library;
GO

-- Oefening 3.1 - INSERT INTO ... VALUES
INSERT INTO Authors (authorId, lastname, firstname)
VALUES (30, 'Peeters', 'Jeroen'),
       (31, 'Maes', 'Sofie');

INSERT INTO Books (bookId, title, yearPublication, authorId, categoryId, publisherId)
VALUES (50, 'SQL in de praktijk', 2025, 30, 3, 9);
GO

-- Oefening 3.2 - INSERT INTO ... SELECT
SELECT *
INTO BooksBackup
FROM Books
WHERE 1 = 2;

INSERT INTO BooksBackup (bookId, title, yearPublication, authorId, categoryId, publisherId)
SELECT B.bookId, B.title, B.yearPublication, B.authorId, B.categoryId, B.publisherId
FROM Books AS B
JOIN Categories AS C ON B.categoryId = C.categoryId
WHERE C.category = 'wetenschappelijk'
  AND B.yearPublication > 1995;
GO

-- Oefening 3.3 - UPDATE met JOIN
UPDATE BB
SET BB.yearPublication = BB.yearPublication + 1
FROM BooksBackup AS BB
JOIN Publishers AS P ON BB.publisherId = P.publisherId
WHERE P.publisher = 'Academic Service';
GO

-- Oefening 3.4 - DELETE en FK-volgorde
-- a) DELETE FROM Authors WHERE authorId = 30 geeft een FOREIGN KEY constraint-fout,
--    omdat boek 50 in Books nog refereert naar authorId 30 in Authors.
--    Eerst moet het refererende boek verwijderd worden!
-- b) Correcte volgorde om op te ruimen:
DELETE FROM Books WHERE bookId = 50;
DELETE FROM Authors WHERE authorId IN (30, 31);
DROP TABLE IF EXISTS BooksBackup;
GO


/* ============================================================================
   DEEL 4 - VIEWS MAKEN EN GEBRUIKEN (H06)
   ============================================================================ */

USE Library;
GO

-- Oefening 4.1 - View aanmaken en bevragen
-- a) View aanmaken:
CREATE OR ALTER VIEW vBookOverview
AS
SELECT
    B.bookId,
    B.title,
    B.yearPublication,
    C.category,
    P.publisher,
    CONCAT(A.firstname, ' ', A.lastname) AS authorName
FROM Books AS B
JOIN Categories AS C ON B.categoryId = C.categoryId
JOIN Publishers AS P ON B.publisherId = P.publisherId
JOIN Authors AS A ON B.authorId = A.authorId;
GO

-- b) View bevragen:
SELECT
    category,
    COUNT(*) AS numberOfBooks
FROM vBookOverview
WHERE yearPublication >= 1995
GROUP BY category
ORDER BY numberOfBooks DESC;
GO

USE GradSchool;
GO

-- Oefening 4.2 - View met WITH CHECK OPTION
-- a) View aanmaken:
CREATE OR ALTER VIEW vYoungStudents
AS
SELECT *
FROM Students
WHERE YEAR(dateOfBirth) >= 1988
WITH CHECK OPTION;
GO

-- b) Test van de update (zal een foutmelding geven!):
--    Omdat vYoungStudents aangemaakt is met WITH CHECK OPTION, controleert SQL Server of de
--    aangepaste rij na de UPDATE nog steeds voldoet aan YEAR(dateOfBirth) >= 1988.
--    '1985-12-10' voldoet NIET meer aan die voorwaarde -> de UPDATE wordt geweigerd.
/*
UPDATE vYoungStudents
SET dateOfBirth = '1985-12-10'
WHERE studentId = 4;
*/
GO

-- Oefening 4.3 - Theoriecheck & opruimen
-- a) Nee! Een DELETE-statement (en ook INSERT) kan NIET uitgevoerd worden op een view die opgebouwd
--    is uit meerdere tabellen (vBookOverview combineert Books, Categories, Publishers en Authors).
--    Enkel views op basis van één enkele tabel laten DELETE/INSERT toe (zie H6.7 & H6.8).
-- b) Opruimen:
USE Library;
GO
DROP VIEW IF EXISTS vBookOverview;
GO

USE GradSchool;
GO
DROP VIEW IF EXISTS vYoungStudents;
GO


/* ============================================================================
   DEEL 5 - HET DATAMODEL IMPLEMENTEREN & INDEXEN (H07)
   ============================================================================ */

USE master;
GO

-- Oefening 5.1 - Databank maken en hernoemen
DROP DATABASE IF EXISTS ShopDB;
DROP DATABASE IF EXISTS OefenDB;
GO

CREATE DATABASE OefenDB;
GO

ALTER DATABASE OefenDB
MODIFY NAME = ShopDB;
GO

USE ShopDB;
GO

-- Oefening 5.2 - Tabellen maken met alle 6 constraint-types
CREATE TABLE Klanten (
    klantId          INT IDENTITY NOT NULL,
    naam             NVARCHAR(50) NOT NULL,
    email            NVARCHAR(100) NOT NULL,
    klantCode        UNIQUEIDENTIFIER NOT NULL CONSTRAINT df_Klanten_klantCode DEFAULT NEWID(),
    registratieDatum DATE CONSTRAINT df_Klanten_registratieDatum DEFAULT GETDATE(),
    kredietLimiet    DECIMAL(8, 2) NOT NULL CONSTRAINT df_Klanten_kredietLimiet DEFAULT 500,
    CONSTRAINT pk_Klanten PRIMARY KEY (klantId),
    CONSTRAINT uq_Klanten_email UNIQUE (email),
    CONSTRAINT chk_Klanten_kredietLimiet CHECK (kredietLimiet >= 0)
);

CREATE TABLE Bestellingen (
    bestelId     INT IDENTITY NOT NULL,
    klantId      INT NOT NULL,
    orderDatum   DATETIME2 NOT NULL CONSTRAINT df_Bestellingen_orderDatum DEFAULT GETDATE(),
    totaalBedrag DECIMAL(10, 2),
    CONSTRAINT pk_Bestellingen PRIMARY KEY (bestelId),
    CONSTRAINT fk_Bestellingen_klantId FOREIGN KEY (klantId) REFERENCES Klanten(klantId) ON DELETE CASCADE,
    CONSTRAINT chk_Bestellingen_totaalBedrag CHECK (totaalBedrag > 0)
);
GO

-- Oefening 5.3 - Tabellen wijzigen (ALTER TABLE)
-- a) DEFAULT is nodig omdat reeds bestaande rijen anders NULL zouden krijgen in de nieuwe kolom,
--    wat in tegenspraak is met de NOT NULL-constraint.
ALTER TABLE Klanten
ADD kortingsPercentage TINYINT NOT NULL CONSTRAINT df_Klanten_korting DEFAULT 0;

-- b) Datatype aanpassen:
ALTER TABLE Klanten
ALTER COLUMN naam NVARCHAR(80) NOT NULL;

-- c) CHECK-constraint toevoegen:
ALTER TABLE Klanten
ADD CONSTRAINT chk_korting CHECK (kortingsPercentage BETWEEN 0 AND 50);

-- d) Kolom verwijderen (eerst ALLE constraints op de kolom verwijderen!):
ALTER TABLE Klanten
DROP CONSTRAINT chk_korting;

ALTER TABLE Klanten
DROP CONSTRAINT df_Klanten_korting;

ALTER TABLE Klanten
DROP COLUMN kortingsPercentage;
GO

-- Oefening 5.4 - Indexen maken en verwijderen
CREATE NONCLUSTERED INDEX ix_Bestellingen_klantId
ON Bestellingen (klantId);

CREATE UNIQUE NONCLUSTERED INDEX ix_Klanten_klantCode
ON Klanten (klantCode);

-- c) Verschil:
--    - Een CLUSTERED index bepaalt de fysieke sorteervolgorde van de eigenlijke datarijen
--      in de tabel (het leaf-niveau bevat de data zelf). Er kan maar 1 clustered index per tabel zijn
--      (standaard gemaakt op de PRIMARY KEY).
--    - Een NONCLUSTERED index wordt afzonderlijk van de datarijen opgeslagen en bevat pointers
--      naar de eigenlijke datarijen (zoals de index achteraan in een boek). Er kunnen meerdere
--      non-clustered indexen per tabel zijn.

-- d) Index verwijderen:
DROP INDEX IF EXISTS Bestellingen.ix_Bestellingen_klantId;
GO

-- Oefening 5.5 - Databank in gebruik veilig verwijderen
USE master;
GO

ALTER DATABASE ShopDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
DROP DATABASE IF EXISTS ShopDB;
GO


/* ============================================================================
   DEEL 6 - PROGRAMMEREN IN TRANSACT-SQL (H08)
   ============================================================================ */

USE GradSchool;
GO

-- Oefening 6.1 - Lokale variabelen
DECLARE @minFee INT, @maxFee INT;

SELECT
    @minFee = MIN(fee),
    @maxFee = MAX(fee)
FROM Courses;

SELECT *
FROM Courses
WHERE fee > @minFee AND fee < @maxFee;
GO

-- Oefening 6.2 - De CASE-expressie
SELECT
    studentId,
    firstname,
    lastname,
    gender,
    paid,
    CASE gender
        WHEN 'M' THEN 'Meneer'
        WHEN 'V' THEN 'Mevrouw'
        ELSE 'Onbekend'
    END AS aanspreking,
    CASE
        WHEN paid >= 150 THEN 'Hoog'
        WHEN paid > 0    THEN 'Gedeeltelijk'
        ELSE 'Niet betaald'
    END AS betaalStatus
FROM Students;
GO

-- Oefening 6.3 - IF EXISTS, @@identity en @@rowcount
IF NOT EXISTS (SELECT * FROM Courses WHERE courseName = 'Python')
BEGIN
    INSERT INTO Courses (courseName, fee)
    VALUES ('Python', 80);

    DECLARE @newCourseId INT = @@IDENTITY;

    INSERT INTO StudentsCourses (studentId, courseId)
    VALUES (3, @newCourseId);

    PRINT CONCAT('Inschrijving toegevoegd (rijen: ', @@ROWCOUNT, ') voor courseId ', @newCourseId);
END
ELSE
BEGIN
    PRINT 'De cursus Python bestaat al.';
END
GO

-- Opruimen van testdata uit 6.3:
DELETE FROM StudentsCourses
WHERE studentId = 3
  AND courseId = (SELECT courseId FROM Courses WHERE courseName = 'Python');

DELETE FROM Courses
WHERE courseName = 'Python';
GO

-- Oefening 6.4 - WHILE-lus
DECLARE @id INT = 1;
DECLARE @maxId INT;
DECLARE @courseName NVARCHAR(30);
DECLARE @count INT;

SELECT @maxId = MAX(courseId) FROM Courses;

WHILE @id <= @maxId
BEGIN
    IF EXISTS (SELECT * FROM Courses WHERE courseId = @id)
    BEGIN
        SELECT
            @courseName = C.courseName,
            @count = COUNT(SC.studentId)
        FROM Courses AS C
        LEFT JOIN StudentsCourses AS SC ON C.courseId = SC.courseId
        WHERE C.courseId = @id
        GROUP BY C.courseName;

        PRINT CONCAT('Cursus ', @id, ' (', @courseName, '): ', @count, ' inschrijving(en)');
    END
    SET @id = @id + 1;
END
GO

USE Library;
GO

-- Oefening 6.5 - Tijdelijke tabellen (#...)
DROP TABLE IF EXISTS #TopCustomers;

CREATE TABLE #TopCustomers (
    customerId   INT PRIMARY KEY,
    fullName     NVARCHAR(65),
    lendingCount INT
);

INSERT INTO #TopCustomers (customerId, fullName, lendingCount)
SELECT
    C.customerId,
    CONCAT(C.firstname, ' ', C.lastname),
    COUNT(*)
FROM Customers AS C
JOIN Lendings AS L ON C.customerId = L.customerId
GROUP BY C.customerId, C.firstname, C.lastname
HAVING COUNT(*) >= 2;

SELECT *
FROM #TopCustomers
ORDER BY lendingCount DESC;

SELECT *
FROM tempdb.sys.objects
WHERE name LIKE '#TopCustomers%';

DROP TABLE IF EXISTS #TopCustomers;
GO

-- Oefening 6.6 - Dynamic SQL en SQL-injectie voorkomen
-- Gebruik NOOIT directe stringconcatenatie van gebruikersinvoer, maar parameters via sp_executesql!
DECLARE @sql NVARCHAR(500);
DECLARE @paramdef NVARCHAR(100);
DECLARE @residence NVARCHAR(50);

SET @residence = 'Brugge';
-- Test eventueel met kwaadaardige invoer:
-- SET @residence = 'Brugge'' OR 1=1 --';

SET @sql = N'SELECT * FROM Customers WHERE residence = @parResidence ORDER BY lastname, firstname;';
SET @paramdef = N'@parResidence NVARCHAR(50)';

EXEC sp_executesql @sql, @paramdef, @parResidence = @residence;
GO


/* ============================================================================
   DEEL 7 - STORED PROCEDURES (H09)
   ============================================================================ */

USE Library;
GO

-- Oefening 7.1 - Inputparameters met defaultwaarden
CREATE OR ALTER PROCEDURE spBooksByFilter
    @categoryName NVARCHAR(30) = NULL,
    @minYear      SMALLINT     = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        B.bookId,
        B.title,
        B.yearPublication,
        C.category
    FROM Books AS B
    JOIN Categories AS C ON B.categoryId = C.categoryId
    WHERE (@categoryName IS NULL OR C.category = @categoryName)
      AND (@minYear IS NULL OR B.yearPublication >= @minYear)
    ORDER BY B.yearPublication DESC, B.title ASC;
END
GO

EXEC spBooksByFilter;
EXEC spBooksByFilter @categoryName = 'wetenschappelijk';
EXEC spBooksByFilter @categoryName = 'fictie', @minYear = 1995;
GO

USE GradSchool;
GO

-- Oefening 7.2 - OUTPUT-parameters
CREATE OR ALTER PROCEDURE spGetStudentSummary
    @studentId   INT,
    @courseCount INT OUTPUT,
    @totalFee    INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        @courseCount = COUNT(SC.courseId),
        @totalFee = ISNULL(SUM(C.fee), 0)
    FROM StudentsCourses AS SC
    JOIN Courses AS C ON SC.courseId = C.courseId
    WHERE SC.studentId = @studentId;
END
GO

DECLARE @cnt INT, @tot INT;
EXEC spGetStudentSummary @studentId = 1, @courseCount = @cnt OUTPUT, @totalFee = @tot OUTPUT;
SELECT 1 AS studentId, @cnt AS courseCount, @tot AS totalFee;

EXEC spGetStudentSummary @studentId = 3, @courseCount = @cnt OUTPUT, @totalFee = @tot OUTPUT;
SELECT 3 AS studentId, @cnt AS courseCount, @tot AS totalFee;
GO

-- Oefening 7.3 - RETURN-waarde
CREATE OR ALTER PROCEDURE spCountStudentsBornAfter
    @year INT
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @result INT;
    SELECT @result = COUNT(*)
    FROM Students
    WHERE YEAR(dateOfBirth) > @year;
    RETURN @result;
END
GO

DECLARE @aantal INT;
EXEC @aantal = spCountStudentsBornAfter @year = 1987;
SELECT @aantal AS studentsBornAfter1987;
GO

-- Oefening 7.4 - Stored procedure voor validatie + INSERT + opruimen
CREATE OR ALTER PROCEDURE spEnrollStudent
    @studentId INT,
    @courseId  INT
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT * FROM Students WHERE studentId = @studentId)
    BEGIN
        PRINT 'Fout: opgegeven student bestaat niet.';
        RETURN;
    END

    IF NOT EXISTS (SELECT * FROM Courses WHERE courseId = @courseId)
    BEGIN
        PRINT 'Fout: opgegeven cursus bestaat niet.';
        RETURN;
    END

    IF EXISTS (SELECT * FROM StudentsCourses WHERE studentId = @studentId AND courseId = @courseId)
    BEGIN
        PRINT 'Fout: student is al ingeschreven voor deze cursus.';
        RETURN;
    END

    INSERT INTO StudentsCourses (studentId, courseId)
    VALUES (@studentId, @courseId);
    PRINT 'Inschrijving succesvol toegevoegd.';
END
GO

-- Testen:
EXEC spEnrollStudent @studentId = 99, @courseId = 1; -- ongeldige student
EXEC spEnrollStudent @studentId = 1, @courseId = 1;  -- al ingeschreven
GO

-- Opruimen van de oefenprocedures uit Deel 7:
USE Library;
GO
DROP PROCEDURE IF EXISTS spBooksByFilter;
GO

USE GradSchool;
GO
DROP PROCEDURE IF EXISTS spGetStudentSummary;
DROP PROCEDURE IF EXISTS spCountStudentsBornAfter;
DROP PROCEDURE IF EXISTS spEnrollStudent;
GO


/* ============================================================================
   DEEL 8 - USER-DEFINED FUNCTIONS (H10)
   ============================================================================ */

USE GradSchool;
GO

-- Oefening 8.1 - Scalar Function met aggregatie
CREATE OR ALTER FUNCTION fTotalCourseFee(@studentId INT)
RETURNS INT
AS
BEGIN
    DECLARE @total INT;
    SELECT @total = ISNULL(SUM(C.fee), 0)
    FROM StudentsCourses AS SC
    JOIN Courses AS C ON SC.courseId = C.courseId
    WHERE SC.studentId = @studentId;
    RETURN @total;
END
GO

SELECT
    studentId,
    firstname,
    lastname,
    paid,
    dbo.fTotalCourseFee(studentId) AS totalFee,
    paid - dbo.fTotalCourseFee(studentId) AS difference
FROM Students
ORDER BY studentId;
GO

USE Library;
GO

-- Oefening 8.2 - Scalar Function met strings
CREATE OR ALTER FUNCTION fInitials(
    @firstname NVARCHAR(30),
    @lastname  NVARCHAR(30)
)
RETURNS NVARCHAR(10)
AS
BEGIN
    RETURN CONCAT(
        UPPER(LEFT(LTRIM(@firstname), 1)), '. ',
        UPPER(LEFT(LTRIM(@lastname), 1)), '.'
    );
END
GO

SELECT
    authorId,
    firstname,
    lastname,
    dbo.fInitials(firstname, lastname) AS initials
FROM Authors
ORDER BY lastname, firstname;
GO

-- Oefening 8.3 - Inline Table-Valued Function met parameter
CREATE OR ALTER FUNCTION fBooksByAuthor(@authorId INT)
RETURNS TABLE
AS
RETURN (
    SELECT
        B.bookId,
        B.title,
        B.yearPublication,
        C.category,
        P.publisher
    FROM Books AS B
    JOIN Categories AS C ON B.categoryId = C.categoryId
    JOIN Publishers AS P ON B.publisherId = P.publisherId
    WHERE B.authorId = @authorId
);
GO

SELECT F.*, L.lendingDate
FROM dbo.fBooksByAuthor(11) AS F
LEFT JOIN Lendings AS L ON F.bookId = L.bookId
ORDER BY F.bookId, L.lendingDate;
GO

USE GradSchool;
GO

-- Oefening 8.4 - Inline Table-Valued Function zonder parameter
CREATE OR ALTER FUNCTION fUnpaidStudents()
RETURNS TABLE
AS
RETURN (
    SELECT *
    FROM Students AS S
    WHERE S.paid = 0
      AND EXISTS (
          SELECT *
          FROM StudentsCourses AS SC
          WHERE SC.studentId = S.studentId
      )
);
GO

SELECT *
FROM dbo.fUnpaidStudents()
ORDER BY lastname, firstname;
GO

-- Opruimen van de oefenfuncties uit Deel 8:
USE Library;
GO
DROP FUNCTION IF EXISTS fInitials;
DROP FUNCTION IF EXISTS fBooksByAuthor;
GO

USE GradSchool;
GO
DROP FUNCTION IF EXISTS fTotalCourseFee;
DROP FUNCTION IF EXISTS fUnpaidStudents;
GO


/* ============================================================================
   DEEL 9 - DML-TRIGGERS (H11)
   ============================================================================ */

USE GradSchool;
GO

-- Oefening 9.1 - AFTER INSERT, UPDATE trigger met ROLLBACK
-- (Opmerking: bij voorwaarden op 1 rij zoals paid BETWEEN 0 AND 2000 kan ook een
--  CHECK-constraint gebruikt worden; triggers gebruik je vooral voor complexere regels.)
CREATE OR ALTER TRIGGER trCheckStudentPaid
ON Students
AFTER INSERT, UPDATE
AS
IF EXISTS (
    SELECT *
    FROM inserted
    WHERE paid < 0 OR paid > 2000
)
BEGIN
    PRINT 'Ongeldig betaald bedrag: paid moet tussen 0 en 2000 euro liggen.';
    ROLLBACK TRANSACTION;
END
GO

-- Test (wordt teruggedraaid door de trigger):
/*
UPDATE Students SET paid = -10 WHERE studentId = 1;
*/
DROP TRIGGER IF EXISTS trCheckStudentPaid;
GO

-- Oefening 9.2 - AFTER INSERT trigger met aggregatie
CREATE OR ALTER TRIGGER trMaxFourCourses
ON StudentsCourses
AFTER INSERT, UPDATE
AS
IF EXISTS (
    SELECT SC.studentId
    FROM StudentsCourses AS SC
    WHERE SC.studentId IN (SELECT studentId FROM inserted)
    GROUP BY SC.studentId
    HAVING COUNT(*) > 4
)
BEGIN
    PRINT 'Een student mag voor maximaal 4 cursussen ingeschreven zijn.';
    ROLLBACK TRANSACTION;
END
GO

-- Test (student 1 heeft al 4 cursussen, dus (1, 5) wordt geblokkeerd):
/*
INSERT INTO StudentsCourses (studentId, courseId) VALUES (1, 5);
*/
DROP TRIGGER IF EXISTS trMaxFourCourses;
GO

-- Oefening 9.3 - AFTER UPDATE trigger met UPDATE(kolom), deleted en inserted
CREATE OR ALTER TRIGGER trAuditCourseFee
ON Courses
AFTER UPDATE
AS
IF UPDATE(fee)
BEGIN
    SELECT
        I.courseId,
        I.courseName,
        D.fee AS oldFee,
        I.fee AS newFee
    FROM inserted AS I
    JOIN deleted AS D ON I.courseId = D.courseId;
END
ELSE
BEGIN
    PRINT 'De cursusprijs (fee) werd niet gewijzigd.';
END
GO

-- Testen:
UPDATE Courses SET fee = 60 WHERE courseId = 1;         -- toont oldFee=50, newFee=60
UPDATE Courses SET fee = 50 WHERE courseId = 1;         -- terugzetten naar 50
UPDATE Courses SET courseName = 'C#' WHERE courseId = 1;-- print melding
DROP TRIGGER IF EXISTS trAuditCourseFee;
GO

USE Library;
GO

-- Oefening 9.4 - INSTEAD OF DELETE trigger
CREATE OR ALTER TRIGGER trProtectCategories
ON Categories
INSTEAD OF DELETE
AS
PRINT 'Categorieën mogen niet verwijderd worden!';
GO

-- Test: categorie 1 blijft behouden omdat INSTEAD OF in de plaats van DELETE draait
DELETE FROM Categories WHERE categoryId = 1;
SELECT * FROM Categories WHERE categoryId = 1;

DROP TRIGGER IF EXISTS trProtectCategories;
GO


/* ============================================================================
   DEEL 10 - NORMALISATIE (H12)
   ============================================================================ */

/*
Oefening 10.1 - Fitnessclub / Groepslessen

  0NV:
    0NFInschrijvingen(lidId, naam, voornaam, email,
        RG(lesCode, lesNaam, lokaal, docentId, docentNaam, docentMail, inschrijvingsDatum, betaald))

  1NV (Repeating group wegwerken + kopie van originele sleutel + PK & FK definiëren):
    - 1NFLeden(lidId, naam, voornaam, email)
        PK: lidId
    - 1NFLedenLessen(lidId, lesCode, lesNaam, lokaal, docentId, docentNaam, docentMail, inschrijvingsDatum, betaald)
        PK: (lidId, lesCode)
        FK: lidId -> 1NFLeden(lidId)

  2NV (Partiële afhankelijkheden van samengestelde PK wegwerken):
    In 1NFLedenLessen hangen enkel inschrijvingsDatum en betaald af van de gehele PK (lidId, lesCode).
    lesNaam, lokaal, docentId, docentNaam en docentMail hangen enkel af van lesCode!
    - 2NFLeden(lidId, naam, voornaam, email)
        PK: lidId
    - 2NFLedenLessen(lidId, lesCode, inschrijvingsDatum, betaald)
        PK: (lidId, lesCode)
        FK1: lidId -> 2NFLeden(lidId)
        FK2: lesCode -> 2NFLessen(lesCode)
    - 2NFLessen(lesCode, lesNaam, lokaal, docentId, docentNaam, docentMail)
        PK: lesCode

  3NV (Transitieve afhankelijkheden van de PK wegwerken):
    In 2NFLessen hangen docentNaam en docentMail af van docentId (en dus transitief van lesCode).
    - 3NFLeden(lidId, naam, voornaam, email)
        PK: lidId
    - 3NFLedenLessen(lidId, lesCode, inschrijvingsDatum, betaald)
        PK: (lidId, lesCode)
        FK1: lidId -> 3NFLeden(lidId)
        FK2: lesCode -> 3NFLessen(lesCode)
    - 3NFLessen(lesCode, lesNaam, lokaal, docentId)
        PK: lesCode
        FK: docentId -> 3NFDocenten(docentId)
    - 3NFDocenten(docentId, docentNaam, docentMail)
        PK: docentId
*/


/*
Oefening 10.2 - Garage / Onderhoudsfiche (dubbele repeating group)

  0NV:
    0NFGarage(voertuigId, nummerplaat, merk, model, eigenaarId, eigenaarNaam, eigenaarTel,
        RG(schadeType),
        RG(onderhoudCode, omschrijving, standaardPrijs, techniekerId, techniekerNaam, aantalUren, opmerking))

  1NV (Beide repeating groups verliesloos splitsen):
    - 1NFVoertuigen(voertuigId, nummerplaat, merk, model, eigenaarId, eigenaarNaam, eigenaarTel)
        PK: voertuigId
    - 1NFVoertuigSchades(voertuigId, schadeType)
        PK: (voertuigId, schadeType)
        FK: voertuigId -> 1NFVoertuigen(voertuigId)
    - 1NFVoertuigOnderhouden(voertuigId, onderhoudCode, omschrijving, standaardPrijs, techniekerId, techniekerNaam, aantalUren, opmerking)
        PK: (voertuigId, onderhoudCode)
        FK: voertuigId -> 1NFVoertuigen(voertuigId)

  2NV (Partiële afhankelijkheden in tabellen met samengestelde PK wegwerken):
    In 1NFVoertuigOnderhouden hangen omschrijving, standaardPrijs, techniekerId en techniekerNaam
    enkel af van onderhoudCode (een deel van de PK).
    - 2NFVoertuigen(voertuigId, nummerplaat, merk, model, eigenaarId, eigenaarNaam, eigenaarTel)
        PK: voertuigId
    - 2NFVoertuigSchades(voertuigId, schadeType)
        PK: (voertuigId, schadeType)
        FK: voertuigId -> 2NFVoertuigen(voertuigId)
    - 2NFVoertuigOnderhouden(voertuigId, onderhoudCode, aantalUren, opmerking)
        PK: (voertuigId, onderhoudCode)
        FK1: voertuigId -> 2NFVoertuigen(voertuigId)
        FK2: onderhoudCode -> 2NFOnderhouden(onderhoudCode)
    - 2NFOnderhouden(onderhoudCode, omschrijving, standaardPrijs, techniekerId, techniekerNaam)
        PK: onderhoudCode

  3NV (Transitieve afhankelijkheden wegwerken in 2NFVoertuigen én 2NFOnderhouden):
    - eigenaarNaam, eigenaarTel zijn transitief afhankelijk via eigenaarId in 2NFVoertuigen.
    - techniekerNaam is transitief afhankelijk via techniekerId in 2NFOnderhouden.
    Resultaat in 3NV:
    - 3NFVoertuigen(voertuigId, nummerplaat, merk, model, eigenaarId)
        PK: voertuigId
        FK: eigenaarId -> 3NFEigenaars(eigenaarId)
    - 3NFEigenaars(eigenaarId, eigenaarNaam, eigenaarTel)
        PK: eigenaarId
    - 3NFVoertuigSchades(voertuigId, schadeType)
        PK: (voertuigId, schadeType)
        FK: voertuigId -> 3NFVoertuigen(voertuigId)
    - 3NFVoertuigOnderhouden(voertuigId, onderhoudCode, aantalUren, opmerking)
        PK: (voertuigId, onderhoudCode)
        FK1: voertuigId -> 3NFVoertuigen(voertuigId)
        FK2: onderhoudCode -> 3NFOnderhouden(onderhoudCode)
    - 3NFOnderhouden(onderhoudCode, omschrijving, standaardPrijs, techniekerId)
        PK: onderhoudCode
        FK: techniekerId -> 3NFTechniekers(techniekerId)
    - 3NFTechniekers(techniekerId, techniekerNaam)
        PK: techniekerId
*/


/*
Oefening 10.3 - Anomalieën in 1NFOrderDetails(orderId, productId, productName, price, amount)
  a) Insert-anomalie (toevoegen):
     Je kunt geen nieuw product (bv. productId 999999, 'Muis', 15 euro) toevoegen zolang er nog geen
     bestelling (orderId) voor dat product bestaat, omdat orderId deel uitmaakt van de PK (NOT NULL).
  b) Update-anomalie (wijzigen):
     Als product 'Plug' in 100 verschillende bestellingen voorkomt, worden productName en price
     100 keer herhaald. Als de prijs wijzigt, moet je alle 100 rijen bijwerken (kans op inconsistentie).
  c) Delete-anomalie (verwijderen):
     Als je de enige orderlijn voor product 'Televisie' verwijdert (omdat de bestelling geannuleerd wordt),
     verlies je meteen ook alle productinformatie (productName en price) over 'Televisie'.
*/


/* ============================================================================
   DEEL 11 - ANTWOORDEN PROEFEXAMEN (11 VRAGEN)
   ============================================================================ */

USE GradSchool;
GO

-- Vraag 1
-- Studenten geboren in juli t.e.m. december met paid > 0, sortering op geboortedag ASC, jaar DESC:
SELECT *
FROM Students
WHERE MONTH(dateOfBirth) BETWEEN 7 AND 12
  AND paid > 0
ORDER BY DAY(dateOfBirth) ASC, YEAR(dateOfBirth) DESC;
GO

-- Vraag 2
-- Vrouwelijke studenten met hun cursussen (inclusief vrouwen zonder cursus):
-- Valkuil: zet S.gender = 'V' in WHERE (mag bij LEFT JOIN omdat S links staat!), maar filter
-- nooit op een kolom van de rechtertabel in WHERE zonder rekening te houden met NULL.
SELECT S.*, C.*
FROM Students AS S
LEFT JOIN StudentsCourses AS SC ON S.studentId = SC.studentId
LEFT JOIN Courses AS C ON SC.courseId = C.courseId
WHERE S.gender = 'V'
ORDER BY S.lastname ASC, S.firstname ASC, C.fee DESC;
GO

-- Vraag 3
-- Cursus(sen) met het laagste aantal inschrijvingen (inclusief 0 inschrijvingen):
-- Oplossing 1 (met TOP 1 WITH TIES):
SELECT TOP (1) WITH TIES C.courseId, C.courseName
FROM Courses AS C
LEFT JOIN StudentsCourses AS SC ON C.courseId = SC.courseId
GROUP BY C.courseId, C.courseName
ORDER BY COUNT(SC.studentId) ASC;

-- Oplossing 2 (met HAVING en niet-gecorreleerde subquery):
SELECT C.courseId, C.courseName
FROM Courses AS C
LEFT JOIN StudentsCourses AS SC ON C.courseId = SC.courseId
GROUP BY C.courseId, C.courseName
HAVING COUNT(SC.studentId) = (
    SELECT TOP (1) COUNT(SC2.studentId)
    FROM Courses AS C2
    LEFT JOIN StudentsCourses AS SC2 ON C2.courseId = SC2.courseId
    GROUP BY C2.courseId
    ORDER BY COUNT(SC2.studentId) ASC
);
GO

-- Vraag 4
-- Studenten die voor geen enkele cursus van 100 euro (fee = 100) zijn ingeschreven:
-- Oplossing 1 (met NOT IN):
SELECT *
FROM Students
WHERE studentId NOT IN (
    SELECT SC.studentId
    FROM StudentsCourses AS SC
    JOIN Courses AS C ON SC.courseId = C.courseId
    WHERE C.fee = 100
)
ORDER BY studentId;

-- Oplossing 2 (met NOT EXISTS - veilig ook als er NULLs in de subquery zouden zitten):
SELECT *
FROM Students AS S
WHERE NOT EXISTS (
    SELECT *
    FROM StudentsCourses AS SC
    JOIN Courses AS C ON SC.courseId = C.courseId
    WHERE SC.studentId = S.studentId
      AND C.fee = 100
)
ORDER BY S.studentId;
GO

-- Vraag 5
-- Studenten die meer betaald hebben dan het gemiddelde betaalde bedrag:
SELECT *
FROM Students
WHERE paid > (
    SELECT AVG(paid)
    FROM Students
)
ORDER BY paid DESC, lastname ASC, firstname ASC;
GO

-- Vraag 6
-- Alle cursussen met aantal ingeschreven studenten en totale opbrengst:
-- Valkuil: gebruik COUNT(SC.studentId) en COUNT(SC.studentId) * C.fee (niet SUM(C.fee),
-- want bij LEFT JOIN zou een cursus met 0 studenten anders 1x C.fee als som geven!).
SELECT
    C.courseId,
    C.courseName,
    C.fee,
    COUNT(SC.studentId) AS numberOfStudents,
    COUNT(SC.studentId) * C.fee AS totalRevenue
FROM Courses AS C
LEFT JOIN StudentsCourses AS SC ON C.courseId = SC.courseId
GROUP BY C.courseId, C.courseName, C.fee
ORDER BY numberOfStudents DESC, C.courseId ASC;
GO

-- Vraag 7
-- Studenten die 'SQL' volgen, maar NIET 'Excel':
-- Valkuil: WHERE C.courseName = 'SQL' AND C.courseName != 'Excel' in één JOIN werkt NIET,
-- want een student die beide volgt heeft nog altijd een rij voor 'SQL'!
SELECT *
FROM Students
WHERE studentId IN (
    SELECT SC.studentId
    FROM StudentsCourses AS SC
    JOIN Courses AS C ON SC.courseId = C.courseId
    WHERE C.courseName = 'SQL'
)
  AND studentId NOT IN (
    SELECT SC.studentId
    FROM StudentsCourses AS SC
    JOIN Courses AS C ON SC.courseId = C.courseId
    WHERE C.courseName = 'Excel'
)
ORDER BY lastname, firstname;
GO

-- Vraag 8
-- A. View aanmaken:
CREATE OR ALTER VIEW vStudentCourseBalances
AS
SELECT
    S.studentId,
    S.firstname,
    S.lastname,
    S.gender,
    S.paid,
    ISNULL(SUM(C.fee), 0) AS totalFee
FROM Students AS S
LEFT JOIN StudentsCourses AS SC ON S.studentId = SC.studentId
LEFT JOIN Courses AS C ON SC.courseId = C.courseId
GROUP BY S.studentId, S.firstname, S.lastname, S.gender, S.paid;
GO

-- B. View bevragen:
SELECT *
FROM vStudentCourseBalances
WHERE gender = 'V'
  AND paid < totalFee
ORDER BY studentId;
GO

-- Vraag 9
-- A. Stored procedure aanmaken:
CREATE OR ALTER PROCEDURE spRegisterPayment
    @studentId INT,
    @amount    INT
AS
BEGIN
    SET NOCOUNT ON;

    IF @amount <= 0
    BEGIN
        PRINT 'Fout: het bedrag moet groter zijn dan 0.';
        RETURN;
    END

    UPDATE Students
    SET paid = ISNULL(paid, 0) + @amount
    WHERE studentId = @studentId;
END
GO

-- B. Stored procedure uitvoeren:
EXEC spRegisterPayment @studentId = 3, @amount = 50;
-- (Optioneel terugzetten naar beginwaarde 0 na het oefenen: UPDATE Students SET paid = 0 WHERE studentId = 3;)
GO

-- Vraag 10
-- A. Scalaire functie aanmaken:
CREATE OR ALTER FUNCTION fCountStudentsInCourse(@courseId INT)
RETURNS INT
AS
BEGIN
    DECLARE @count INT;
    SELECT @count = COUNT(*)
    FROM StudentsCourses
    WHERE courseId = @courseId;
    RETURN @count;
END
GO

-- B. Scalaire functie gebruiken (let op verplichte schema-prefix dbo.!):
SELECT
    courseId,
    courseName,
    dbo.fCountStudentsInCourse(courseId) AS numberOfStudents
FROM Courses
ORDER BY numberOfStudents DESC, courseId ASC;
GO

-- Vraag 11
-- Trigger aanmaken:
CREATE OR ALTER TRIGGER trMinPaidForEnrollment
ON StudentsCourses
AFTER INSERT
AS
IF EXISTS (
    SELECT *
    FROM inserted AS I
    JOIN Students AS S ON I.studentId = S.studentId
    WHERE S.paid < 50 OR S.paid IS NULL
)
BEGIN
    PRINT 'Inschrijving geweigerd: de student moet minstens 50 euro betaald hebben.';
    ROLLBACK TRANSACTION;
END
GO

-- Optioneel testen en opruimen na het oefenen van het proefexamen:
/*
INSERT INTO StudentsCourses (studentId, courseId) VALUES (13, 1); -- wordt geblokkeerd (paid = 0)
*/
DROP VIEW IF EXISTS vStudentCourseBalances;
DROP PROCEDURE IF EXISTS spRegisterPayment;
DROP FUNCTION IF EXISTS fCountStudentsInCourse;
DROP TRIGGER IF EXISTS trMinPaidForEnrollment;
GO
