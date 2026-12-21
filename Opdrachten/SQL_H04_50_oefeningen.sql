/*
    DATABASES - H04: RAADPLEGEN VAN DATA M.B.V. SQL
    50 oefenopdrachten voor de Library-databank
    Dialect: Microsoft SQL Server (T-SQL)

    Werkwijze:
    - Activeer eerst de Library-databank.
    - Lees de commentaartekst boven elke opdracht.
    - Schrijf je query op de aangeduide plaats.
    - De oplossingen zijn bewust niet ingevuld.
*/

USE Library;
GO

/* ============================================================
   DEEL 1 - SELECT, FROM EN ORDER BY
   ============================================================ */

-- OPDRACHT 01 - Alle boeken
-- Toon alle kolommen van alle boeken.
-- Schrijf je query hieronder:
select *
from Books;


GO

-- OPDRACHT 02 - Boekgegevens
-- Toon alleen de titel (title) en het uitgiftejaar (yearPublication)
-- van alle boeken.
select title,yearPublication
from Books;


GO

-- OPDRACHT 03 - Unieke woonplaatsen
-- Toon alle verschillende woonplaatsen (residence) van klanten,
-- zonder duplicaten.
select DISTINCT residence
from Customers;

select *
from Books


GO

-- OPDRACHT 04 - Auteurs alfabetisch
-- Toon alle auteurs, alfabetisch gesorteerd op familienaam (lastname)
-- en vervolgens op voornaam (firstname).
select *
from Authors
order by lastname,firstname

GO

-- OPDRACHT 05 - Nieuwste boeken
-- Toon de vijf meest recent uitgegeven boeken.
-- Bij gelijke uitgiftejaren mag je alle boeken met hetzelfde jaar
-- als het vijfde boek opnemen.
select top 5 WITH TIES *
from Books
order by yearPublication desc 


GO


/* ============================================================
   DEEL 2 - WHERE EN FILTERS
   ============================================================ */

-- OPDRACHT 06 - Boeken na 2000
-- Toon alle boeken die uitgegeven zijn na het jaar 2000.
select *
from Books
where yearPublication > 2000

GO

-- OPDRACHT 07 - Klanten uit Brugge
-- Toon alle klanten die in Brugge wonen.
select *
from Customers
where residence = 'Brugge'


GO

-- OPDRACHT 08 - Categorie 2, behalve 1993
-- Toon alle boeken uit categorie 2 die niet uitgegeven zijn in 1993.
select *
from Books
where categoryId = 2 and yearPublication <> 1993

GO

-- OPDRACHT 09 - Boeken uit een periode
-- Toon alle boeken die uitgegeven zijn tussen 1980 en 2000.
-- Beide jaartallen zijn inbegrepen.
select *
from Books
where yearPublication between 1980 and 2000


GO

-- OPDRACHT 10 - Specifieke uitgiftejaren
-- Toon alle boeken die uitgegeven zijn in 1985, 1990, 1995 of 2000.
-- Gebruik IN.
select *
from Books
where yearPublication in(1985,1990,1995,2000)


GO
use Library
-- OPDRACHT 11 - Familienaam begint met M
-- Toon alle klanten waarvan de familienaam begint met de letter M.
select *
from Customers C
where C.lastname like 'M%'

GO

-- OPDRACHT 12 - Onbekend uitgiftejaar
-- Toon alle boeken waarvan het uitgiftejaar niet ingevuld is.
-- Sorteer de resultaten alfabetisch op titel.


GO


/* ============================================================
   DEEL 3 - SCALAIRE FUNCTIES
   ============================================================ */

-- OPDRACHT 13 - Titels in hoofdletters
-- Toon de titel van elk boek in hoofdletters.
-- Geef de berekende kolom de alias titleUppercase.


GO

-- OPDRACHT 14 - Volledige auteursnaam
-- Toon de familienaam en voornaam van alle auteurs,
-- samengevoegd tot één kolom met de naam fullName.


GO

-- OPDRACHT 15 - Titels met meerdere woorden
-- Toon alle boeken waarvan de titel uit meerdere woorden bestaat.


GO

-- OPDRACHT 16 - Jaar van uitlening
-- Toon alle uitleningen (Lendings) met hun uitleendatum
-- en het jaar waarin ze uitgeleend werden.
-- Gebruik YEAR().


GO

