CREATE DATABASE AcademyDb
GO
USE AcademyDb
GO

CREATE TABLE Departments (
[Id] INT IDENTITY PRIMARY KEY NOT NULL,
[Financing] MONEY NOT NULL DEFAULT 0,
[Name] NVARCHAR(100) UNIQUE NOT NULL DEFAULT 'No Name',
CONSTRAINT positive_financy CHECK ([Financing] >= 0)
)

GO

CREATE TABLE Faculties(
[Id] INT IDENTITY PRIMARY KEY NOT NULL,
[Dean] NVARCHAR(MAX) NOT NULL DEFAULT 'No Dean',
[Name] NVARCHAR(100) NOT NULL DEFAULT 'No Name',
CONSTRAINT unique_prob UNIQUE ([Name])
)

GO

CREATE TABLE Groups (
[Id] INT IDENTITY PRIMARY KEY NOT NULL,
[Name] NVARCHAR(10) UNIQUE NOT NULL DEFAULT 'No Name',
[Rating] INT NOT NULL,
[Year]	INT NOT NULL,
CONSTRAINT property_c CHECK(
[Rating] BETWEEN 0 AND 5
AND 
[Year] BETWEEN 1 AND 5
))

GO 

CREATE TABLE Teachers (
[Id] INT IDENTITY PRIMARY KEY NOT NULL,
[EmploymentDate] DATE NOT NULL,
[Assistant] BIT NOT NULL DEFAULT 0,
[Professor] BIT NOT NULL DEFAULT 0,
[Name] NVARCHAR(100) NOT NULL DEFAULT 'No Name',
[Position] NVARCHAR(MAX) NOT NULL DEFAULT 'No Professor',
[Premium] MONEY NOT NULL DEFAULT 0,
[Salary] MONEY NOT NULL,
[Surname] NVARCHAR(MAX) NOT NULL DEFAULT 'No Surname',
CONSTRAINT check_prob CHECK (
[EmploymentDate] >= '1990-01-01'
AND
[Premium] >= 0 
AND
[Salary] > 0
))

GO 

INSERT INTO Departments ([Financing], [Name])
VALUES
(15000, 'Mathematics'),
(9000, 'Physics'),
(26000, 'Chemistry'),
(12000, 'Biology'),
(18000, 'History');

GO 

GO 

INSERT INTO Faculties ([Name], [Dean])
VALUES
('Dr. Aliyev', 'Engineering'),
('Dr. Hasanov', 'Computer Science'),
('Dr. Mammadova', 'Law'),
('Dr. Rahimov', 'Medicine'),
('Dr. Suleymanova', 'Arts');

GO 

GO 

INSERT INTO Groups ([Name], [Rating], [Year])
VALUES
('G101', 4, 1),
('G102', 3, 2),
('G201', 5, 3),
('G202', 2, 4),
('G301', 3, 5);

GO 

GO 

INSERT INTO Teachers ([EmploymentDate], [Assistant], [Professor], [Surname], [Name], [Position], [Premium], [Salary])
VALUES
('1995-03-12', 1, 0, 'Huseynova', 'Aysel', 'Assistant', 200, 800),
('2002-06-25', 0, 1, 'Aliyev', 'Elmar', 'Professor', 500, 1200),
('2010-09-10', 1, 0, 'Mammadova', 'Nigar', 'Assistant', 300, 1000),
('1998-01-20', 0, 1, 'Rashidov', 'Tural', 'Professor', 450, 1500),
('2005-11-30', 1, 0, 'Guliyeva', 'Leyla', 'Assistant', 250, 900);

GO 

SELECT [Name], [Financing], [Id]
FROM Departments

GO

SELECT 
[Name] AS [GroupName] ,
[Rating] AS [GroupRating]
FROM Groups

GO 

SELECT [Surname]
FROM Teachers
ORDER BY ([Salary] / [Premium] ) * 100, [Salary] / 100

GO

SELECT 'The dean of faculty' + [Name] + 'is'+ [Dean] AS Faculty
FROM Faculties

GO

SELECT [Name]
FROM Teachers
WHERE [Salary] > 1050 AND [Professor] = 1

GO

SELECT [Name]
FROM Departments
WHERE [Financing] < 11000 OR [Financing] > 25000

GO

SELECT [Name]
FROM Faculties
WHERE [Name] != 'Computer Science'

GO

Select [Name], [Position]
FROM Teachers
WHERE [Professor] = 0 

GO

SELECT [Surname], [Position], [Salary], [Premium]
FROM Teachers
WHERE [Assistant] = 1 AND [Premium] > 160 AND [Premium] < 550

GO 

SELECT [Surname], [Salary]
FROM Teachers
WHERE [Assistant] = 1 

GO 

SELECT [Surname], [Position]
FROM Teachers
WHERE [EmploymentDate] < '01.01.2000'

GO 

SELECT [Name] AS 'Name of Department'
FROM Departments
WHERE [Name] <= 'Software Development Department'
ORDER BY [Name]

GO

SELECT [Name]
FROM Teachers
WHERE [Salary] < 1200 AND [Premium] < 1200

GO

SELECT [Name], [Rating]
FROM Groups
WHERE [Year] = 5 AND [Rating] >= 2 AND [Rating] <= 4 

GO 

SELECT [Name] 
FROM Teachers
WHERE [Salary] < 500 AND [Premium] < 200
