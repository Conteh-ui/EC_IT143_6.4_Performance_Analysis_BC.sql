/*****************************************************************************************************************
NAME:    EC_IT143_6.4_Performance_Analysis_bc.sql
PURPOSE: Demonstrate performance analysis using execution plans and missing index recommendations

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     08/06/2025   Baimba Conteh  Created script for performance analysis.

RUNTIME: 
<Add after execution: e.g., 00:00:00.015>

NOTES: 
This script shows how to use execution plans, missing index recommendations, and indexing to improve query performance.
 
******************************************************************************************************************/

-- Step 1: Query Person table with unindexed WHERE clause
USE AdventureWorks2019;
GO

-- Turn on Actual Execution Plan (Ctrl+M)
SELECT *
FROM Person.Person
WHERE LastName = 'Adams';

-- Step 2: Create the recommended index
CREATE NONCLUSTERED INDEX IX_Person_LastName
ON Person.Person (LastName);

-- Step 3: Re-run the query to see performance improvement
SELECT *
FROM Person.Person
WHERE LastName = 'Adams';

-- Step 4: Clean up (optional)
-- DROP INDEX IX_Person_LastName ON Person.Person;