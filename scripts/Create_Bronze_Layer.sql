/*
========================================
Create Bronze Layer
========================================
Script Purpose:
	This script creates the bronze layer based on 4 CSV files called crm_customer, crm_sales, crm_sales_details, epr_products. 
	After checking if it already exists.
	If the tables exists, it is dropped and recreated. 
	After creating the tables, data from CSV files will be loaded into each table. 

WARNING:
	Running the script will drop the entire 'DataWarehouse' database if it exists. 
	All data in the database will be permanently deleted. Proceed with caution and ensure you have proper backups before running this script
*/


USE SQL_Test_Project;
USE SQL_Test_Project;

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
GO


CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
	DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
	BEGIN TRY
		SET @batch_start_time = GETDATE();
		Print '=======================';
		Print 'Loading bronze layer';
		Print '=======================';

		Print '-----------------------';
		Print 'Loading CRM Tables';
		Print '-----------------------';

		SET @start_time = GETDATE();
		Print '>> Truncating Table: bronze.crm_customer';
		--Full load by first truncating the table and then insert all data from csv file to the bronze layer
		TRUNCATE TABLE bronze.crm_customer;
		Print '>> Inserting Data into: bronze.crm_customer';
		BULK INSERT bronze.crm_customer
		FROM 'C:\Users\Rosi\Desktop\Data\sql\Testdatensatz\Kunden.csv'
		WITH (
			FIRSTROW = 2, --important information for sql to be aware that the data itself begins in the second row
			FIELDTERMINATOR = '@', --important information for sql to know how to split the data in the csv file
			TABLOCK -- the whole table is locked during the upload
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '----------------------'

		SET @start_time = GETDATE();
		Print '>> Truncating Table: bronze.crm_sales';
		--Full load by first truncating the table and then insert all data from csv file to the bronze layer
		TRUNCATE TABLE bronze.crm_sales;
		Print '>> Inserting Data into: bronze.crm_sales';
		BULK INSERT bronze.crm_sales
		FROM 'C:\Users\Rosi\Desktop\Data\sql\Testdatensatz\Verkaeufe.csv'
		WITH (
			FIRSTROW = 2, --important information for sql to be aware that the data itself begins in the second row
			FIELDTERMINATOR = '@', --important information for sql to know how to split the data in the csv file
			TABLOCK -- the whole table is locked during the upload
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '----------------------'

		SET @start_time = GETDATE();
		Print '>> Truncating Table: bronze.crm_sales_details';
		--Full load by first truncating the table and then insert all data from csv file to the bronze layer
		TRUNCATE TABLE bronze.crm_sales_details;
		Print '>> Inserting Data into: bronze.crm_sales_details';
		BULK INSERT bronze.crm_sales_details
		FROM 'C:\Users\Rosi\Desktop\Data\sql\Testdatensatz\Verkaufspositionen.csv'
		WITH (
			FIRSTROW = 2, --important information for sql to be aware that the data itself begins in the second row
			FIELDTERMINATOR = '@', --important information for sql to know how to split the data in the csv file
			TABLOCK -- the whole table is locked during the upload
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '----------------------'

		SET @start_time = GETDATE();
		Print '>> Truncating Table: bronze.erp_products';
		--Full load by first truncating the table and then insert all data from csv file to the bronze layer
		TRUNCATE TABLE bronze.erp_products;
		Print '>> Inserting Data into: bronze.erp_products';
		BULK INSERT bronze.erp_products
		FROM 'C:\Users\Rosi\Desktop\Data\sql\Testdatensatz\Produkte.csv'
		WITH (
			FIRSTROW = 2, --important information for sql to be aware that the data itself begins in the second row
			FIELDTERMINATOR = '@', --important information for sql to know how to split the data in the csv file
			CODEPAGE = '1252',
			TABLOCK -- the whole table is locked during the upload
		);
		SET @end_time = GETDATE();
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
		PRINT '----------------------'


		--SELECT * FROM bronze.*; -- check data quality: is data in every column and does each header match to the content.
		SELECT COUNT(*) FROM bronze.crm_customer; --check number of data and compare it against the rows in the file.
		SELECT COUNT(*) FROM bronze.crm_sales; --check number of data and compare it against the rows in the file.
		SELECT COUNT(*) FROM bronze.crm_sales_details; --check number of data and compare it against the rows in the file.
		SELECT COUNT(*) FROM bronze.erp_products; --check number of data and compare it against the rows in the file.
	

		Print '===============';	
		Print 'Loading completed';
		Print '===============';
		SET @end_time = GETDATE();
	SET @batch_end_time = GETDATE();
	Print '>> The whole Batch Duration: ' + CAST(DATEDIFF(second, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' seconds';
	END TRY
	
	BEGIN CATCH
		PRINT '=================';
		PRINT 'Error occured during loading bronze layer';
		PRINT 'Error Message: ' + ERROR_MESSAGE();
		PRINT 'Error Number: ' + CAST (ERROR_NUMBER() AS NVARCHAR);
		PRINT '=================';
	END CATCH
END; 
GO

EXEC bronze.load_bronze;
GO

SELECT TOP 10 * FROM bronze.crm_customer ;
SELECT TOP 10 * FROM bronze.crm_sales ;
SELECT TOP 10 * FROM bronze.crm_sales_details ;
SELECT TOP 10 * FROM bronze.erp_products ;

