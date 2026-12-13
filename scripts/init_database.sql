/*
================================================================================
SCRIPT NAME: DataWarehouse Initialization Script

PURPOSE:
This script initializes the DataWarehouse environment in SQL Server.

WHAT THIS SCRIPT DOES:
1. Connects to the master database.
2. Creates the DataWarehouse database.
3. Drops and recreates DataWarehouse if it already exists.
4. Creates three schemas: bronze, silver, and gold.

WHAT HAPPENS WHEN YOU RUN THIS SCRIPT:
- A new DataWarehouse database is created if you run the CREATE DATABASE step.
- If you run the DROP AND RECREATE section, the existing DataWarehouse database
  is permanently deleted along with its tables, data, views, and other objects.
- The database is recreated from scratch.
- The bronze, silver, and gold schemas are created inside the database.

IMPORTANT:
- Run this script carefully.
- The DROP AND RECREATE section causes data loss.
- SINGLE_USER WITH ROLLBACK IMMEDIATE disconnects other users and rolls back
  their active transactions before the database is dropped.
- This script is intended for initial setup or development environments.

================================================================================
*/


-- STEP 0: Switch to the master database
-- master is the system database used to manage SQL Server databases.

USE master;
GO


-- STEP 1: Create the DataWarehouse database
-- Creates the database that will store the data warehouse objects.

CREATE DATABASE DataWarehouse;
GO


-- Switch to the newly created database.
USE DataWarehouse;
GO


-- STEP 2: Drop and recreate the DataWarehouse database
-- Use this section when you want to reset the database completely.
-- WARNING: Running this section deletes the existing database and all its data.

/*
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
    ALTER DATABASE DataWarehouse
    SET SINGLE_USER WITH ROLLBACK IMMEDIATE;

    DROP DATABASE DataWarehouse;
END
GO

CREATE DATABASE DataWarehouse;
GO
*/


-- Create the three layers of the data warehouse.
-- Bronze: Stores raw data.
-- Silver: Stores cleaned and transformed data.
-- Gold: Stores business-ready data for reporting and analytics.

CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO