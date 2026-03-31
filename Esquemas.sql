USE	AdventureWorks2022;
GO

IF NOT EXISTS (
    SELECT 1 FROM sys.schemas WHERE name = 'analytics'
)
BEGIN
    EXEC('CREATE SCHEMA analytics AUTHORIZATION dbo');
END
GO
