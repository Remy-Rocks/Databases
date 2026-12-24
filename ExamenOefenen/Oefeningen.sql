/*
================================================================================
  DATABASES (MTS1 - Graduaat Programmeren, Howest)
  VOLLEDIG OEFENPAKKET (H01 - H12) + PROEFEXAMEN
================================================================================
  Dialect     : Microsoft SQL Server (T-SQL)
  Databanken  : Library & GradSchool (plus tijdelijke oefendatabank voor DDL)
  Antwoorden  : Zie het aparte bestand [Antwoorden.sql]

  Tabellen ter referentie:
  [Library]
    - Authors(authorId, lastname, firstname)
    - Categories(categoryId, category)
    - Publishers(publisherId, publisher)
    - Books(bookId, title, yearPublication, authorId, categoryId, publisherId)
    - Customers(customerId, lastname, firstname, residence)
    - Lendings(lendingId, bookId, customerId, lendingDate)

  [GradSchool]
    - Students(studentId, firstname, lastname, dateOfBirth, gender, paid)
    - Courses(courseId, courseName, fee)
    - StudentsCourses(studentId, courseId)

  Tip in DataGrip:
    Plaats je cursor op een query en druk op Ctrl+Enter om alleen dat statement
    uit te voeren. Zorg dat je eerst de juiste databank activeert met USE ...
================================================================================
*/


/* ============================================================================
   DEEL 1 - THEORIE, SLEUTELS & DATATYPES (H01 & H03)
   Beantwoord de vragen hieronder in commentaar.
   ============================================================================ */

-- Oefening 1.1 - Sleutels & integriteit
-- Leg kort het verschil uit tussen:
--   a) Primaire sleutel (PK)
--   b) Kandidaat-sleutel
--   c) Alternatieve sleutel
--   d) Refererende / vreemde sleutel (FK)
-- Geef voor elke sleutelsoort een concreet voorbeeld uit de databank Library of GradSchool.
-- Antwoord:
--   a) PRIMAIRE-SLEUTEL:
--      is een kolom (of een combinatie van een aantal kolommen) uit die tabel gebruikt kan worden.
--      Die tabel moet een waarde hebben en mag geen duplicaten hebben
--      Voorbeeld: employeeNumber in Employees, functionName in Functions, branchName in Branches
    
--   b) KANDIDAAT-SLEUTEL:
--      tabellen bezitten meer dan 1 kolom (of een combinatie van kolommen) die aangewezen kunnen
--      worden als de primaire sleutel. Ze bezitten allemaal de eigenschappen van een primaire sleutel. Deze
--      kolommen (of combinatie) worden kandidaat-sleutels genoemd. Slechts 1 daarvan wordt echter
--      aangewezen als de primaire sleutel.
--   c) ALTERNATIEVE-SLEUTEL:
--      Een kandidaat-sleutel die niet de primaire sleutel van een tabel vormt, wordt een alternatieve sleutel.
--      Een tabel heeft 0 of meer alternatieve sleutels die kunnen gedefinieerd als primaire sleutel.
--      Het begrip kandidaat-sleutel is dus de verzameling van alle primaire en alternatieve sleutels.
--   d) REFERERENDE-SLEUTEL:
--      Is een kolom (of een combinatie van kolommen) in een tabel waarvan de populatie
--      een deelverzameling is van de populatie van de primaire sleutel van een (andere) tabel.
--      Oftewel een foreign key (FK).
--      Met de FK kunnen we koppelingen of relaties gaan maken tussen 2 of meerdere tabellen.


-- Oefening 1.2 - SQL Server datatypes kiezen (H03)
-- Kies het meest geschikte SQL Server-datatype voor elk van deze kolommen en motiveer kort:
--   a) Een geldbedrag tot 9999,99 euro dat exact (zonder afrondingsfouten) moet worden opgeslagen.
--   b) Een landcode van exact 2 tekens (bv. 'BE', 'NL').
--   c) Een voornaam die ook internationale Unicode-tekens moet ondersteunen (maximaal 50 tekens).
--   d) Een vlag die aangeeft of een student al dan niet geslaagd is (0, 1 of NULL).
--   e) Een globaal unieke sleutel die automatisch gegenereerd wordt met NEWID().
-- Antwoord:
--   a) Decimal of Numeric
--   b) Char(2)
--   c) nvarchar(50)
--   d) bit
--   e) Uniqueidentifier


-- Oefening 1.3 - Verwerkingsvolgorde van SELECT (H04.2)
-- Zet deze 6 clausules in de volgorde waarin SQL Server ze intern verwerkt (1 t.e.m. 6):
--   HAVING | SELECT | WHERE | FROM/JOIN | ORDER BY | GROUP BY
-- Leg daarna uit:
--   a) Waarom mag je geen aggregaatfuncties (bv. COUNT(*)) gebruiken in een WHERE-clausule?
--   b) Waarom werkt een kolomalias uit SELECT wél in ORDER BY, maar niet in WHERE?
-- Antwoord:
--      Volgorde:
--      FROM / JOIN
--      WHERE
--      GROUP BY
--      HAVING
--      SELECT
--      ORDER BY
--   a) Je mag geen aggregaatfuncties zoals COUNT(*), SUM() of AVG()
--      gebruiken in een WHERE-clausule omdat WHERE wordt uitgevoerd
--      vóórdat de rijen worden gegroepeerd en samengevat.
--   b) de order of execution is select 1 van de laatste dingen die uitgevoerd wordt vandaar dat where niet gebruikt kan worden hiervoor.


