------------------------------------------------------------
-- Create database if it doesn't exist
------------------------------------------------------------
IF NOT EXISTS (SELECT 1 FROM sys.databases WHERE name = 'Cust_db_adse2509')
BEGIN
    CREATE DATABASE Customer_DB_ADSE2509;
END
GO

USE Cust_db_adse2509;
GO