-- OPDRACHT 17 - Aantal verstreken jaren
-- Toon alle uitleningen met een extra kolom numberOfYears.
-- Die kolom geeft aan hoeveel jaar er verstreken zijn tussen
-- de uitleendatum en de huidige datum.
-- Gebruik DATEDIFF() en GETDATE().


GO

-- OPDRACHT 18 - Huidige datum formatteren
-- Toon de huidige datum in het formaat dd-mm-yyyy.
-- Gebruik CONVERT().


GO


/* ============================================================
   DEEL 4 - AGGREGAATFUNCTIES
   ============================================================ */

-- OPDRACHT 19 - Totaal aantal boeken
-- Tel hoeveel boeken er in de databank staan.
-- Noem de resultaatkolom numberOfBooks.


GO

-- OPDRACHT 20 - Oudste en nieuwste uitgiftejaar
-- Bepaal het oudste en nieuwste uitgiftejaar van de boeken.
-- Toon ook het verschil tussen die twee jaren.


GO

-- OPDRACHT 21 - Verschillende uitgiftejaren
-- Bereken hoeveel verschillende uitgiftejaren er in Books voorkomen.
-- Negeer eventuele NULL-waarden.


GO

-- OPDRACHT 22 - Gemiddeld uitgiftejaar
-- Bereken het gemiddelde uitgiftejaar van de boeken uit categorie 3.


GO

-- OPDRACHT 23 - Klanten per woonplaats (voorbereiding)
-- Tel hoeveel klanten er in elke woonplaats wonen.
-- Gebruik GROUP BY om één resultaatrij per woonplaats te krijgen.


GO

-- OPDRACHT 24 - Uitleningen en unieke leners
-- Toon in één resultaat hoeveel uitleningen er in totaal zijn
-- en hoeveel verschillende klanten minstens één uitlening hebben
-- geregistreerd.


GO


/* ============================================================
   DEEL 5 - GROUP BY EN HAVING
   ============================================================ */

-- OPDRACHT 25 - Boeken per uitgiftejaar
-- Toon per uitgiftejaar hoeveel boeken er uitgegeven zijn.


GO

-- OPDRACHT 26 - Klanten per woonplaats
-- Toon per woonplaats het aantal klanten.
-- Sorteer op het aantal klanten, van hoog naar laag.


GO

-- OPDRACHT 27 - Boeken per auteur
-- Toon per auteur het aantal boeken dat deze auteur geschreven heeft.
-- Gebruik authorId als groepering.


GO

-- OPDRACHT 28 - Drukke uitgiftejaren
-- Toon alleen de uitgiftejaren waarin meer dan drie boeken verschenen zijn.
-- Toon ook het aantal boeken per jaar.


GO

-- OPDRACHT 29 - Categorieën met veel boeken
-- Toon de categorieën waarvoor meer dan tien boeken bestaan.
-- Geef per categorie het aantal boeken weer.


GO

-- OPDRACHT 30 - Klanten met veel uitleningen
-- Toon de klant-ID's van klanten die meer dan vijf uitleningen hebben
-- geregistreerd.
-- Sorteer op het aantal uitleningen, aflopend.


GO


/* ============================================================
   DEEL 6 - INNER JOIN
   ============================================================ */

-- OPDRACHT 31 - Boeken met uitgever
-- Toon van elk boek de titel en de naam van de uitgever.
-- Sorteer alfabetisch op uitgever.


GO

-- OPDRACHT 32 - Boeken met auteur
-- Toon van elk boek de titel, het uitgiftejaar en de voor- en
-- familienaam van de auteur.


GO

-- OPDRACHT 33 - Wetenschappelijke boeken
-- Toon de titels van alle boeken uit de categorie 'wetenschappelijk',
-- samen met de familienaam van de auteur.


GO

-- OPDRACHT 34 - Boeken uitgeleend in 2013
-- Toon de titel en uitleendatum van alle boeken die in 2013
-- uitgeleend werden.
-- Sorteer alfabetisch op titel.


GO

-- OPDRACHT 35 - Klanten, boeken en uitleendata
-- Toon de gegevens van klanten die minstens één boek uitgeleend hebben,
-- samen met de titel van het boek en de uitleendatum.


GO