-- Oefening 1.4 - View, Stored Procedure, Scalar UDF, Inline TVF of Trigger? (H10.4 & H11)
-- Welk database-object kies je voor elk scenario en waarom?
--   a) Je wilt een herbruikbare berekening schrijven die voor 1 klant het aantal uitleningen
--      teruggeeft, zodat je die rechtstreeks in de SELECT- en WHERE-clausule kunt gebruiken.
--   b) Je wilt een complexe JOIN verbergen achter een virtuele tabel zonder parameters.
--   c) Je wilt een reeks statements verpakken die een nieuw boek toevoegt én een foutcode teruggeeft.
--   d) Je wilt automatisch verhinderen dat iemand een boek toevoegt met een toekomstig uitgiftejaar.
-- Antwoord:
--   a) Scalar UDF
--   b) view
--   c) Stored Procedure
--   d) trigger


/* ============================================================================
   DEEL 2 - RAADPLEGEN VAN DATA MET SELECT (H04)
   ============================================================================ */

USE Library;
GO

-- Oefening 2.1 - TOP WITH TIES en OFFSET / FETCH
-- a) Geef de 2 oudste boeken (laagste yearPublication) uit Books.
--    Als meerdere boeken op de gedeelde 2e plaats staan, moeten ze allemaal getoond worden.
-- b) Schrijf een tweede query die alle boeken sorteert op bookId oplopend,
--    de eerste 5 boeken overslaat en enkel de volgende 5 boeken (6 t.e.m. 10) toont.
-- Jouw antwoord (a):
select top 2 with ties *
from Books B
order by B.yearPublication
-- Jouw antwoord (b):
select *
from Books B
order by B.bookId
offset 5 rows
fetch next 5 rows only
GO

-- Oefening 2.2 - WHERE met LIKE-wildcards (_ en %), IN en haakjes
-- Geef een alfabetische lijst (op lastname, firstname) van alle klanten uit 'Brugge' of 'Gent'
-- waarvan de voornaam uit exact 4 tekens bestaat OF de familienaam begint met 'Van'.
-- Let op de voorrang van AND en OR!
-- Jouw antwoord:
select *
from Customers C
where C.residence in('Brugge','Gent')
and C.firstname like '____'
or C.lastname like 'Van%'
order by lastname,firstname

GO

-- Oefening 2.3 - Stringfuncties & sortering zonder spaties
-- Geef van alle klanten waarvan de familienaam uit meerdere woorden bestaat (bevat een spatie):
--   - customerId
--   - fullName: voornaam gevolgd door spatie gevolgd door familienaam in HOOFDLETTERS
--               (bv. 'Eric VANDE KERCKHOVE')
--   - firstPartLastname: enkel het eerste woord van de familienaam (zonder spatie erachter!)
-- Sorteer alfabetisch op familienaam zonder rekening te houden met spaties.
-- Jouw antwoord:

select 
    c.customerId,
    concat(c.firstname,' ',upper(c.lastname)) as fullName,
    left(c.lastname, charindex(' ',c.lastname) -1) as firstPartLastname
from Customers c
where charindex(' ',c.lastname) > 0
order by replace(c.lastname, ' ',''),c.firstname;

GO

-- Oefening 2.4 - Datumfuncties & CONVERT
-- Geef van alle uitleningen die plaatsvonden in de maand mei (5) of september (9):
--   - lendingId
--   - bookId
--   - formattedDate: de uitleendatum geformatteerd als dd-mm-yyyy (stijl 105)
--   - monthsAgo: het aantal maanden geleden dat het boek werd uitgeleend t.o.v. vandaag
-- Sorteer chronologisch (oudste uitleendatum bovenaan).
-- Jouw antwoord:
select 
    lendingId,
    bookId,
    convert(varchar(10),lendingDate,105) as formattedDate,
    datediff(month,lendingDate,getdate()) as monthsAgo
from Lendings
where month(lendingDate) in(5,9)
order by lendingDate

GO

-- Oefening 2.5 - Soundex-functies
-- Geef alle auteurs (Authors.*) waarvan de familienaam klinkt als 'Claes',
-- samen met hun soundex-code als kolom soundexCode.
-- Jouw antwoord:
select *, soundex(lastname) as soundexCode
from Authors
where difference(lastname,'Claes') = 4
order by lastname,firstname

GO

