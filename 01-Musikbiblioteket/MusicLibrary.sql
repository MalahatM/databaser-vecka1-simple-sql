
-- ==========================================
-- Vecka 1 - Övning 1: Musikbiblioteket
-- Databashanterare: SQLite
-- ==========================================

PRAGMA foreign_keys = ON;

-- 1. Skapa tabeller

CREATE TABLE Artist (
    Id INTEGER PRIMARY KEY,
    Name TEXT NOT NULL
);

CREATE TABLE Album (
    Id INTEGER PRIMARY KEY,
    Title TEXT NOT NULL,
    ArtistId INT,
    FOREIGN KEY (ArtistId) REFERENCES Artist(Id)
);

CREATE TABLE Track (
    Id INTEGER PRIMARY KEY,
    Title TEXT NOT NULL,
    Length INTEGER NOT NULL CHECK (Length >= 10),
    AlbumId INT,
    FOREIGN KEY (AlbumId) REFERENCES Album(Id)
);

-- 2. Lägg till artister

INSERT INTO Artist (Id, Name)
VALUES
    (1, 'Adele'),
    (2, 'Coldplay'),
    (3, 'Shakira');

-- 3. Lägg till album

INSERT INTO Album (Id, Title, ArtistId)
VALUES
    (1, '25', 1),
    (2, '30', 1),
    (3, 'Parachutes', 2);

-- 4. Lägg till låtar

INSERT INTO Track (Id, Title, Length, AlbumId)
VALUES
    (1, 'Hello', 295, 1),
    (2, 'When We Were Young', 290, 1),
    (3, 'Easy On Me', 224, 2),
    (4, 'Oh My God', 225, 2),
    (5, 'Yellow', 269, 3),
    (6, 'Trouble', 270, 3);

-- ==========================================
-- SQL-frågor
-- ==========================================

-- Fråga 1:
-- Visa alla låtar med album och artist.

SELECT Track.Title, Album.Title, Artist.Name
FROM Track
INNER JOIN Album
ON Track.AlbumId = Album.Id
INNER JOIN Artist
ON Album.ArtistId = Artist.Id;


-- Fråga 2:
-- Vilket album har längst total speltid?

SELECT Album.Title, SUM(Track.Length)
FROM Track
INNER JOIN Album
ON Track.AlbumId = Album.Id
GROUP BY Album.Id, Album.Title
ORDER BY SUM(Track.Length) DESC
LIMIT 1;


-- Fråga 3:
-- Vilka artister har inga album?

SELECT Artist.Name
FROM Artist
LEFT JOIN Album
ON Album.ArtistId = Artist.Id
WHERE Album.Id IS NULL;


-- Fråga 4:
-- Vilka album har fler än 5 låtar?

SELECT Album.Title, COUNT(*)
FROM Track
INNER JOIN Album
ON Track.AlbumId = Album.Id
GROUP BY Album.Id, Album.Title
HAVING COUNT(*) > 5;


-- ==========================================
-- Bonus: CHECK CONSTRAINT
-- ==========================================

-- En låt måste vara minst 10 sekunder lång.
-- CHECK (Length >= 10) finns i tabellen Track.

-- Test 1: Ogiltigt värde (ska ge ett fel).
-- INSERT INTO Track (Id, Title, Length, AlbumId)
-- VALUES (7, 'Test Song', 5, 1);

-- Test 2: Giltigt gränsvärde.
-- INSERT INTO Track (Id, Title, Length, AlbumId)
-- VALUES (7, 'Test Song', 10, 1);

-- Ta bort testdata.
-- DELETE FROM Track WHERE Id = 7;
