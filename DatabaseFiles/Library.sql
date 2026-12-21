/* *****************************************************************************
 * Aanmaken van de databank Library
 * Opvullen van de tabellen met testdata
 * *****************************************************************************/
 
USE master
GO

--Opgepast, een bestaande databank Library wordt eerst verwijderd!
IF exists (SELECT * FROM sysdatabases WHERE NAME='Library')
BEGIN
	-- db single-user maken om niet in gebruik te zijn bij verwijderen
	ALTER DATABASE Library SET SINGLE_USER WITH ROLLBACK IMMEDIATE
	DROP DATABASE Library
END
GO

--Creatie databank Library
CREATE DATABASE Library
GO

USE Library
GO

--Creatie tabel Authors   
CREATE TABLE Authors(
	authorId int NOT NULL,
	lastname nvarchar(30),
	firstname nvarchar(30),
	CONSTRAINT pk_Authors PRIMARY KEY(authorId)
) 
GO

--Creatie tabel Categories  
CREATE TABLE Categories(
	categoryId int NOT NULL,
	category nvarchar(30),
	CONSTRAINT pk_Categories PRIMARY KEY(categoryId)
) 
GO

--Creatie tabel Publishers  
CREATE TABLE Publishers(
	publisherId int NOT NULL,
	publisher nvarchar(30),
	CONSTRAINT pk_Publishers PRIMARY KEY(publisherId)
) 
GO

--Creatie tabel Books   
CREATE TABLE Books(
	bookId int NOT NULL,
	title nvarchar(100),
	yearPublication smallint,
	authorId int,
	categoryId int,
	publisherId int,
	CONSTRAINT pk_Books PRIMARY KEY(bookId),
	CONSTRAINT fk_Books_authorId FOREIGN KEY(authorId) REFERENCES Authors(authorId),
	CONSTRAINT fk_Books_categoryId FOREIGN KEY(categoryId) REFERENCES Categories(categoryId),
	CONSTRAINT fk_Books_publisherId FOREIGN KEY(publisherId) REFERENCES Publishers(publisherId)
) 
GO

--Creatie tabel Customers    
CREATE TABLE Customers(
	customerId int NOT NULL,
	lastname nvarchar(30),
	firstname nvarchar(30),
	residence nvarchar(50),
	CONSTRAINT pk_Customers PRIMARY KEY(customerId)
) 
GO

--Creatie tabel Lendings   
CREATE TABLE Lendings(
	lendingId int NOT NULL,
	bookId int,
	customerId int,
	lendingDate date,
	CONSTRAINT pk_Lendings PRIMARY KEY(lendingId),
	CONSTRAINT fk_Lendings_bookId FOREIGN KEY(bookId) REFERENCES Books(bookId),
	CONSTRAINT fk_Lendings_customerId FOREIGN KEY(customerId) REFERENCES Customers(customerId)
) 
GO

