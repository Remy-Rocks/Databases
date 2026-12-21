/* *****************************************************************************
 * Aanmaken van de databank Festival  (muziekfestival "Zomerklank")
 * Opvullen van de tabellen met testdata (edities 2023, 2024 en 2025)
 * *****************************************************************************/

USE master
GO

--Opgepast, een bestaande databank Festival wordt eerst verwijderd!
IF exists (SELECT * FROM sysdatabases WHERE NAME='Festival')
BEGIN
	-- db single-user maken om niet in gebruik te zijn bij verwijderen
	ALTER DATABASE Festival SET SINGLE_USER WITH ROLLBACK IMMEDIATE
	DROP DATABASE Festival
END
GO

--Creatie databank Festival
CREATE DATABASE Festival
GO

USE Festival
GO

--Creatie tabel Editions (festivaledities)
CREATE TABLE Editions(
	festivalYear smallint NOT NULL,
	theme nvarchar(50),
	startDate date,
	endDate date,
	CONSTRAINT pk_Editions PRIMARY KEY(festivalYear)
) 
GO

--Creatie tabel Genres
CREATE TABLE Genres(
	genreId int NOT NULL,
	genre nvarchar(30),
	CONSTRAINT pk_Genres PRIMARY KEY(genreId)
)
GO

--Creatie tabel Stages (podia)
CREATE TABLE Stages(
	stageId int NOT NULL,
	stageName nvarchar(30),
	capacity int,
	CONSTRAINT pk_Stages PRIMARY KEY(stageId)
)
GO

--Creatie tabel Artists
CREATE TABLE Artists(
	artistId int NOT NULL,
	artistName nvarchar(50),
	country nvarchar(30),
	formedYear smallint,
	genreId int,
	CONSTRAINT pk_Artists PRIMARY KEY(artistId),
	CONSTRAINT fk_Artists_genreId FOREIGN KEY(genreId) REFERENCES Genres(genreId)
)
GO

--Creatie tabel Performances (optredens)
CREATE TABLE Performances(
	performanceId int NOT NULL,
	festivalYear smallint,
	artistId int,
	stageId int,
	startTime datetime2(0),
	durationMinutes smallint,
	fee decimal(10,2),
	CONSTRAINT pk_Performances PRIMARY KEY(performanceId),
	CONSTRAINT fk_Performances_festivalYear FOREIGN KEY(festivalYear) REFERENCES Editions(festivalYear),
	CONSTRAINT fk_Performances_artistId FOREIGN KEY(artistId) REFERENCES Artists(artistId),
	CONSTRAINT fk_Performances_stageId FOREIGN KEY(stageId) REFERENCES Stages(stageId)
)
GO

--Creatie tabel Visitors (bezoekers)
CREATE TABLE Visitors(
	visitorId int NOT NULL,
	lastname nvarchar(30),
	firstname nvarchar(30),
	residence nvarchar(50),
	birthDate date,
	email nvarchar(60),
	CONSTRAINT pk_Visitors PRIMARY KEY(visitorId)
)
GO

--Creatie tabel Tickets
CREATE TABLE Tickets(
	ticketId int NOT NULL,
	visitorId int,
	festivalYear smallint,
	ticketType nvarchar(20),
	purchaseDate date,
	price decimal(6,2),
	CONSTRAINT pk_Tickets PRIMARY KEY(ticketId),
	CONSTRAINT fk_Tickets_festivalYear FOREIGN KEY(festivalYear) REFERENCES Editions(festivalYear),
	CONSTRAINT fk_Tickets_visitorId FOREIGN KEY(visitorId) REFERENCES Visitors(visitorId)
)
GO

