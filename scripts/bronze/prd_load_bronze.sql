/*
==========================================================================
Stored Procedure :Load Bronze layer (Source -->Bronze)
==========================================================================
Script Purpose:
  This stored procedure loads data into the 'bronze' schema from external CSV files.
  It performs the following actions:
  -Truncates the bronze tables before loading data.
  -Uses the 'BULK INSERT' command to load data from CSV files to bronze tables.

Parameters:None
This stored procedure does not accept any parameters or return any values.

Usage:
  EXEC bronze.load_bronze;
============================================================================
*/

USE [DataWareHouse]
GO
/****** Object:  StoredProcedure [bronze].[load_bronze]    Script Date: 27-12-2026 10:23:24 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [bronze].[load_bronze] AS
BEGIN 
    DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
	BEGIN TRY
	SET @batch_start_time = GETDATE();
		PRINT '==================================================================';
		PRINT 'BRONZE LAYER TABLES';
		PRINT '==================================================================';


		PRINT '-------------------------------------------------------------------';
		PRINT 'DATA FROM CRM TABLES';
		PRINT '-------------------------------------------------------------------';

		SET @start_time = GETDATE();
		PRINT '>> TRUNCATING DATA FROM :bronze.crm_cust_info';
		TRUNCATE TABLE bronze.crm_cust_info;
		PRINT '>>INSERTING DATA INTO:bronze.crm_cust_info';
		BULK INSERT bronze.crm_cust_info
		FROM 'C:\Users\Nancy\OneDrive\Desktop\sql_pro\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
		WITH (
			FIRSTROW=2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT 'LOAD DURATION:'+ CAST (DATEDIFF(second,@start_time,@end_time) AS NVARCHAR) + ' seconds';
		PRINT '--------------------------------------------------->';

		SET @start_time = GETDATE();
		PRINT '>> TRUNCATING DATA FROM :bronze.crm_prd_info';
		TRUNCATE TABLE bronze.crm_prd_info;
		PRINT '>>INSERTING DATA INTO:bronze.crm_prd_info';
		BULK INSERT bronze.crm_prd_info
		FROM 'C:\Users\Nancy\OneDrive\Desktop\sql_pro\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
		WITH (
			FIRSTROW=2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT 'LOAD DURATION:'+ CAST (DATEDIFF(second,@start_time,@end_time) AS NVARCHAR) + ' seconds';
		PRINT '--------------------------------------------------->';

		SET @start_time = GETDATE();
		PRINT '>> TRUNCATING DATA FROM :bronze.crm_sales_details';
		TRUNCATE TABLE bronze.crm_sales_details;
		PRINT '>>INSERTING DATA INTO:bronze.crm_sales_details';
		BULK INSERT bronze.crm_sales_details
		FROM 'C:\Users\Nancy\OneDrive\Desktop\sql_pro\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
		WITH (
			FIRSTROW=2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT 'LOAD DURATION:'+ CAST (DATEDIFF(second,@start_time,@end_time) AS NVARCHAR) + ' seconds';
		PRINT '--------------------------------------------------->';

		PRINT '-------------------------------------------------------------------';
		PRINT 'DATA FROM ERP TABLES';
		PRINT '-------------------------------------------------------------------';

		SET @start_time = GETDATE();
		PRINT '>> TRUNCATING DATA FROM :bronze.erp_cust_az12';
		TRUNCATE TABLE bronze.erp_cust_az12;
		PRINT '>>INSERTING DATA INTO:bronze.erp_cust_az12';
		BULK INSERT bronze.erp_cust_az12
		FROM 'C:\Users\Nancy\OneDrive\Desktop\sql_pro\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\cust_az12.csv'
		WITH (
			FIRSTROW=2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT 'LOAD DURATION:'+ CAST (DATEDIFF(second,@start_time,@end_time) AS NVARCHAR) + ' seconds';
		PRINT '--------------------------------------------------->';


		SET @start_time = GETDATE();
		PRINT '>> TRUNCATING DATA FROM :bronze.erp_loc_a101';
		TRUNCATE TABLE bronze.erp_loc_a101;
		PRINT '>>INSERTING DATA INTO:bronze.erp_loc_a101';
		BULK INSERT bronze.erp_loc_a101
		FROM 'C:\Users\Nancy\OneDrive\Desktop\sql_pro\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\loc_a101.csv'
		WITH (
			FIRSTROW=2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT 'LOAD DURATION:'+ CAST (DATEDIFF(second,@start_time,@end_time) AS NVARCHAR) + ' seconds';
		PRINT '--------------------------------------------------->';


		SET @start_time = GETDATE();
		PRINT '>> TRUNCATING DATA FROM :erp_px_cat_g1v2';
		TRUNCATE TABLE bronze.erp_px_cat_g1v2;
		PRINT '>>INSERTING DATA INTO:bronze.erp_px_cat_g1v2';
		BULK INSERT bronze.erp_px_cat_g1v2
		FROM 'C:\Users\Nancy\OneDrive\Desktop\sql_pro\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\px_cat_g1v2.csv'
		WITH(
			FIRSTROW=2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT 'LOAD DURATION:'+ CAST (DATEDIFF(second,@start_time,@end_time) AS NVARCHAR) + ' seconds';
		PRINT '--------------------------------------------------->';
		SET @batch_end_time = GETDATE();
		PRINT '=====================================================';
		PRINT 'LOADING BRONZE LAYER IS COMPLETED';
		PRINT 'Total load Duration:' + CAST (DATEDIFF(SECOND, @batch_start_time,@batch_end_time) AS NVARCHAR)+ ' seconds';
		PRINT '=====================================================';
	END TRY
    BEGIN CATCH
		PRINT '=====================================================';
		PRINT 'ERROR OCCURED WHILE LOADING DATA INTO BRONZE LAYER';
		PRINT 'Error Message' + ERROR_MESSAGE();
		PRINT 'Error Number' + CAST(ERROR_NUMBER() AS NVARCHAR);
		PRINT 'Error State' + CAST(ERROR_STATE() AS NVARCHAR);
		PRINT '=====================================================';
	END CATCH
END
GO