-- OPDRACHT 36 - Aantal boeken per uitgever
-- Toon de uitgeversnaam en het aantal boeken dat elke uitgever
-- heeft uitgegeven.
-- Gebruik JOIN en GROUP BY.


GO

-- OPDRACHT 37 - Klanten die boeken van Breemeersch uitleenden
-- Toon de gegevens van klanten die een boek van een auteur met
-- de familienaam 'Breemeersch' hebben uitgeleend.


GO


/* ============================================================
   DEEL 7 - OUTER JOIN
   ============================================================ */

-- OPDRACHT 38 - Alle klanten en hun uitleningen
-- Toon alle klanten met hun uitleengegevens.
-- Klanten die nog nooit iets uitgeleend hebben, moeten ook in
-- het resultaat staan.


GO

-- OPDRACHT 39 - Alle boeken en hun uitleendata
-- Toon alle boeken met hun uitleendata.
-- Boeken die nog nooit uitgeleend werden, moeten eveneens verschijnen.


GO

-- OPDRACHT 40 - Alle auteurs en hun aantal boeken
-- Toon alle auteurs met het aantal boeken dat ze geschreven hebben.
-- Ook auteurs zonder boeken moeten opgenomen worden, met het aantal 0.


GO

-- OPDRACHT 41 - Alle uitgevers en hun boeken
-- Toon alle uitgevers met hun boeken.
-- Ook uitgevers die nog geen boeken hebben uitgegeven,
-- moeten in het resultaat voorkomen.


GO


/* ============================================================
   DEEL 8 - SUBQUERY'S
   ============================================================ */

-- OPDRACHT 42 - Boeken uit hetzelfde jaar
-- Toon alle boeken die in hetzelfde jaar uitgegeven zijn als
-- het boek 'Programmeren met LISP'.
-- Gebruik een niet-gecorreleerde subquery.


GO

-- OPDRACHT 43 - Boeken uit het oudste jaar
-- Toon alle boeken die uitgegeven zijn in het oudste jaar
-- dat in de databank voorkomt.
-- Gebruik MIN() in een subquery.


GO

-- OPDRACHT 44 - Boeken die ooit uitgeleend zijn
-- Toon alle boeken die minstens één keer uitgeleend zijn.
-- Gebruik IN met een subquery.


GO

-- OPDRACHT 45 - Klanten zonder uitleningen
-- Toon alle klanten die nog nooit een boek uitgeleend hebben.
-- Gebruik NOT EXISTS met een gecorreleerde subquery.


GO

-- OPDRACHT 46 - Nieuwste boeken per categorie
-- Toon de meest recent uitgegeven boeken van elke categorie.
-- Als meerdere boeken binnen een categorie hetzelfde nieuwste jaar
-- hebben, moeten ze allemaal verschijnen.


GO

-- OPDRACHT 47 - Aantal uitleningen per boek
-- Toon alle boeken met een extra kolom die aangeeft hoe vaak elk boek
-- uitgeleend werd.
-- Sorteer op dat aantal, van hoog naar laag.
-- Gebruik een gecorreleerde subquery.


GO


/* ============================================================
   DEEL 9 - COMBINATIE- EN EINDOPDRACHTEN
   ============================================================ */

-- OPDRACHT 48 - Boekenrapport per categorie
-- Toon per categorie de categorienaam, het aantal boeken en het
-- oudste en nieuwste uitgiftejaar.
-- Sorteer op het aantal boeken, aflopend.


GO

-- OPDRACHT 49 - Populaire auteurs
-- Toon de auteurs die minstens drie boeken geschreven hebben.
-- Geef hun voornaam, familienaam en het aantal boeken.
-- Sorteer op het aantal boeken, aflopend.


GO

-- OPDRACHT 50 - Nieuwe tabel BooksReport
-- Maak met SELECT INTO een nieuwe tabel BooksReport met de volgende
-- gegevens van elk boek:
--   - bookId
--   - title
--   - yearPublication
--   - de naam van de auteur
--   - de naam van de uitgever
--   - de categorie
-- Gebruik de nodige joins om alle gegevens te combineren.
-- Controleer daarna met een tweede query of de tabel correct is
-- aangemaakt.
--
-- LET OP: voer deze opdracht slechts één keer uit, tenzij je de
-- aangemaakte tabel eerst verwijdert of een andere tabelnaam kiest.


GO

-- EINDE VAN DE 50 OEFENOPDRACHTEN