--Opvullen van de tabellen met testdata 
INSERT INTO Authors (authorId, lastname, firstname) VALUES (1, 'Elsschot', 'Willem')
INSERT INTO Authors (authorId, lastname, firstname) VALUES (2, 'Boon', 'Louis-Paul')
INSERT INTO Authors (authorId, lastname, firstname) VALUES (3, 'Claus', 'Hugo')
INSERT INTO Authors (authorId, lastname, firstname) VALUES (4, 'Lanoye', 'Tom')
INSERT INTO Authors (authorId, lastname, firstname) VALUES (5, 'Zinzen', 'Walter')
INSERT INTO Authors (authorId, lastname, firstname) VALUES (6, 'Tuchman', 'Barbara')
INSERT INTO Authors (authorId, lastname, firstname) VALUES (7, 'Christie', 'Agatha')
INSERT INTO Authors (authorId, lastname, firstname) VALUES (8, 'Van Reybrouck', 'David')
INSERT INTO Authors (authorId, lastname, firstname) VALUES (9, 'Pauwels', 'Jan')
INSERT INTO Authors (authorId, lastname, firstname) VALUES (10, 'Konrad', 'György')
INSERT INTO Authors (authorId, lastname, firstname) VALUES (11, 'Breemeersch', 'Koen')
INSERT INTO Authors (authorId, lastname, firstname) VALUES (12, 'Jennings', 'Roger')
INSERT INTO Authors (authorId, lastname, firstname) VALUES (13, 'Meyer', 'Deon')
INSERT INTO Authors (authorId, lastname, firstname) VALUES (14, 'Jordan', 'Camille')
INSERT INTO Authors (authorId, lastname, firstname) VALUES (15, 'Swan', 'Tom')
INSERT INTO Authors (authorId, lastname, firstname) VALUES (16, 'Cook', 'Robin')
INSERT INTO Authors (authorId, lastname, firstname) VALUES (17, 'Brown', 'Dan')
INSERT INTO Authors (authorId, lastname, firstname) VALUES (18, 'Van Wittenberghe', 'Annelies')
INSERT INTO Authors (authorId, lastname, firstname) VALUES (19, 'De Vos', 'Danny')
INSERT INTO Authors (authorId, lastname, firstname) VALUES (20, 'Brusselmans', 'Herman')
INSERT INTO Authors (authorId, lastname, firstname) VALUES (21, 'Van Aar', 'Hetty')
GO
INSERT INTO Categories (categoryId, category) VALUES (1, 'non-fictie')
INSERT INTO Categories (categoryId, category) VALUES (2, 'fictie')
INSERT INTO Categories (categoryId, category) VALUES (3, 'wetenschappelijk')
GO
INSERT INTO Publishers (publisherId, publisher) VALUES (1, 'Hadewijch')
INSERT INTO Publishers (publisherId, publisher) VALUES (4, 'Querido')
INSERT INTO Publishers (publisherId, publisher) VALUES (5, 'Arbeiderspers')
INSERT INTO Publishers (publisherId, publisher) VALUES (6, 'De Bezige Bij')
INSERT INTO Publishers (publisherId, publisher) VALUES (7, 'Prometheus')
INSERT INTO Publishers (publisherId, publisher) VALUES (8, 'QUE')
INSERT INTO Publishers (publisherId, publisher) VALUES (9, 'Academic Service')
INSERT INTO Publishers (publisherId, publisher) VALUES (10, 'Casterman')
INSERT INTO Publishers (publisherId, publisher) VALUES (11, 'AW Bruna')
INSERT INTO Publishers (publisherId, publisher) VALUES (12, 'Plantyn')
INSERT INTO Publishers (publisherId, publisher) VALUES (13, 'Luttingh')
GO
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (1, 1, 1953, 'Kaas', 2, 4)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (2, 2, 1962, 'Jan De Lichte', 2, 5)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (3, 2, 1964, 'Geuzenboek', 2, 5)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (4, 3, 1983, 'Het verdriet van België', 2, 6)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (5, 3, 1996, 'De geruchten', 1, 6)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (6, 3, 1970, 'De koele minnaar', 2, 6)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (7, 4, 1993, 'Kartonnen dozen', 2, 7)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (8, 5, 1995, 'Mobotu', 1, 1)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (9, 15, 1995, 'Programmeren met Turbo Pascal', 3, 9)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (10, 15, 1996, 'Programmeren met C++', 3, 9)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (11, 15, 1995, 'Programmeren met LISP', 3, 9)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (12, 14, 1989, 'Gestructureerde Analyse', 3, 9)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (13, 14, 1992, 'OO software ontwerp', 3, 9)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (14, 12, 1997, 'Compleet handboek Access 97', 3, 8)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (15, 12, 1999, 'Compleet handboek Access 2000', 3, 8)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (16, 12, 1995, 'Compleet handboek Access 95', 3, 8)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (17, 11, 1999, 'Tuinieren voor beginners', 1, 7)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (18, 11, 1999, 'Tuinieren voor gevorderden', 1, 6)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (19, 11, 1998, 'Japanse tuinen', 1, 6)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (20, 11, 2000, 'Afrikaanse tuinen', 1, 6)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (21, 16, 2008, 'Vreemd Lichaam', 2, 11)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (22, 17, 1998, 'Het Juvenalis Dilemma', 2, 13)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (23, 17, 2009, 'Het verloren symbool', 2, 13)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (24, 8, 2020, 'Revolusi', 1, 6)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (25, 8, 2010, 'Congo', 1, 6)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (26, 20, 2010, 'Maanlicht van een andere planeet', 2, 7)
INSERT INTO Books (bookId, authorId, yearPublication, title, categoryId, publisherId) VALUES (27, 20, 1999, 'Uitgeverij Guggenheim', 2, 7)
GO
INSERT INTO Customers (customerId, lastname, firstname, residence) VALUES (1, 'Maertens', 'Thomas', 'Brugge')
INSERT INTO Customers (customerId, lastname, firstname, residence) VALUES (2, 'Deblaere', 'Liesbeth', 'Gent')
INSERT INTO Customers (customerId, lastname, firstname, residence) VALUES (3, 'Vanzever', 'Koen', 'Brugge')
INSERT INTO Customers (customerId, lastname, firstname, residence) VALUES (4, 'Vermander', 'Willem', 'Brugge')
INSERT INTO Customers (customerId, lastname, firstname, residence) VALUES (5, 'Willems', 'Bo', 'Gent')
INSERT INTO Customers (customerId, lastname, firstname, residence) VALUES (6, 'Peeters', 'Annabel', 'Brugge')
INSERT INTO Customers (customerId, lastname, firstname, residence) VALUES (7, 'Peeters', 'Jean-Claude', 'Oostende')
INSERT INTO Customers (customerId, lastname, firstname, residence) VALUES (8, 'Holvoet', 'Sam', 'Oostende')
INSERT INTO Customers (customerId, lastname, firstname, residence) VALUES (9, 'Braet', 'Victor', 'Brugge')
INSERT INTO Customers (customerId, lastname, firstname, residence) VALUES (10, 'Arnolds', 'Marie', 'Blankenberge')
INSERT INTO Customers (customerId, lastname, firstname, residence) VALUES (11, 'De Windt', 'Helene', 'Staden')
INSERT INTO Customers (customerId, lastname, firstname, residence) VALUES (12, 'De Clercq', 'Pierre', 'Wingene')
INSERT INTO Customers (customerId, lastname, firstname, residence) VALUES (13, 'Vande Kerckhove', 'Eric', 'Gent')
INSERT INTO Customers (customerId, lastname, firstname, residence) VALUES (14, 'Van de Moere', 'Kelly', 'Gent')
INSERT INTO Customers (customerId, lastname, firstname, residence) VALUES (15, 'Van Zevencoten', 'Kenny', 'Gent')
GO
INSERT INTO Lendings (lendingId, bookId, lendingDate, customerId) VALUES (1, 3, '2013-05-01', 3)
INSERT INTO Lendings (lendingId, bookId, lendingDate, customerId) VALUES (2, 2, '2013-05-01', 3)
INSERT INTO Lendings (lendingId, bookId, lendingDate, customerId) VALUES (3, 8, '2013-05-03', 1)
INSERT INTO Lendings (lendingId, bookId, lendingDate, customerId) VALUES (4, 4, '2013-05-03', 1)
INSERT INTO Lendings (lendingId, bookId, lendingDate, customerId) VALUES (5, 7, '2013-05-06', 2)
INSERT INTO Lendings (lendingId, bookId, lendingDate, customerId) VALUES (6, 14, '2013-09-01', 9)
INSERT INTO Lendings (lendingId, bookId, lendingDate, customerId) VALUES (7, 15, '2013-09-01', 9)
INSERT INTO Lendings (lendingId, bookId, lendingDate, customerId) VALUES (8, 18, '2013-09-05', 10)
INSERT INTO Lendings (lendingId, bookId, lendingDate, customerId) VALUES (9, 12, '2013-09-12', 7)
INSERT INTO Lendings (lendingId, bookId, lendingDate, customerId) VALUES (10, 20, '2013-09-09', 8)
INSERT INTO Lendings (lendingId, bookId, lendingDate, customerId) VALUES (11, 2, '2017-06-05', 11)
INSERT INTO Lendings (lendingId, bookId, lendingDate, customerId) VALUES (12, 6, '2017-06-09', 3)
INSERT INTO Lendings (lendingId, bookId, lendingDate, customerId) VALUES (13, 8, '2017-06-09', 5)
INSERT INTO Lendings (lendingId, bookId, lendingDate, customerId) VALUES (14, 10, '2017-06-10', 7)
INSERT INTO Lendings (lendingId, bookId, lendingDate, customerId) VALUES (15, 23, '2017-06-10', 7)
INSERT INTO Lendings (lendingId, bookId, lendingDate, customerId) VALUES (16, 26, '2020-03-21', 8)
INSERT INTO Lendings (lendingId, bookId, lendingDate, customerId) VALUES (17, 26, '2020-06-05', 11)
INSERT INTO Lendings (lendingId, bookId, lendingDate, customerId) VALUES (18, 27, '2020-07-15', 3)
INSERT INTO Lendings (lendingId, bookId, lendingDate, customerId) VALUES (19, 23, '2020-03-18', 5)
INSERT INTO Lendings (lendingId, bookId, lendingDate, customerId) VALUES (20, 24, '2021-04-30', 7)
INSERT INTO Lendings (lendingId, bookId, lendingDate, customerId) VALUES (21, 25, '2021-06-14', 7)
GO

