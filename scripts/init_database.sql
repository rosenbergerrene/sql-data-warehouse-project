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

-- Drop existing Database if it already exists
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'SQL_Test_Project')
BEGIN 
	ALTER DATABASE SQL_Test_Project SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE SQL_Test_Project;
END;
GO

-- Creating a new Database
CREATE DATABASE SQL_Test_Project;
GO

USE SQL_Test_Project;
GO

CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO

IF OBJECT_ID ('bronze.crm_customer' , 'U') IS NOT NULL --checks if the table already exists. If yes, the existing table will be dropped.
	DROP TABLE bronze.crm_customer;
CREATE TABLE bronze.crm_customer( --new table will be created
cust_id INT,
last_name NVARCHAR(50), 
first_name NVARCHAR(50), 
zip_code INT, 
gndr NVARCHAR(1)
);

IF OBJECT_ID ('bronze.crm_sales' , 'U') IS NOT NULL --checks if the table already exists. If yes, the existing table will be dropped.
	DROP TABLE bronze.crm_sales;
CREATE TABLE bronze.crm_sales(
order_id NVARCHAR(50),
order_date NVARCHAR(50),
cust_id NVARCHAR(50),
order_status NVARCHAR(50),
invoice_status NVARCHAR(50)
);

IF OBJECT_ID ('bronze.crm_sales_details' , 'U') IS NOT NULL --checks if the table already exists. If yes, the existing table will be dropped.
	DROP TABLE bronze.crm_sales_details;
CREATE TABLE bronze.crm_sales_details(
order_id INT,
prod_id INT,
units INT,
sales_price FLOAT,
sales_rebate FLOAT
);

IF OBJECT_ID ('bronze.erp_products' , 'U') IS NOT NULL --checks if the table already exists. If yes, the existing table will be dropped.
	DROP TABLE bronze.erp_products;
CREATE TABLE bronze.erp_products(
prod_id INT,
prod_descr NVARCHAR(50),
category NVARCHAR(50),
sub_category NVARCHAR(50),
rbcp FLOAT,
margin FLOAT
);























