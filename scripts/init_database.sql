*/
  
USE master;
GO

  -- Drop and recreate the 'DataWareHouse' database
IF EXISTS(SELECT 1 FROM sys.databases WHERE name = 'DataWareHouse')
BEGIN
  ALTER DATABASE DataWareHouse SET SUNGLE_USER WITH ROLLBACK IMMEDIATE;
  DROP DATABASE DataWareHouse;
End;
GO

--Create the 'DataWareHouse' database
CREATE DATABASE DataWareHouse;
GO

USE DataWareHouse;
GO

--Create Schemas
CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO
