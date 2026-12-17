/*
===============================================================================
                    BRONZE LAYER - DATA LOADING
===============================================================================

Purpose:
    Loads raw CRM and ERP data from six CSV files into Bronze Layer tables.

Overview:
    - Loads data from CRM and ERP source systems.
    - Truncates existing records before reloading.
    - Uses BULK INSERT to import CSV data.
    - Tracks individual and total execution time.
    - Handles errors using TRY...CATCH and THROW.

Warnings:
    - TRUNCATE removes existing records before loading.
    - Failed loads may leave tables empty.
    - SQL Server service account needs file access permissions.
    - Verify file paths and CSV formats before execution.

Execution:
    EXEC bronze.load_bronze;

===============================================================================
*/

CREATE OR ALTER PROCEDURE bronze.load_bronze
AS
BEGIN

    DECLARE @start_time DATETIME2;
    DECLARE @end_time DATETIME2;
    DECLARE @batch_start_time DATETIME2;
    DECLARE @batch_end_time DATETIME2;

    BEGIN TRY

        SET @batch_start_time = GETDATE();

        PRINT '==============================================';
        PRINT '        STARTING BRONZE LAYER LOAD';
        PRINT '==============================================';


        /*==============================================================
          1. LOAD CRM CUSTOMER INFORMATION
        ==============================================================*/

        SET @start_time = GETDATE();

        PRINT '----------------------------------------------';
        PRINT 'Loading CRM Customer Information';

        TRUNCATE TABLE bronze.crm_cust_info;

        BULK INSERT bronze.crm_cust_info
        FROM 'C:\Users\iamha\OneDrive\Desktop\SQL MASTER\Project\Data-Warehouse-Project\scripts\source_crm\cust_info.csv'
        WITH
        (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT 'CRM Customer Information Loaded';
        PRINT 'Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20)) + ' Seconds';


        /*==============================================================
          2. LOAD CRM PRODUCT INFORMATION
        ==============================================================*/

        SET @start_time = GETDATE();

        PRINT '----------------------------------------------';
        PRINT 'Loading CRM Product Information';

        TRUNCATE TABLE bronze.crm_prd_info;

        BULK INSERT bronze.crm_prd_info
        FROM 'C:\Users\iamha\OneDrive\Desktop\SQL MASTER\Project\Data-Warehouse-Project\scripts\source_crm\prd_info.csv'
        WITH
        (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT 'CRM Product Information Loaded';
        PRINT 'Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20)) + ' Seconds';


        /*==============================================================
          3. LOAD CRM SALES DETAILS
        ==============================================================*/

        SET @start_time = GETDATE();

        PRINT '----------------------------------------------';
        PRINT 'Loading CRM Sales Details';

        TRUNCATE TABLE bronze.crm_sales_details;

        BULK INSERT bronze.crm_sales_details
        FROM 'C:\Users\iamha\OneDrive\Desktop\SQL MASTER\Project\Data-Warehouse-Project\scripts\source_crm\sales_details.csv'
        WITH
        (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT 'CRM Sales Details Loaded';
        PRINT 'Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20)) + ' Seconds';


        /*==============================================================
          4. LOAD ERP LOCATION INFORMATION
        ==============================================================*/

        SET @start_time = GETDATE();

        PRINT '----------------------------------------------';
        PRINT 'Loading ERP Location Information';

        TRUNCATE TABLE bronze.erp_loc_a101;

        BULK INSERT bronze.erp_loc_a101
        FROM 'C:\Users\iamha\OneDrive\Desktop\SQL MASTER\Project\Data-Warehouse-Project\scripts\source_erp\LOC_A101.csv'
        WITH
        (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT 'ERP Location Information Loaded';
        PRINT 'Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20)) + ' Seconds';


        /*==============================================================
          5. LOAD ERP CUSTOMER INFORMATION
        ==============================================================*/

        SET @start_time = GETDATE();

        PRINT '----------------------------------------------';
        PRINT 'Loading ERP Customer Information';

        TRUNCATE TABLE bronze.erp_cust_az12;

        BULK INSERT bronze.erp_cust_az12
        FROM 'C:\Users\iamha\OneDrive\Desktop\SQL MASTER\Project\Data-Warehouse-Project\scripts\source_erp\CUST_AZ12.csv'
        WITH
        (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT 'ERP Customer Information Loaded';
        PRINT 'Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20)) + ' Seconds';


        /*==============================================================
          6. LOAD ERP PRODUCT CATEGORY INFORMATION
        ==============================================================*/

        SET @start_time = GETDATE();

        PRINT '----------------------------------------------';
        PRINT 'Loading ERP Product Category Information';

        TRUNCATE TABLE bronze.erp_px_cat_g1v2;

        BULK INSERT bronze.erp_px_cat_g1v2
        FROM 'C:\Users\iamha\OneDrive\Desktop\SQL MASTER\Project\Data-Warehouse-Project\scripts\source_erp\PX_CAT_G1V2.csv'
        WITH
        (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT 'ERP Product Category Information Loaded';
        PRINT 'Duration: ' + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20)) + ' Seconds';


        /*==============================================================
          BATCH LOAD COMPLETED
        ==============================================================*/

        SET @batch_end_time = GETDATE();

        PRINT '==============================================';
        PRINT '       BRONZE LAYER LOAD COMPLETED';
        PRINT '==============================================';

        PRINT 'Total Execution Time: '
            + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR(20))
            + ' Seconds';

    END TRY

    BEGIN CATCH

        PRINT '==============================================';
        PRINT '          BRONZE LAYER LOAD FAILED';
        PRINT '==============================================';

        PRINT 'Error Number: ' + CAST(ERROR_NUMBER() AS NVARCHAR(20));
        PRINT 'Error Message: ' + ERROR_MESSAGE();
        PRINT 'Error Line: ' + CAST(ERROR_LINE() AS NVARCHAR(20));

        THROW;

    END CATCH

END;
GO

-- Execute the Bronze Layer loading procedure
EXEC bronze.load_bronze;
GO
    