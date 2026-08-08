/*
========================================
Create Database and Schemas
========================================
Script Purpose:
	This script creates a new database named 'DataWarehouse' after checking if it already exists.
	If the database exists, it is dropped and recreated. Additionally, the script sets up three schemas withing the database: 'bronze', 'silver', 'gold'.

WARNING:
	Running the script will drop the entire 'DataWarehouse' database if it exists. 
	All data in the database will be permanently deleted. Proceed with caution and ensure you have proper backups before running this script
*/

USE master;
GO

-- Drop and recreate the 'SQL_Test_Project' database if existing
IF EXISTS(SELECT 1 FROM sys.databases WHERE name = 'SQL_Test_Project')
BEGIN
	ALTER DATABASE SQL_Test_Project SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE SQL_Test_Project;
END;
GO

-- Create the 'DataWarehouse' database
CREATE DATABASE SQL_Test_Project;
GO

USE SQL_Test_Project
GO 

--Create Schemas 
CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO
