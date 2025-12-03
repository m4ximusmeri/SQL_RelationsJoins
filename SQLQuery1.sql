CREATE DATABASE Company;
GO

USE Company;
GO

CREATE TABLE Countries(
    Id INT PRIMARY KEY IDENTITY,
    Name NVARCHAR(100) NOT NULL
);

CREATE TABLE Cities(
    Id INT PRIMARY KEY IDENTITY,
    Name NVARCHAR(100) NOT NULL,
    CountryId INT NOT NULL
);

CREATE TABLE Employees(
    Id INT PRIMARY KEY IDENTITY,
    Name NVARCHAR(100) NOT NULL,
    Surname NVARCHAR(100) NOT NULL,
    Age INT,
    Salary DECIMAL(10,2),
    Position NVARCHAR(100),
    CityId INT,
    IsDeleted BIT DEFAULT 0
);

ALTER TABLE Cities
ADD CONSTRAINT FK_Cities_Countries
FOREIGN KEY (CountryId) REFERENCES Countries(Id);

ALTER TABLE Employees
ADD CONSTRAINT FK_Employees_Cities
FOREIGN KEY (CityId) REFERENCES Cities(Id);

INSERT INTO Countries(Name) VALUES
('Azerbaijan'),
('Turkey'),
('Germany');

INSERT INTO Cities(Name, CountryId) VALUES
('Baku', 1),
('Ganja', 1),
('Istanbul', 2),
('Berlin', 3);

INSERT INTO Employees(Name, Surname, Age, Salary, Position, CityId, IsDeleted) VALUES
('Ali', 'Huseynov', 28, 2500, 'Developer', 1, 0),
('Veli', 'Aliyev', 22, 1800, 'Reseption', 3, 0),
('Arzu', 'Mammadova', 32, 2100, 'Manager', 4, 1),
('Nurlan', 'Quliyev', 26, 3100, 'Reseption', 1, 1);

SELECT e.Name,
       e.Surname,
       c.Name AS City,
       co.Name AS Country
FROM Employees e
JOIN Cities c ON e.CityId = c.Id
JOIN Countries co ON c.CountryId = co.Id;

SELECT e.Name,
       e.Surname,
       co.Name AS Country
FROM Employees e
JOIN Cities c ON e.CityId = c.Id
JOIN Countries co ON c.CountryId = co.Id
WHERE e.Salary > 2000;

SELECT c.Name  AS City,
       co.Name AS Country
FROM Cities c
JOIN Countries co ON c.CountryId = co.Id;

SELECT e.Name,
       e.Surname,
       e.Age,
       e.Salary,
       e.Position,
       e.CityId,
       e.IsDeleted
FROM Employees e
WHERE e.Position = 'Reseption';

SELECT e.Name,
       e.Surname,
       c.Name  AS City,
       co.Name AS Country
FROM Employees e
JOIN Cities c ON e.CityId = c.Id
JOIN Countries co ON c.CountryId = co.Id
WHERE e.IsDeleted = 1;