-- Oefening 2.6 - Aggregaatfuncties, GROUP BY en HAVING
-- Geef per categorienaam (category) uit Categories:
--   - category
--   - numberOfBooks (aantal boeken in die categorie)
--   - oldestYear (oudste uitgiftejaar)
--   - newestYear (meest recente uitgiftejaar)
-- Toon enkel de categorieën waarin minstens 8 boeken zijn uitgegeven.
-- Sorteer dalend op numberOfBooks.
-- Jouw antwoord:
select 
    c.category,
    count(b.bookId) as numberOfBooks,
    min(b.yearPublication) as oldestYear,
    max(b.yearPublication) as newestYear
from Categories c
join Books b on c.categoryId = b.categoryId
group by c.category,c.category
having count(b.bookId) >= 8
order by numberOfBooks desc 


GO

-- Oefening 2.7 - INNER JOIN over meerdere tabellen
-- Geef een overzicht van alle uitleningen uit de jaren 2017 en 2020.
-- Toon: lendingDate, title, auteur (A.firstname, A.lastname), publisher en residence van de klant.
-- Sorteer dalend op lendingDate en bij gelijke datum stijgend op title.
-- Jouw antwoord:
select
    L.lendingDate,
    B.title,
    A.firstname,
    A.lastname,
    P.publisher,
    C.residence
from Lendings L
join Books B on L.bookId = B.bookId
join Authors A on B.authorId = A.authorId
join Publishers P on B.publisherId = P.publisherId
join Customers C on L.customerId = C.customerId
where year(L.lendingDate) in(2017,2020)
order by lendingDate desc,b.title
GO

-- Oefening 2.8 - Self-join (JOIN op dezelfde tabel)
-- Geef alle paren van verschillende klanten (C1 en C2) die in dezelfde stad (residence) wonen
-- én waarvan de familienaam met dezelfde beginletter begint.
-- Toon van beide klanten customerId, firstname, lastname en de gedeelde residence.
-- Zorg dat elk koppel maar één keer voorkomt (geen omgekeerde duplicaten en niet met zichzelf).
-- Jouw antwoord:
select *
from Customers C1
join Customers C2 on C1.residence = C2.residence
and left(C1.lastname,1) = left(C2.lastname,1)
and C1.customerId < C2.customerId
order by C1.residence,C1.lastname,C2.lastname

GO

-- Oefening 2.9 - LEFT JOIN + COUNT(kolom) vs COUNT(*)
-- Geef van ALLE uitgevers (Publishers.*) het aantal boeken dat ze hebben uitgegeven
-- (numberOfBooks) en het aantal verschillende auteurs waarmee ze samenwerkten
-- (numberOfDistinctAuthors).
-- Ook uitgevers die nog geen enkel boek hebben uitgegeven moeten in de lijst staan (met 0!).
-- Sorteer dalend op numberOfBooks en vervolgens alfabetisch op publisher.
-- Jouw antwoord:


GO

-- Oefening 2.10 - LEFT JOIN / NOT EXISTS (opgelet voor dubbele valkuil!)
-- Geef alle auteurs (Authors.*) waarvan nog NOOIT een boek werd uitgeleend.
-- Let op: zowel auteurs zonder boeken als auteurs met boeken die nog nooit uitgeleend zijn,
-- moeten in het resultaat voorkomen! Auteurs van wie minstens één boek ooit werd uitgeleend,
-- mogen NIET voorkomen. Sorteer alfabetisch op lastname, firstname.
-- Jouw antwoord:


GO

-- Oefening 2.11 - Niet-gecorreleerde subquery
-- Geef alle gegevens van de boeken (Books.*) die:
--   1) uitgegeven zijn door dezelfde uitgever als het boek 'Kartonnen dozen', ÉN
--   2) een uitgiftejaar hebben dat groter is dan het gemiddelde uitgiftejaar van alle boeken.
-- Sorteer dalend op yearPublication.
-- Jouw antwoord:


GO

-- Oefening 2.12 - Gecorreleerde subquery (in WHERE en in SELECT)
-- Geef voor het oudste boek (kleinste yearPublication) uit elke categorie:
--   - bookId, title, categoryId, yearPublication
--   - timesLent: het aantal keer dat dit boek werd uitgeleend (via een subquery in SELECT)
-- Sorteer op categoryId oplopend.
-- Jouw antwoord:


GO

-- Oefening 2.13 - SELECT INTO
-- Maak via SELECT INTO een nieuwe tabel BooksArchive2000 aan met bookId, title, yearPublication
-- en publisher van alle boeken die vóór het jaar 2000 zijn uitgegeven.
-- Controleer de inhoud met SELECT * en verwijder de tabel nadien weer met DROP TABLE IF EXISTS.
-- Jouw antwoord:


GO

USE GradSchool;
GO

-- Oefening 2.14 - Aggregaten & HAVING over meerdere tabellen (GradSchool)
-- Geef een overzicht van alle studenten die minstens 1 cursus volgen en die minder betaald
-- hebben (paid) dan de totale kostprijs (SUM(fee)) van hun ingeschreven cursussen.
-- Toon: studentId, firstname, lastname, paid, totalFee en balanceDue (totalFee - paid).
-- Sorteer dalend op balanceDue.
-- Jouw antwoord:


