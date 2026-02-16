CREATE DATABASE MusicDB;
GO


USE MusicDB;
GO


CREATE TABLE Singers (
    SingerID INT PRIMARY KEY,
    SingerName VARCHAR(100),
    Genre VARCHAR(50)
);


CREATE TABLE Songs (
    SongID INT PRIMARY KEY,
    SongTitle VARCHAR(100),
    ReleaseYear INT,
    SingerID INT,
    FOREIGN KEY (SingerID) REFERENCES Singers(SingerID)
);


INSERT INTO Singers (SingerID, SingerName, Genre) VALUES
(1, 'Taylor Swift', 'Pop'),
(2, 'Ed Sheeran', 'Pop'),
(3, 'Adele', 'Soul'),
(4, 'Bruno Mars', 'R&B'),
(5, 'Billie Eilish', 'Alternative');


INSERT INTO Songs (SongID, SongTitle, ReleaseYear, SingerID) VALUES
(101, 'Love Story', 2008, 1),
(102, 'Shape of You', 2017, 2),
(103, 'Hello', 2015, 3),
(104, 'Uptown Funk', 2014, 4),
(105, 'Bad Guy', 2019, 5);


SELECT
    S.SongTitle,
    S.ReleaseYear,
    G.SingerName,
    G.Genre
FROM Songs S
JOIN Singers G
    ON S.SingerID = G.SingerID;