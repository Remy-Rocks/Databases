CREATE DATABASE GameStore
GO
USE GameStore
GO

CREATE TABLE Customers
(
    customerId INT IDENTITY NOT NULL PRIMARY KEY,
    firstname NVARCHAR(30),
    lastname NVARCHAR(30),
    city NVARCHAR(30),
    birthYear INT
)
GO

CREATE TABLE Games
(
    gameId INT IDENTITY NOT NULL PRIMARY KEY,
    gameName NVARCHAR(50),
    genre NVARCHAR(30),
    price DECIMAL(6,2),
    releaseYear INT
)
GO

CREATE TABLE Orders
(
    orderId INT IDENTITY NOT NULL PRIMARY KEY,
    customerId INT NOT NULL,
    orderDate DATE,
    CONSTRAINT fk_Orders_customerId
        FOREIGN KEY(customerId) REFERENCES Customers(customerId)
)
GO

CREATE TABLE OrderDetails
(
    orderId INT NOT NULL,
    gameId INT NOT NULL,
    quantity INT,
    CONSTRAINT pk_OrderDetails PRIMARY KEY(orderId, gameId),
    CONSTRAINT fk_OrderDetails_orderId
        FOREIGN KEY(orderId) REFERENCES Orders(orderId),
    CONSTRAINT fk_OrderDetails_gameId
        FOREIGN KEY(gameId) REFERENCES Games(gameId)
)
GO

CREATE TABLE Employees
(
    employeeId INT IDENTITY NOT NULL PRIMARY KEY,
    firstname NVARCHAR(30),
    lastname NVARCHAR(30),
    department NVARCHAR(30),
    salary DECIMAL(8,2)
)
GO

-- CUSTOMERS

INSERT INTO Customers(firstname, lastname, city, birthYear) VALUES
                                                                ('Lucas','Peeters','Kortrijk',2001),
                                                                ('Emma','Janssens','Gent',1998),
                                                                ('Noah','Vermeulen','Brugge',2003),
                                                                ('Olivia','Dubois','Antwerpen',1995),
                                                                ('Liam','Maes','Kortrijk',2000),
                                                                ('Sofia','Willems','Gent',1999),
                                                                ('Arthur','Claes','Brugge',2002),
                                                                ('Louise','Martens','Leuven',1997),
                                                                ('Finn','Jacobs','Antwerpen',2004),
                                                                ('Marie','De Smet','Kortrijk',1996),
                                                                ('Milan','Baert','Gent',2001),
                                                                ('Elise','Vandamme','Roeselare',1994)
GO

-- GAMES

INSERT INTO Games(gameName, genre, price, releaseYear) VALUES
                                                           ('Minecraft','Sandbox',29.99,2011),
                                                           ('GTA V','Action',39.99,2013),
                                                           ('Cyberpunk 2077','RPG',49.99,2020),
                                                           ('Elden Ring','RPG',59.99,2022),
                                                           ('FIFA 25','Sports',69.99,2024),
                                                           ('Call of Duty','Shooter',79.99,2023),
                                                           ('The Sims 4','Simulation',19.99,2014),
                                                           ('Forza Horizon 5','Racing',49.99,2021),
                                                           ('Red Dead Redemption 2','Action',44.99,2018),
                                                           ('Stardew Valley','Simulation',14.99,2016),
                                                           ('Hogwarts Legacy','Adventure',54.99,2023),
                                                           ('Terraria','Sandbox',9.99,2011)
GO

-- ORDERS

INSERT INTO Orders(customerId, orderDate) VALUES
                                              (1,'2026-01-05'),
                                              (2,'2026-01-07'),
                                              (3,'2026-01-10'),
                                              (1,'2026-01-15'),
                                              (4,'2026-02-01'),
                                              (5,'2026-02-03'),
                                              (6,'2026-02-10'),
                                              (7,'2026-02-14'),
                                              (8,'2026-02-20'),
                                              (2,'2026-03-01'),
                                              (9,'2026-03-05'),
                                              (10,'2026-03-08'),
                                              (3,'2026-03-12'),
                                              (11,'2026-03-15'),
                                              (12,'2026-03-20'),
                                              (5,'2026-03-25')
GO

-- ORDER DETAILS

INSERT INTO OrderDetails(orderId, gameId, quantity) VALUES
                                                        (1,1,1),
                                                        (1,2,1),
                                                        (2,3,1),
                                                        (2,4,1),
                                                        (3,5,2),
                                                        (4,1,1),
                                                        (4,10,2),
                                                        (5,6,1),
                                                        (5,8,1),
                                                        (6,2,1),
                                                        (6,9,1),
                                                        (7,7,2),
                                                        (8,4,1),
                                                        (8,11,1),
                                                        (9,12,3),
                                                        (10,3,1),
                                                        (10,5,1),
                                                        (11,6,2),
                                                        (12,10,1),
                                                        (12,1,1),
                                                        (13,9,1),
                                                        (13,8,1),
                                                        (14,4,2),
                                                        (15,11,1),
                                                        (16,2,1),
                                                        (16,3,1)
GO

-- EMPLOYEES

INSERT INTO Employees(firstname, lastname, department, salary) VALUES
                                                                   ('Jan','Peeters','Sales',2500),
                                                                   ('Sarah','Janssens','IT',3200),
                                                                   ('Tom','Willems','Sales',2700),
                                                                   ('Lisa','Maes','Management',4000),
                                                                   ('Kevin','Claes','IT',3500),
                                                                   ('Nina','Martens','Sales',2600)
GO