GO


/* ============================================================================
   DEEL 3 - DATA TOEVOEGEN, WIJZIGEN EN VERWIJDEREN (H05)
   ============================================================================ */

USE Library;
GO

-- Oefening 3.1 - INSERT INTO ... VALUES (meerdere rijen + gerelateerde rij)
-- Voeg in één INSERT-statement twee nieuwe auteurs toe aan Authors:
--   - authorId 30: Peeters Jeroen
--   - authorId 31: Maes Sofie
-- Voeg daarna een nieuw boek toe aan Books:
--   - bookId 50, title 'SQL in de praktijk', yearPublication 2025,
--     authorId 30, categoryId 3, publisherId 9.
-- Jouw antwoord:


GO

-- Oefening 3.2 - INSERT INTO ... SELECT
-- a) Maak een lege tabel BooksBackup met exact dezelfde kolommen als Books (zonder rijen).
-- b) Voeg via INSERT INTO ... SELECT alle boeken uit categorie 3 ('wetenschappelijk')
--    die na 1995 zijn uitgegeven toe aan BooksBackup.
-- Jouw antwoord:


GO

-- Oefening 3.3 - UPDATE met JOIN of subquery
-- Verhoog in de tabel BooksBackup het yearPublication met 1 voor alle boeken
-- die uitgegeven werden bij uitgever 'Academic Service'.
-- Jouw antwoord:


GO

-- Oefening 3.4 - DELETE en referentiële integriteit (FK-volgorde)
-- a) Wat gebeurt er als je nu meteen DELETE FROM Authors WHERE authorId = 30 probeert?
--    Leg in commentaar uit waarom.
-- b) Schrijf de juiste reeks DELETE/DROP-statements in de correcte volgorde om boek 50,
--    auteurs 30 & 31, en de tijdelijke tabel BooksBackup weer netjes op te ruimen.
-- Jouw antwoord:


GO


/* ============================================================================
   DEEL 4 - VIEWS MAKEN EN GEBRUIKEN (H06)
   ============================================================================ */

USE Library;
GO

-- Oefening 4.1 - View aanmaken en bevragen
-- a) Maak een view vBookOverview die voor alle boeken toont:
--    bookId, title, yearPublication, category, publisher en authorName (firstname + ' ' + lastname).
-- b) Gebruik deze view in een SELECT-query om per category het aantal boeken te tellen
--    die vanaf 1995 zijn uitgegeven. Sorteer op aantal dalend.
-- Jouw antwoord (a):


GO
-- Jouw antwoord (b):


GO

USE GradSchool;
GO

-- Oefening 4.2 - View met WITH CHECK OPTION
-- a) Maak een view vYoungStudents die alle kolommen toont van studenten geboren vanaf 1988
--    (YEAR(dateOfBirth) >= 1988). Zorg dat updates via de view gecontroleerd worden
--    met WITH CHECK OPTION.
-- b) Probeer via de view de geboortedatum van student 4 ('Luc Janssens') te wijzigen naar '1985-12-10'.
--    Verklaar in commentaar wat er gebeurt en waarom.
-- Jouw antwoord (a):


GO
-- Jouw antwoord (b):


GO

-- Oefening 4.3 - Opruimen van views & theoriecheck
-- a) Kan je een DELETE-statement uitvoeren op vBookOverview (uit oefening 4.1)? Leg uit waarom wel/niet.
-- b) Verwijder beide views (vBookOverview in Library en vYoungStudents in GradSchool) met DROP VIEW IF EXISTS.
-- Jouw antwoord:


GO


/* ============================================================================
   DEEL 5 - HET DATAMODEL IMPLEMENTEREN & INDEXEN (H07)
   Voer dit deel uit in een aparte oefendatabank ShopDB zodat Library en
   GradSchool ongewijzigd blijven!
   ============================================================================ */

USE master;
GO

-- Oefening 5.1 - Databank maken en hernoemen
-- Maak de databank OefenDB aan, hernoem ze naar ShopDB en maak ShopDB de actieve databank.
-- Jouw antwoord:


GO

-- Oefening 5.2 - Tabellen maken met alle 6 constraint-types
-- Maak in ShopDB twee tabellen aan:
--   1) Klanten:
--        - klantId: INT, IDENTITY, NOT NULL, Primary Key (transcontinental pk_Klanten)
--        - naam: NVARCHAR(50), NOT NULL
--        - email: NVARCHAR(100), NOT NULL, UNIQUE (constraint uq_Klanten_email)
--        - klantCode: UNIQUEIDENTIFIER, NOT NULL, DEFAULT NEWID()
--        - registratieDatum: DATE, DEFAULT GETDATE()
--        - kredietLimiet: DECIMAL(8, 2), NOT NULL, DEFAULT 500, CHECK >= 0
--   2) Bestellingen:
--        - bestelId: INT, IDENTITY, NOT NULL, Primary Key
--        - klantId: INT, NOT NULL, Foreign Key naar Klanten(klantId) met ON DELETE CASCADE
--        - orderDatum: DATETIME2, NOT NULL, DEFAULT GETDATE()
--        - totaalBedrag: DECIMAL(10, 2), CHECK > 0
-- Jouw antwoord:


