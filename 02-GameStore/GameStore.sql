-- Övning 2: Game Store

PRAGMA foreign_keys = ON;

-- Skapa tabellen Game
CREATE TABLE Game (
    Id INTEGER PRIMARY KEY,
    Title TEXT,
    Price REAL
);

-- Skapa tabellen Sale
CREATE TABLE Sale (
    Id INTEGER PRIMARY KEY,
    GameId INT,
    Quantity INT,
    FOREIGN KEY (GameId) REFERENCES Game(Id)
);

-- Lägg till fem spel
INSERT INTO Game (Id, Title, Price)
VALUES
    (1, 'Minecraft', 299),
    (2, 'FIFA', 599),
    (3, 'GTA V', 399),
    (4, 'Fortnite', 199),
    (5, 'The Sims 4', 349);

-- Lägg till tio försäljningar
INSERT INTO Sale (Id, GameId, Quantity)
VALUES
    (1, 1, 2),
    (2, 2, 1),
    (3, 3, 3),
    (4, 1, 4),
    (5, 2, 2),
    (6, 4, 1),
    (7, 3, 2),
    (8, 1, 1),
    (9, 4, 2),
    (10, 2, 3);

-- Fråga 1: Total försäljning per spel
SELECT Game.Title,
       SUM(Game.Price * Sale.Quantity) AS TotalRevenue
FROM Game
INNER JOIN Sale
ON Game.Id = Sale.GameId
GROUP BY Game.Id, Game.Title;

-- Fråga 2: Vilka spel har sålt för mer än 500 kr?
SELECT Game.Title,
       SUM(Game.Price * Sale.Quantity) AS TotalRevenue
FROM Game
INNER JOIN Sale
ON Game.Id = Sale.GameId
GROUP BY Game.Id, Game.Title
HAVING SUM(Game.Price * Sale.Quantity) > 500;

-- Fråga 3: Vilket spel har sålts mest?
SELECT Game.Title,
       SUM(Sale.Quantity) AS TotalSold
FROM Game
INNER JOIN Sale
ON Game.Id = Sale.GameId
GROUP BY Game.Id, Game.Title
ORDER BY TotalSold DESC
LIMIT 1;

-- Fråga 4: Vilka spel har aldrig sålts?
SELECT Game.Title
FROM Game
LEFT JOIN Sale
ON Game.Id = Sale.GameId
WHERE Sale.Id IS NULL;

-- Fråga 5: Vad är den totala omsättningen?
SELECT SUM(Game.Price * Sale.Quantity) AS TotalRevenue
FROM Game
INNER JOIN Sale
ON Game.Id = Sale.GameId;

-- Bonus: Skapa en loggtabell
CREATE TABLE SaleLog (
    Id INTEGER PRIMARY KEY,
    SaleId INTEGER,
    Message TEXT,
    CreatedAt TEXT
);

-- Skapa en trigger som loggar nya försäljningar
CREATE TRIGGER LogNewSale
AFTER INSERT ON Sale
BEGIN
    INSERT INTO SaleLog (SaleId, Message, CreatedAt)
    VALUES (NEW.Id, 'New sale registered', datetime('now'));
END;

-- Testa triggern utan att ändra ursprungliga data
BEGIN TRANSACTION;

INSERT INTO Sale (Id, GameId, Quantity)
VALUES (11, 1, 2);

SELECT * FROM SaleLog;

ROLLBACK;
