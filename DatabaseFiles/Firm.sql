/* *****************************************************************************
 * Aanmaken van de databank FIRM
 * Opvullen van de tabellen met testdata
 * *****************************************************************************/
USE master
GO

--Opgepast, een bestaande databank FIRM wordt eerst verwijderd!
IF exists (SELECT * FROM sysdatabases WHERE NAME='Firm')
BEGIN
	-- db single-user maken om niet in gebruik te zijn bij verwijderen
	ALTER DATABASE Firm SET SINGLE_USER WITH ROLLBACK IMMEDIATE
	DROP DATABASE Firm
END
GO

--Creatie databank Firm
CREATE DATABASE Firm
GO

USE Firm
GO
--Creatie tabel Branches 
CREATE TABLE Branches
(branchName VARCHAR(20) NOT NULL,
 department	VARCHAR(20),
 [location] VARCHAR(20),
 CONSTRAINT pk_Branches PRIMARY KEY (branchName))
GO
--Creatie tabel Functions 
CREATE TABLE Functions
(functionName VARCHAR(20) NOT NULL,
 minimumSalary INT,
 maximumSalary INT,
 CONSTRAINT pk_Functions PRIMARY KEY(functionName))
GO
--Creatie tabel Employees 
CREATE TABLE Employees
(employeeNumber	INT NOT NULL,
 employeeName VARCHAR(20),
 organizationCode CHAR(2),
 functionName VARCHAR(20),
 salary INT,
 branchName VARCHAR(20),
 CONSTRAINT pk_Employees PRIMARY KEY(employeeNumber),
 CONSTRAINT fk_Employees_branchName FOREIGN KEY(branchName) REFERENCES Branches(branchName),
 CONSTRAINT fk_Employees_functionName FOREIGN KEY(functionName) REFERENCES Functions(functionName))
GO
--Creatie tabel Replacements 
CREATE TABLE Replacements
(employeeNumber	INT NOT NULL,
 replacementNumber INT NOT NULL,
 CONSTRAINT pk_Replacements PRIMARY KEY(employeeNumber, replacementNumber),
 CONSTRAINT fk_Replacements_employeeNumber FOREIGN KEY(employeeNumber) REFERENCES Employees(employeeNumber),
 CONSTRAINT fk_Replacements_replacementNumber FOREIGN KEY(replacementNumber) REFERENCES Employees(employeeNumber))
GO
-- Testdata toevoegen
INSERT INTO Branches VALUES ('Computerland','Verkoop','Brussel')
INSERT INTO Branches VALUES ('Technica','Verkoop','Antwerpen')
INSERT INTO Branches VALUES ('Paradise','Verkoop','Gent')
INSERT INTO Branches VALUES ('Training','Opleiding','Antwerpen')
INSERT INTO Branches VALUES ('Leasing','Verhuur','Antwerpen')
INSERT INTO Branches VALUES ('BrugIT','Opleiding','Brugge')
GO
INSERT INTO Functions VALUES ('Directeur',100000,140000)
INSERT INTO Functions VALUES ('Onderdirecteur',75000,100000)
INSERT INTO Functions VALUES ('DBA',65000,85000)
INSERT INTO Functions VALUES ('Lesgever',55000,80000)
INSERT INTO Functions VALUES ('Analist',45000,60000)
INSERT INTO Functions VALUES ('Programmeur',32000,44000)
INSERT INTO Functions VALUES ('Technicus',30000,37000)
INSERT INTO Functions VALUES ('Vertegenwoordiger',30000,40000)
GO
INSERT INTO Employees VALUES (1,'Buylaert','B3','Vertegenwoordiger',40000,'Computerland')
INSERT INTO Employees VALUES (2,'Vervekke','B3','Vertegenwoordiger',42000,'Computerland')
INSERT INTO Employees VALUES (3,'Janssens','B1','Directeur',100000,'Computerland')
INSERT INTO Employees VALUES (4,'Lievens','B2','Analist',55000,'Computerland')
INSERT INTO Employees VALUES (5,'Lutenberg','B2','Analist',60000,'Computerland')
INSERT INTO Employees VALUES (6,'Jens','A1','Directeur',150000,'Technica')
INSERT INTO Employees VALUES (7,'Timan','A1','Onderdirecteur',120000,'Technica')
INSERT INTO Employees VALUES (8,'Imbrecht','A2','Programmeur',35000,'Technica')
INSERT INTO Employees VALUES (9,'Pieters','A2','Analist',43000,'Technica')
INSERT INTO Employees VALUES (10,'Peeters','A2','Analist',50000,'Technica')
INSERT INTO Employees VALUES (11,'Mansaert','A2','DBA',70000,'Technica')
INSERT INTO Employees VALUES (12,'Lutenberg','G1','Onderdirecteur',85000,'Paradise')
INSERT INTO Employees VALUES (13,'Klerk','G3','Vertegenwoordiger',28000,'Paradise')
INSERT INTO Employees VALUES (14,'Konings','G2','Analist',45000,'Paradise')
INSERT INTO Employees VALUES (15,'Dingens','A1','Directeur',80000,'Training')
INSERT INTO Employees VALUES (16,'Van Loo','A4','Lesgever',81000,'Training')
INSERT INTO Employees VALUES (17,'Van Snit','A4','Lesgever',60000,'Training')
INSERT INTO Employees VALUES (18,'Van Meer','A3','Technicus',43000,'Leasing')
INSERT INTO Employees VALUES (19,'Meesen','A3','Technicus',37000,'Leasing')
INSERT INTO Employees VALUES (20,'Delmot','A1','Onderdirecteur',83000,'Leasing')
GO
INSERT INTO Replacements VALUES (1,2)
INSERT INTO Replacements VALUES (4,5)
INSERT INTO Replacements VALUES (5,4)
INSERT INTO Replacements VALUES (3,6)
INSERT INTO Replacements VALUES (6,7)
INSERT INTO Replacements VALUES (7,6)
INSERT INTO Replacements VALUES (8,9)
INSERT INTO Replacements VALUES (8,10)
INSERT INTO Replacements VALUES (9,10)
INSERT INTO Replacements VALUES (10,9)
INSERT INTO Replacements VALUES (14,11)
INSERT INTO Replacements VALUES (16,17)
INSERT INTO Replacements VALUES (17,16)
INSERT INTO Replacements VALUES (18,19)
INSERT INTO Replacements VALUES (19,18)
INSERT INTO Replacements VALUES (20,15)
GO