GO

-- Oefening 5.3 - Tabellen wijzigen (ALTER TABLE)
-- a) Voeg aan Klanten een kolom kortingsPercentage (TINYINT, NOT NULL, DEFAULT 0) toe.
--    Leg in commentaar uit waarom een DEFAULT hier belangrijk is als er al rijen aanwezig zouden zijn.
-- b) Wijzig het datatype van naam in Klanten naar NVARCHAR(80) NOT NULL.
-- c) Voeg een benoemde CHECK-constraint chk_korting toe op Klanten zodat kortingsPercentage
--    tussen 0 en 50 (grenzen inbegrepen) ligt.
-- d) Verwijder de kolom kortingsPercentage weer volledig (vergeet de gekoppelde constraints niet!).
-- Jouw antwoord:


GO

-- Oefening 5.4 - Indexen maken en verwijderen
-- a) Maak een NONCLUSTERED index ix_Bestellingen_klantId op Bestellingen(klantId).
-- b) Maak een UNIQUE NONCLUSTERED index ix_Klanten_klantCode op Klanten(klantCode).
-- c) Leg in commentaar het verschil uit tussen een CLUSTERED en een NONCLUSTERED index.
-- d) Verwijder index ix_Bestellingen_klantId met DROP INDEX IF EXISTS.
-- Jouw antwoord:


GO

-- Oefening 5.5 - Databank in gebruik veilig verwijderen
-- Schrijf de commando's om de databank ShopDB te verwijderen, ook als er nog een actieve
-- connectie op zit (tip: schakel eerst over naar master en gebruik SINGLE_USER).
-- Jouw antwoord:


GO


/* ============================================================================
   DEEL 6 - PROGRAMMEREN IN TRANSACT-SQL (H08)
   ============================================================================ */

USE GradSchool;
GO

-- Oefening 6.1 - Lokale variabelen (DECLARE, SELECT, SET)
-- Schrijf een batch die via één SELECT-statement het minimum en maximum cursusgeld (fee)
-- opslaat in twee lokale variabelen @minFee en @maxFee.
-- Geef daarna alle cursussen weer waarvan het cursusgeld strikt tussen @minFee en @maxFee ligt.
-- Jouw antwoord:


GO

-- Oefening 6.2 - De CASE-expressie
-- Geef van alle studenten: studentId, firstname, lastname, gender, paid, én twee extra kolommen:
--   - aanspreking: 'Meneer' voor 'M', 'Mevrouw' voor 'V', anders 'Onbekend'
--   - betaalStatus: 'Hoog' bij paid >= 150, 'Gedeeltelijk' bij paid > 0, anders 'Niet betaald'
-- Jouw antwoord:


GO

-- Oefening 6.3 - IF EXISTS, @@identity en @@rowcount
-- Schrijf een batch die controleert of de cursus 'Python' al bestaat in Courses.
--   - Bestaat hij nog niet: voeg 'Python' (fee = 80) toe aan Courses, vang het nieuwe courseId
--     op met @@identity, schrijf student 3 meteen in voor deze nieuwe cursus en print via
--     @@rowcount een bevestigingsbericht.
--   - Bestaat hij wel al: print 'De cursus Python bestaat al.'.
-- (Vergeet nadien niet om de testcursus en schrockingerite eventueel weer te verwijderen.)
-- Jouw antwoord:


GO

-- Oefening 6.4 - WHILE-lus
-- Schrijf een batch met een WHILE-lus die alle courseId's van 1 t.e.m. het hoogste courseId
-- in Courses overloopt. Print per bestaande cursus de cursusnaam en het aantal ingeschreven studenten.
-- Jouw antwoord:


GO

USE Library;
GO