--Opvullen van de tabellen met testdata
INSERT INTO Editions (festivalYear, theme, startDate, endDate) VALUES (2023, N'Retro Rave', '2023-07-14', '2023-07-16')
INSERT INTO Editions (festivalYear, theme, startDate, endDate) VALUES (2024, N'Ruimtereis', '2024-07-12', '2024-07-14')
INSERT INTO Editions (festivalYear, theme, startDate, endDate) VALUES (2025, N'Zomer in de Polder', '2025-07-11', '2025-07-13')
GO
INSERT INTO Genres (genreId, genre) VALUES (1, N'rock')
INSERT INTO Genres (genreId, genre) VALUES (2, N'elektronisch')
INSERT INTO Genres (genreId, genre) VALUES (3, N'hiphop')
INSERT INTO Genres (genreId, genre) VALUES (4, N'pop')
INSERT INTO Genres (genreId, genre) VALUES (5, N'jazz')
INSERT INTO Genres (genreId, genre) VALUES (6, N'folk')
INSERT INTO Genres (genreId, genre) VALUES (7, N'metal')
INSERT INTO Genres (genreId, genre) VALUES (8, N'klassiek')
GO
INSERT INTO Stages (stageId, stageName, capacity) VALUES (1, N'Main Stage', 25000)
INSERT INTO Stages (stageId, stageName, capacity) VALUES (2, N'De Tent', 6000)
INSERT INTO Stages (stageId, stageName, capacity) VALUES (3, N'Bosbar', 800)
INSERT INTO Stages (stageId, stageName, capacity) VALUES (4, N'Club Kelder', 1500)
INSERT INTO Stages (stageId, stageName, capacity) VALUES (5, N'Strandpodium', 3000)
GO
INSERT INTO Artists (artistId, artistName, country, formedYear, genreId) VALUES (1, N'De Frietkotrebellen', N'België', 2015, 1)
INSERT INTO Artists (artistId, artistName, country, formedYear, genreId) VALUES (2, N'Mayonaise Mafia', N'België', 2019, 3)
INSERT INTO Artists (artistId, artistName, country, formedYear, genreId) VALUES (3, N'Neon Nonnen', N'Nederland', 2017, 2)
INSERT INTO Artists (artistId, artistName, country, formedYear, genreId) VALUES (4, N'The Waffle Wizards', N'Verenigd Koninkrijk', 2008, 1)
INSERT INTO Artists (artistId, artistName, country, formedYear, genreId) VALUES (5, N'DJ Kriek', N'België', NULL, 2)
INSERT INTO Artists (artistId, artistName, country, formedYear, genreId) VALUES (6, N'Lisa & de Lichtmatrozen', N'België', 2012, 4)
INSERT INTO Artists (artistId, artistName, country, formedYear, genreId) VALUES (7, N'Kosmische Kip', N'Duitsland', 2010, 2)
INSERT INTO Artists (artistId, artistName, country, formedYear, genreId) VALUES (8, N'Blue Monday Brass', N'Frankrijk', 1998, 5)
INSERT INTO Artists (artistId, artistName, country, formedYear, genreId) VALUES (9, N'Mosselman', N'België', 2021, 3)
INSERT INTO Artists (artistId, artistName, country, formedYear, genreId) VALUES (10, N'Zuiderwind', N'Nederland', 2005, 6)
INSERT INTO Artists (artistId, artistName, country, formedYear, genreId) VALUES (11, N'Velvet Vandaag', N'België', NULL, 4)
INSERT INTO Artists (artistId, artistName, country, formedYear, genreId) VALUES (12, N'Thunderbeest', N'Noorwegen', 2001, 7)
INSERT INTO Artists (artistId, artistName, country, formedYear, genreId) VALUES (13, N'Saxofoon Sofie', N'België', 2016, 5)
INSERT INTO Artists (artistId, artistName, country, formedYear, genreId) VALUES (14, N'Bitterballen Beatbox', N'Nederland', 2020, 3)
INSERT INTO Artists (artistId, artistName, country, formedYear, genreId) VALUES (15, N'Les Escargots Électriques', N'Frankrijk', 2013, 2)
INSERT INTO Artists (artistId, artistName, country, formedYear, genreId) VALUES (16, N'Polderpunk', N'Nederland', 1995, 1)
INSERT INTO Artists (artistId, artistName, country, formedYear, genreId) VALUES (17, N'Echo Echo', N'Spanje', 2018, 4)
GO
--editie 2023: 14-16 juli
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (1, 2023, 1, 1, '2023-07-14 21:00', 75, 12000)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (2, 2023, 3, 2, '2023-07-14 23:30', 60, 4500)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (3, 2023, 5, 4, '2023-07-15 01:00', 120, NULL)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (4, 2023, 8, 3, '2023-07-15 16:00', 45, 1800)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (5, 2023, 6, 1, '2023-07-15 19:30', 60, 9000)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (6, 2023, 10, 3, '2023-07-15 14:00', 50, 1200)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (7, 2023, 4, 1, '2023-07-16 22:00', 90, 18000)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (8, 2023, 13, 3, '2023-07-16 15:30', 45, 900)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (9, 2023, 16, 2, '2023-07-16 20:00', 60, 5000)
--editie 2024: 12-14 juli
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (10, 2024, 2, 2, '2024-07-12 21:00', 60, 6500)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (11, 2024, 7, 4, '2024-07-13 00:30', 90, 3500)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (12, 2024, 1, 1, '2024-07-12 23:00', 80, 15000)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (13, 2024, 9, 2, '2024-07-13 18:00', 45, 2500)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (14, 2024, 15, 4, '2024-07-13 23:00', 75, 4000)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (15, 2024, 6, 1, '2024-07-13 20:30', 70, 11000)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (16, 2024, 12, 2, '2024-07-14 22:30', 60, 7000)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (17, 2024, 8, 3, '2024-07-14 17:00', 50, 2000)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (18, 2024, 5, 4, '2024-07-14 01:00', 150, 2500)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (19, 2024, 14, 3, '2024-07-14 15:00', 40, NULL)
--editie 2025: 11-13 juli
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (20, 2025, 4, 1, '2025-07-11 22:30', 90, 20000)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (21, 2025, 3, 2, '2025-07-11 20:00', 60, 5500)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (22, 2025, 2, 1, '2025-07-12 21:00', 75, 14000)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (23, 2025, 11, 3, '2025-07-12 16:30', 45, 1500)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (24, 2025, 7, 4, '2025-07-13 00:00', 90, 4000)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (25, 2025, 1, 1, '2025-07-13 22:00', 90, 17500)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (26, 2025, 10, 3, '2025-07-12 14:00', 50, 1300)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (27, 2025, 13, 3, '2025-07-13 15:00', 45, 1100)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (28, 2025, 9, 2, '2025-07-13 19:00', 60, 4800)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (29, 2025, 15, 4, '2025-07-12 23:30', 75, 4200)
INSERT INTO Performances (performanceId, festivalYear, artistId, stageId, startTime, durationMinutes, fee) VALUES (30, 2025, 16, 2, '2025-07-12 18:00', 55, NULL)
GO
INSERT INTO Visitors (visitorId, lastname, firstname, residence, birthDate, email) VALUES (1, N'Janssens', N'Lotte', N'Kortrijk', '2001-03-14', N'lotte.janssens@telenet.be')
INSERT INTO Visitors (visitorId, lastname, firstname, residence, birthDate, email) VALUES (2, N'Jansens', N'Pieter', N'Gent', '1998-11-02', N'pieterj@gmail.com')
INSERT INTO Visitors (visitorId, lastname, firstname, residence, birthDate, email) VALUES (3, N'Janssen', N'Eva', N'Leuven', '2003-06-21', NULL)
INSERT INTO Visitors (visitorId, lastname, firstname, residence, birthDate, email) VALUES (4, N'Claeys', N'Ruben', N'Brugge', '1995-01-30', N'ruben.claeys@skynet.be')
INSERT INTO Visitors (visitorId, lastname, firstname, residence, birthDate, email) VALUES (5, N'Claeys', N'Ines', N'Roeselare', '2000-09-09', N'ines.claeys@gmail.com')
INSERT INTO Visitors (visitorId, lastname, firstname, residence, birthDate, email) VALUES (6, N'Van den Broeck', N'Jonas', N'Antwerpen', '1989-12-24', N'jonas.vdb@proximus.be')
INSERT INTO Visitors (visitorId, lastname, firstname, residence, birthDate, email) VALUES (7, N'De Smet', N'Fien', N'Kortrijk', '2005-04-01', N'fien.desmet@gmail.com')
INSERT INTO Visitors (visitorId, lastname, firstname, residence, birthDate, email) VALUES (8, N'Vandamme', N'Arne', N'Kortrijk', '1992-07-15', N'arne@vandamme.be')
INSERT INTO Visitors (visitorId, lastname, firstname, residence, birthDate, email) VALUES (9, N'Maes', N'Noor', N'Gent', '2004-02-29', N'noor.maes@ugent.be')
INSERT INTO Visitors (visitorId, lastname, firstname, residence, birthDate, email) VALUES (10, N'Wouters', N'Kobe', N'Leuven', '1999-08-08', NULL)
INSERT INTO Visitors (visitorId, lastname, firstname, residence, birthDate, email) VALUES (11, N'Peeters', N'Hanne', N'Antwerpen', '1985-05-05', N'hanne.peeters@telenet.be')
INSERT INTO Visitors (visitorId, lastname, firstname, residence, birthDate, email) VALUES (12, N'Verstraete', N'Sam', N'Roeselare', '2002-10-10', N'sam.verstraete@gmail.com')
INSERT INTO Visitors (visitorId, lastname, firstname, residence, birthDate, email) VALUES (13, N'De Smet', N'Tibo', N'Brugge', '1997-03-03', N'tibo.ds@skynet.be')
INSERT INTO Visitors (visitorId, lastname, firstname, residence, birthDate, email) VALUES (14, N'Lambrecht', N'Zoë', N'Kortrijk', '2006-12-31', N'zoe.lambrecht@gmail.com')
INSERT INTO Visitors (visitorId, lastname, firstname, residence, birthDate, email) VALUES (15, N'Dewulf', N'Mats', N'Gent', '1994-06-06', N'mats.dewulf@telenet.be')
INSERT INTO Visitors (visitorId, lastname, firstname, residence, birthDate, email) VALUES (16, N'Goethals', N'Elise', N'Brugge', '1990-01-01', NULL)
GO
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (1, 1, 2023, N'Combi', '2023-02-14', 179)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (2, 2, 2023, N'Dagticket', '2023-07-01', 69)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (3, 4, 2023, N'VIP', '2023-03-20', 349)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (4, 6, 2023, N'Combi', '2022-12-24', 179)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (5, 11, 2023, N'Dagticket', '2023-07-14', 69)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (6, 1, 2024, N'Camping', '2024-01-10', 239)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (7, 3, 2024, N'Dagticket', '2024-06-30', 75)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (8, 4, 2024, N'VIP', '2024-02-02', 369)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (9, 5, 2024, N'Combi', '2024-03-15', 189)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (10, 7, 2024, N'Dagticket', '2024-07-12', 75)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (11, 8, 2024, N'Camping', '2024-04-01', 239)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (12, 9, 2024, N'Combi', '2024-05-20', 189)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (13, 12, 2024, N'Dagticket', '2024-07-13', 75)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (14, 1, 2025, N'Camping', '2025-01-15', 249)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (15, 2, 2025, N'Combi', '2025-02-28', 199)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (16, 4, 2025, N'VIP', '2025-01-05', 389)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (17, 5, 2025, N'Camping', '2025-03-01', 249)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (18, 6, 2025, N'Dagticket', '2025-07-11', 79)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (19, 7, 2025, N'Combi', '2025-04-18', 199)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (20, 9, 2025, N'Combi', '2025-05-01', 199)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (21, 13, 2025, N'VIP', '2025-06-15', 389)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (22, 14, 2025, N'Dagticket', '2025-07-12', 79)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (23, 15, 2025, N'Camping', '2025-02-14', 249)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (24, 8, 2025, N'Dagticket', '2025-07-13', 79)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (25, 8, 2025, N'Dagticket', '2025-07-12', 79)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (26, 11, 2025, N'Combi', '2025-03-30', 199)
INSERT INTO Tickets (ticketId, visitorId, festivalYear, ticketType, purchaseDate, price) VALUES (27, 12, 2025, N'Dagticket', '2025-07-13', 79)
GO
