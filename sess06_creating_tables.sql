USE Cust_db_adse2509;
GO

------------------------------------------------------------
-- Customer_1 table
------------------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'Customer_1')
BEGIN
    CREATE TABLE dbo.Customer_1
    (
        Customer_ID_Number NUMERIC(10,0) NOT NULL,
        Customer_Name VARCHAR(55) NOT NULL
    );
END
GO

ALTER TABLE dbo.Customer_1
ALTER COLUMN Customer_ID_Number NUMERIC(12,0) NOT NULL;

IF NOT EXISTS (
    SELECT 1 FROM sys.columns 
    WHERE name = 'Customer_contact' AND object_id = OBJECT_ID('dbo.Customer_1')
)
BEGIN
    ALTER TABLE dbo.Customer_1
    ADD Customer_contact VARCHAR(10) NOT NULL;
END
GO

IF EXISTS (
    SELECT 1 FROM sys.columns 
    WHERE name = 'Customer_contact' AND object_id = OBJECT_ID('dbo.Customer_1')
)
BEGIN
    ALTER TABLE dbo.Customer_1
    DROP COLUMN Customer_contact;
END
GO

------------------------------------------------------------
-- Buddies table
------------------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'Buddies')
BEGIN
    CREATE TABLE dbo.Buddies
    (
        Buddy_Number NUMERIC(12,0) NOT NULL PRIMARY KEY,
        Buddy_Name VARCHAR(150) NOT NULL,
        Buddy_Nickname VARCHAR(50)
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Buddies WHERE Buddy_Number = 101)
INSERT INTO dbo.Buddies (Buddy_Number, Buddy_Name, Buddy_Nickname)
VALUES
(101, 'Richard Parker', 'Richy'),
(102, 'Mary Susan', 'Sue'),
(103, 'John Davidson', 'Davy');

UPDATE dbo.Buddies
SET Buddy_Nickname = 'Richie'
WHERE Buddy_Number = 101;

DELETE FROM dbo.Buddies
WHERE Buddy_Number = 103;

------------------------------------------------------------
-- StoreProduct table
------------------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'StoreProduct')
BEGIN
    CREATE TABLE dbo.StoreProduct
    (
        ProductID INT NOT NULL PRIMARY KEY,
        Name NVARCHAR(40) NOT NULL,
        Price MONEY NOT NULL DEFAULT(100)
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.StoreProduct WHERE ProductID = 111)
INSERT INTO dbo.StoreProduct (ProductID, Name)
VALUES (111, 'Rivets');

------------------------------------------------------------
-- Person_Identity table
------------------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'Person_Identity')
BEGIN
    CREATE TABLE dbo.Person_Identity
    (
        PersonID INT IDENTITY(500,1) NOT NULL PRIMARY KEY,
        Mobilenumber BIGINT NOT NULL
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.Person_Identity WHERE Mobilenumber = 983452201)
INSERT INTO dbo.Person_Identity (Mobilenumber)
VALUES
(983452201),
(993027754);

------------------------------------------------------------
-- EMP_CellularPhone table
------------------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'EMP_CellularPhone')
BEGIN
    CREATE TABLE dbo.EMP_CellularPhone
    (
        PersonID UNIQUEIDENTIFIER DEFAULT NEWID() NOT NULL,
        PersonName NVARCHAR(50) NOT NULL
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM dbo.EMP_CellularPhone WHERE PersonName = 'William Smith')
INSERT INTO dbo.EMP_CellularPhone (PersonName)
VALUES
('William Smith'),
('Abigail Mueni');