-- Oefening 6.5 - Tijdelijke tabellen (#...)
-- Maak een lokale tijdelijke tabel #TopCustomers aan met kolommen:
--   customerId INT PRIMARY KEY, fullName NVARCHAR(65), lendingCount INT.
-- Vul de tabel met alle klanten die minstens 2 boeken hebben uitgeleend.
-- Toon de inhoud van #TopCustomers gesorteerd op lendingCount dalend.
-- Toon daarna aan dat de tijdelijke tabel bestaat via tempdb.sys.objects.
-- Verwijder de tijdelijke tabel tot slot met DROP TABLE IF EXISTS.
-- Jouw antwoord:


GO

-- Oefening 6.6 - Dynamic SQL en SQL-injectie voorkomen
-- Schrijf een veilige Dynamic SQL-batch die klanten opzoekt op basis van hun woonplaats (@residence).
-- Test met @residence = 'Brugge' (of probeer als extra test 'Brugge'' OR 1=1 --').
-- Gebruik sp_executesql mét parameterdefinitie (@paramdef) zodat SQL-injectie onmogelijk is.
-- Jouw antwoord:


GO


/* ============================================================================
   DEEL 7 - STORED PROCEDURES (H09)
   ============================================================================ */

USE Library;
GO

-- Oefening 7.1 - Inputparameters met defaultwaarden
-- Maak een stored procedure spBooksByFilter met twee optionele inputparameters:
--   @categoryName NVARCHAR(30) = NULL
--   @minYear      SMALLINT     = NULL
-- De procedure toont bookId, title, yearPublication en category voor de boeken die voldoen:
--   - Als @categoryName is ingevuld: enkel boeken uit die categorie.
--   - Als @minYear is ingevuld: enkel boeken met yearPublication >= @minYear.
--   - Als een parameter NULL is, wordt daar niet op gefilterd.
-- Gebruik SET NOCOUNT ON en test de procedure met 3 verschillende EXEC-oproepen.
-- Jouw antwoord:


GO

USE GradSchool;
GO

-- Oefening 7.2 - OUTPUT-parameters
-- Maak een stored procedure spGetStudentSummary met:
--   - inputparameter: @studentId INT
--   - outputparameters: @courseCount INT OUTPUT, @totalFee INT OUTPUT
-- De procedure berekent hoeveel cursussen de student volgt en de totale kostprijs ervan
-- (let op: bij 0 cursussen moet @totalFee 0 zijn en niet NULL!).
-- Test de procedure voor student 1 én student 3 en toon de outputwaarden via SELECT.
-- Jouw antwoord:


GO

-- Oefening 7.3 - RETURN-waarde
-- Maak een stored procedure spCountStudentsBornAfter met inputparameter @year INT
-- die via een RETURN-statement het aantal studenten teruggeeft die geboren zijn ná @year.
-- Roep de procedure correct aan, vang de returnwaarde op in een variabele en toon die met SELECT.
-- Jouw antwoord:


GO

-- Oefening 7.4 - Stored procedure voor validatie + INSERT + opruimen
-- Maak een stored procedure spEnrollStudent (@studentId INT, @courseId INT) die een student
-- inschrijft voor een cursus, maar ENKEL als:
--   1) de student bestaat in Students,
--   2) de cursus bestaat in Courses,
--   3) de student nog niet voor deze cursus is ingeschreven.
-- Zoniet: print een duidelijke foutmelding en voer geen INSERT uit.
-- Test de procedure (en ruim eventuele schrockingerite en de testprocedures nadien op).
-- Jouw antwoord:


GO


/* ============================================================================
   DEEL 8 - USER-DEFINED FUNCTIONS (H10)
   ============================================================================ */

USE GradSchool;
GO

-- Oefening 8.1 - Scalar Function met aggregatie
-- a) Maak een scalaire functie fTotalCourseFee(@studentId INT) die de totale kostprijs
--    van de ingeschreven cursussen van een student berekent (0 indien geen cursussen).
-- b) Gebruik dbo.fTotalCourseFee in een SELECT-query om van elke student te tonen:
--    studentId, firstname, lastname, paid, totalFee en verschil (paid - totalFee).
-- Jouw antwoord (a):


GO
-- Jouw antwoord (b):


GO

USE Library;
GO

-- Oefening 8.2 - Scalar Function met strings
-- a) Maak een scalaire functie fInitials(@firstname NVARCHAR(30), @lastname NVARCHAR(30))
--    die de initialen in hoofdletters teruggeeft als bv. 'W. E.' voor Willem Elsschot.
-- b) Gebruik dbo.fInitials in een SELECT op Authors.
-- Jouw antwoord (a):


GO
-- Jouw antwoord (b):


GO

-- Oefening 8.3 - Inline Table-Valued Function met parameter
-- a) Maak een inline table-valued function fBooksByAuthor(@authorId INT)
--    die bookId, title, yearPublication, category en publisher teruggeeft
--    voor de boeken van de opgegeven auteur.
-- b) Gebruik dbo.fBooksByAuthor(11) in de FROM-clausule en join dit met Lendings
--    (via LEFT JOIN) om te zien wanneer de boeken van auteur 11 werden uitgeleend.
-- Jouw antwoord (a):


GO
-- Jouw antwoord (b):


GO

USE GradSchool;
GO

-- Oefening 8.4 - Inline Table-Valued Function zonder parameter
-- a) Maak een inline table-valued function fUnpaidStudents() die alle studenten (Students.*)
--    teruggeeft die minstens 1 cursus volgen, maar nog 0 euro betaald hebben (paid = 0).
-- b) Bevraag dbo.fUnpaidStudents() en sorteer op lastname, firstname.
-- Jouw antwoord (a):


GO
-- Jouw antwoord (b):


GO


/* ============================================================================
   DEEL 9 - DML-TRIGGERS (H11)
   ============================================================================ */

USE GradSchool;
GO

-- Oefening 9.1 - AFTER INSERT, UPDATE trigger met ROLLBACK
-- Maak een trigger trCheckStudentPaid op Students die voorkomt dat een student een betaald
-- bedrag krijgt dat kleiner is dan 0 of groter dan 2000.
-- Toon in dat geval een melding met PRINT en maak het DML-statement ongedaan.
-- Test de trigger met een ongeldige UPDATE en ruim de trigger daarna op.
-- Jouw antwoord:


GO

-- Oefening 9.2 - AFTER INSERT trigger met aggregatie op meerdere rijen
-- Maak een trigger trMaxFourCourses op StudentsCourses die verhindert dat een student
-- voor meer dan 4 cursussen wordt ingeschreven.
-- Test de trigger door te proberen student 1 (die al 4 cursussen heeft) in te schrijven
-- voor cursus 5. Verwijder daarna de trigger.
-- Jouw antwoord:


GO

-- Oefening 9.3 - AFTER UPDATE trigger met UPDATE(kolom), deleted en inserted
-- Maak een trigger trAuditCourseFee op Courses die telkens wanneer de kolom fee gewijzigd
-- wordt, de oude en nieuwe gegevens toont (courseId, courseName, oldFee, newFee).
-- Als alleen courseName gewijzigd wordt, mag de trigger enkel een PRINT-melding geven.
-- Test beide scenario's (en zet de prijs terug / verwijder de trigger).
-- Jouw antwoord:


GO

USE Library;
GO

-- Oefening 9.4 - INSTEAD OF DELETE trigger
-- Maak een trigger trProtectCategories op Categories die het verwijderen van categorieën
-- volledig tegenhoudt en een melding print: 'Categorieën mogen niet verwijderd worden!'.
-- Test de trigger met DELETE FROM Categories WHERE categoryId = 1 en verwijder nadien de trigger.
-- Jouw antwoord:


GO


/* ============================================================================
   DEEL 10 - NORMALISATIE (H12)
   Werk de onderstaande opgaven stap voor stap uit in commentaar (0NV -> 1NV -> 2NV -> 3NV).
   Duid telkens duidelijk de Primaire Sleutel (PK) en Vreemde Sleutel(s) (FK) aan.
   ============================================================================ */

/*
Oefening 10.1 - Fitnessclub / Groepslessen
Gegeven de genormaliseerde inventarisatie:
  0NFInschrijvingen(lidId, naam, voornaam, email,
      RG(lesCode, lesNaam, lokaal, docentId, docentNaam, docentMail, inschrijvingsDatum, betaald))

Functionele afhankelijkheden:
  - lidId -> naam, voornaam, email
  - (lidId, lesCode) -> inschrijvingsDatum, betaald
  - lesCode -> lesNaam, lokaal, docentId, docentNaam, docentMail
  - docentId -> docentNaam, docentMail

Opdracht:
  Breng dit datamodel stap voor stap naar 1NV, 2NV en 3NV.
  Noteer per normaalvorm de tabellen, kolommen, PK en FK('s).

Jouw uitwerking:
  1NV:
    ...
  2NV:
    ...
  3NV:
    ...
*/


/*
Oefening 10.2 - Garage / Onderhoudsfiche (dubbele repeating group!)
Gegeven de genormaliseerde inventarisatie:
  0NFGarage(voertuigId, nummerplaat, merk, model, eigenaarId, eigenaarNaam, eigenaarTel,
      RG(schadeType),
      RG(onderhoudCode, omschrijving, standaardPrijs, techniekerId, techniekerNaam, aantalUren, opmerking))

Functionele afhankelijkheden:
  - voertuigId -> nummerplaat, merk, model, eigenaarId, eigenaarNaam, eigenaarTel
  - eigenaarId -> eigenaarNaam, eigenaarTel
  - (voertuigId, onderhoudCode) -> aantalUren, opmerking
  - onderhoudCode -> omschrijving, standaardPrijs, techniekerId, techniekerNaam
  - techniekerId -> techniekerNaam

Opdracht:
  Breng dit datamodel stap voor stap naar 1NV, 2NV en 3NV.
  Noteer per normaalvorm alle tabellen, kolommen, PK en FK('s).

Jouw uitwerking:
  1NV:
    ...
  2NV:
    ...
  3NV:
    ...
*/


/*
Oefening 10.3 - Anomalieën herkennen (theorievraag bij H12)
Bekijk de onderstaande 1NV-tabel:
  1NFOrderDetails(orderId, productId, productName, price, amount) - PK: (orderId, productId)
Deze tabel staat nog NIET in 2NV.
Leg met een concreet voorbeeld uit welk probleem optreedt bij:
  a) Het toevoegen van een nieuw product (insert-anomalie)
  b) Het wijzigen van de prijs van een product (update-anomalie)
  c) Het verwijderen van een orderlijn (delete-anomalie)

Jouw uitwerking:
  a) ...
  b) ...
  c) ...
*/


/* ============================================================================
   DEEL 11 - PROEFEXAMEN (11 VRAGEN IN EXACTE STIJL VAN Voorbeeldexamen-Opgave.pdf)
   ============================================================================
   Opmerking:
   Op het echte examen gebruikt de databank GradSchool soms extra kolommen zoals
   email en penalty (zie het schema op pagina 1 van Voorbeeldexamen-Opgave.pdf).
   Dit proefexamen gebruikt enkel de tabellen en kolommen uit jouw lokale
   GradSchool.sql (Students, Courses, StudentsCourses), zodat je elke vraag
   meteen in DataGrip kunt uitvoeren en testen!
   ============================================================================ */

