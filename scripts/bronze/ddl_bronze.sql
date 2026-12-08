
USE DataWarehouse;
GO

CREATE OR ALTER PROCEDURE bronze.load_bronze
AS
BEGIN
    DECLARE @start_time DATETIME;
    DECLARE @end_time DATETIME;

    BEGIN TRY

        PRINT '==========================================';
        PRINT 'Loading Bronze Layer';
        PRINT '==========================================';

        -- ==========================================
        -- CREATE BRONZE TABLES (ONLY IF NOT EXISTS)
        -- ==========================================

        PRINT 'Creating Bronze Tables...';

        IF OBJECT_ID('bronze.crm_cust_info', 'U') IS NULL
        CREATE TABLE bronze.crm_cust_info (
            cst_id INT,
            cst_key NVARCHAR(50),
            cst_firstname NVARCHAR(50),
            cst_lastname NVARCHAR(50),
            cst_material_status NVARCHAR(50),
            cst_gender NVARCHAR(50),
            cst_create_data DATE
        );

        IF OBJECT_ID('bronze.prd_info', 'U') IS NULL
        CREATE TABLE bronze.prd_info (
            prd_id INT,
            prd_key NVARCHAR(50),
            prd_nm NVARCHAR(50),
            prd_cost INT,
            prd_line NVARCHAR(50),
            prd_start_dt DATETIME,
            prd_end_dt DATETIME
        );

        IF OBJECT_ID('bronze.crm_sales_details', 'U') IS NULL
        CREATE TABLE bronze.crm_sales_details (
            sls_ord_num NVARCHAR(50),
            sls_prd_key NVARCHAR(50),
            sls_cust_id INT,
            sls_order_dt INT,
            sls_ship_dt INT,
            sls_due_dt INT,
            sls_sales INT,
            sls_quality INT,
            sls_price INT
        );

        IF OBJECT_ID('bronze.erp_loc_a101', 'U') IS NULL
        CREATE TABLE bronze.erp_loc_a101 (
            cid NVARCHAR(50),
            cntry NVARCHAR(50)
        );

        IF OBJECT_ID('bronze.erp_cust_az12', 'U') IS NULL
        CREATE TABLE bronze.erp_cust_az12 (
            cid NVARCHAR(50),
            bdate DATE,
            gen NVARCHAR(50)
        );

        IF OBJECT_ID('bronze.erp_px_cat_g1v2', 'U') IS NULL
        CREATE TABLE bronze.erp_px_cat_g1v2 (
            id NVARCHAR(50),
            cat NVARCHAR(50),
            subcat NVARCHAR(50),
            maintenance NVARCHAR(50)
        );

        PRINT 'Bronze Tables Created Successfully';

        -- ==========================================
        -- LOAD CRM DATA
        -- ==========================================

        PRINT '------------------------------------------';
        PRINT 'Loading CRM Tables';
        PRINT '------------------------------------------';

        -- 1. CRM CUSTOMER INFO

        SET @start_time = GETDATE();

        PRINT '>> Truncating Table: bronze.crm_cust_info';

        TRUNCATE TABLE bronze.crm_cust_info;

        PRINT '>> Inserting Data Into: bronze.crm_cust_info';

        BULK INSERT bronze.crm_cust_info
        FROM 'C:\Users\Sejal\Desktop\data_agent\data\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: ' +
              CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' Seconds';
         


        -- 2. CRM PRODUCT INFO

        SET @start_time = GETDATE();

        PRINT '>> Truncating Table: bronze.prd_info';

        TRUNCATE TABLE bronze.prd_info;

        PRINT '>> Inserting Data Into: bronze.prd_info';

        BULK INSERT bronze.prd_info
        FROM 'C:\Users\Sejal\Desktop\data_agent\data\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: ' +
              CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' Seconds';


        -- 3. CRM SALES DETAILS

        SET @start_time = GETDATE();

        PRINT '>> Truncating Table: bronze.crm_sales_details';

        TRUNCATE TABLE bronze.crm_sales_details;

        PRINT '>> Inserting Data Into: bronze.crm_sales_details';

        BULK INSERT bronze.crm_sales_details
        FROM 'C:\Users\Sejal\Desktop\data_agent\data\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: ' +
              CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' Seconds';


        -- ==========================================
        -- LOAD ERP DATA
        -- ==========================================

        PRINT '------------------------------------------';
        PRINT 'Loading ERP Tables';
        PRINT '------------------------------------------';


        -- 4. ERP LOCATION

        SET @start_time = GETDATE();

        PRINT '>> Truncating Table: bronze.erp_loc_a101';

        TRUNCATE TABLE bronze.erp_loc_a101;

        PRINT '>> Inserting Data Into: bronze.erp_loc_a101';

        BULK INSERT bronze.erp_loc_a101
        FROM 'C:\Users\Sejal\Desktop\data_agent\data\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\loc_a101.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: ' +
              CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' Seconds';


        -- 5. ERP CUSTOMER

        SET @start_time = GETDATE();

        PRINT '>> Truncating Table: bronze.erp_cust_az12';

        TRUNCATE TABLE bronze.erp_cust_az12;

        PRINT '>> Inserting Data Into: bronze.erp_cust_az12';

        BULK INSERT bronze.erp_cust_az12
        FROM 'C:\Users\Sejal\Desktop\data_agent\data\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\cust_az12.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: ' +
              CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' Seconds';


        -- 6. ERP PRODUCT CATEGORY

        SET @start_time = GETDATE();

        PRINT '>> Truncating Table: bronze.erp_px_cat_g1v2';

        TRUNCATE TABLE bronze.erp_px_cat_g1v2;

        PRINT '>> Inserting Data Into: bronze.erp_px_cat_g1v2';

        BULK INSERT bronze.erp_px_cat_g1v2
        FROM 'C:\Users\Sejal\Desktop\data_agent\data\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\px_cat_g1v2.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: ' +
              CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR) + ' Seconds';


        PRINT '==========================================';
        PRINT 'Bronze Layer Loading Completed';
        PRINT '==========================================';

    END TRY

    BEGIN CATCH

        PRINT '==========================================';
        PRINT 'ERROR OCCURRED DURING BRONZE LOADING';
        PRINT 'Error Message: ' + ERROR_MESSAGE();
        PRINT 'Error Number: ' + CAST(ERROR_NUMBER() AS NVARCHAR);
        PRINT 'Error State: ' + CAST(ERROR_STATE() AS NVARCHAR);
        PRINT '==========================================';

    END CATCH

END;
GO

-- EXECUTE STORED PROCEDURE

EXEC bronze.load_bronze;
GO
