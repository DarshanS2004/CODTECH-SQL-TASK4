-- Create Database
CREATE DATABASE BackupRecoveryDB;
GO

USE BackupRecoveryDB;
GO

-- Create Table
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Department VARCHAR(50),
    CGPA DECIMAL(3,2)
);
GO

-- Insert Data
INSERT INTO Students VALUES
(1, 'Darshan', 'Data Science', 8.9),
(2, 'Rahul', 'Computer Science', 8.5),
(3, 'Sneha', 'AI & ML', 9.1),
(4, 'Anjali', 'Cyber Security', 8.7);
GO

-- Verify Data
SELECT * FROM Students;
GO

-- Create Backup Folder

-- Backup Database
BACKUP DATABASE BackupRecoveryDB
TO DISK = 'C:\SQLBackup\BackupRecoveryDB.bak'
WITH FORMAT,
MEDIANAME = 'SQLServerBackups',
NAME = 'Full Backup of BackupRecoveryDB';
GO

-- Simulate Database Failure
DELETE FROM Students;
GO

-- Verify Data Deleted
SELECT * FROM Students;
GO

-- Restore Database
USE master;
GO

-- Restore Query
RESTORE DATABASE BackupRecoveryDB
FROM DISK = 'C:\SQLBackup\BackupRecoveryDB.bak'
WITH REPLACE;
GO

-- Verify Restored Data
USE BackupRecoveryDB;
GO

SELECT * FROM Students;
GO

-- Additional Recovery Validation
SELECT COUNT(*) AS TotalStudents
FROM Students;
GO