USE GradSchool;
GO

-- Vraag 1: Schrijf een SELECT-statement.
-- Geef een lijst van alle studenten (Students.*) die geboren zijn in de tweede jaarhelft
-- (maand juli t.e.m. december) én al een bedrag betaald hebben (paid > 0).
-- Sorteer oplopend op geboortedag (dag van de maand).
-- Indien de geboortedag hetzelfde is, sorteer dan aflopend op geboortejaar.
-- Antwoord Vraag 1:


GO

-- Vraag 2: Schrijf een SELECT-statement.
-- Geef een overzicht van de studentess (Students.*) met de cursussen (Courses.*)
-- die ze volgen.
-- Let op: ook vrouwen die geen enkele cursus volgen, moeten in de lijst voorkomen.
-- Sorteer stijgend op familienaam (lastname), voornaam (firstname) en dalend op fee.
-- Antwoord Vraag 2:


GO

-- Vraag 3: Schrijf een SELECT-statement.
-- Geef het cursusnummer (courseId) en de cursusnaam (courseName) van de cursus(sen)
-- met het laagste aantal inschrijvingen (let op: ook een cursus zonder inschrijvingen telt mee!).
-- Antwoord Vraag 3:


GO

-- Vraag 4: Schrijf een SELECT-statement.
-- Geef alle gegevens van de studenten (Students.*) die voor geen enkele cursus van
-- 100 euro (fee = 100) zijn ingeschreven.
-- Sorteer op studentId.
-- Antwoord Vraag 4:


GO

-- Vraag 5: Schrijf een SELECT-statement.
-- Geef alle gegevens van de studenten (Students.*) die meer betaald hebben (paid)
-- dan het gemiddelde betaalde bedrag van alle studenten.
-- Sorteer zodat de studenten die het meest betaald hebben bovenaan staan;
-- bij een gelijk bedrag sorteer je alfabetisch op lastname en firstname.
-- Antwoord Vraag 5:


GO

-- Vraag 6: Schrijf een SELECT-statement.
-- Geef de gegevens van alle cursussen (Courses.*) samen met het aantal ingeschreven
-- studenten (numberOfStudents) en de totale verwachte opbrengst van die cursus (totalRevenue).
-- Sorteer dalend op numberOfStudents en bij gelijk aantal stijgend op courseId.
-- Antwoord Vraag 6:


GO

-- Vraag 7: Schrijf een SELECT-statement.
-- Geef de gegevens van de studenten (Students.*) die de cursus 'SQL' volgen,
-- maar NIET de cursus 'Excel' volgen.
-- Sorteer alfabetisch op familienaam (lastname) en voornaam (firstname).
-- Antwoord Vraag 7:


GO

-- Vraag 8:
-- A. Maak een view vStudentCourseBalances die van alle studenten de kolommen
--    studentId, firstname, lastname, gender, paid en het totaal verschuldigde cursusgeld
--    (totalFee, waarde 0 als de student geen cursussen volgt) aflevert.
-- B. Geef een lijst van de studentess die minder betaald hebben dan hun totale
--    cursusgeld (paid < totalFee). Sorteer op studentId. Gebruik de eerder gemaakte view.
-- Antwoord Vraag 8A:


GO
-- Antwoord Vraag 8B:


GO

-- Vraag 9:
-- A. Maak een stored procedure spRegisterPayment die voor een opgegeven student
--    (@studentId) het betaalde bedrag (paid) verhoogt met een opgegeven bedrag (@amount).
--    Als @amount <= 0 is, mag er geen aanpassing gebeuren en wordt een foutmelding geprint.
-- B. Voer de stored procedure spRegisterPayment uit om het betaalde bedrag van
--    studentnummer 3 op te hogen met 50 euro.
-- Antwoord Vraag 9A:


GO
-- Antwoord Vraag 9B:


GO

-- Vraag 10:
-- A. Schrijf een scalaire functie fCountStudentsInCourse die het aantal ingeschreven
--    studenten aflevert voor een opgegeven cursus. De functie heeft dus 1 parameter: @courseId.
-- B. Gebruik de geschreven functie fCountStudentsInCourse om van elke cursus het courseId,
--    de courseName en het aantal ingeschreven studenten weer te geven, gesorteerd op het
--    aantal studenten dalend (en bij gelijk aantal op courseId stijgend).
-- Antwoord Vraag 10A:


GO
-- Antwoord Vraag 10B:


GO

-- Vraag 11:
-- Schrijf een trigger trMinPaidForEnrollment op StudentsCourses die belet dat studenten
-- worden ingeschreven die minder dan 50 euro betaald hebben (paid < 50 of paid IS NULL).
-- Geef in dat geval een duidelijke melding met PRINT en maak de transactie ongedaan.
-- Antwoord Vraag 11:


GO
