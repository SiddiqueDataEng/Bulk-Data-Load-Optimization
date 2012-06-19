/*
 * Bulk Data Load Optimization
 * Project #86 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: SSIS, T-SQL
 * Created: 2014
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'BulkLoadETL')
BEGIN
    ALTER DATABASE BulkLoadETL SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE BulkLoadETL;
END
GO

CREATE DATABASE BulkLoadETL
ON PRIMARY
(
    NAME = 'BulkLoadETL_Data',
    FILENAME = 'C:\SQLData\BulkLoadETL_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'BulkLoadETL_Log',
    FILENAME = 'C:\SQLData\BulkLoadETL_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE BulkLoadETL SET RECOVERY SIMPLE;
ALTER DATABASE BulkLoadETL SET AUTO_UPDATE_STATISTICS ON;
GO

USE BulkLoadETL;
GO

PRINT 'Database BulkLoadETL created successfully';
PRINT 'Project: Bulk Data Load Optimization';
PRINT 'Description: Bulk load performance improvement';
GO
