CREATE DATABASE EcommerceDataAnalysis

USE EcommerceDataAnalysis;


SELECT COUNT(*) FROM dbo.[DATA 1];
SELECT COUNT(*) FROM dbo.[DATA 2];


select Invoice, StockCode, Description, Quantity,

coalesce(
          TRY_CONVERT(datetime2, InvoiceDate, 120),
          TRY_CONVERT(datetime2, InvoiceDate, 105)
          ) as InvoiceDate,

TRY_CONVERT(decimal(10,2), Price) as Price,
Customer_ID, Country, '1' AS SourceSheet
INTO dbo.RetailCombined
FROM dbo.[DATA 1]

UNION ALL

select Invoice, StockCode, Description, Quantity,

coalesce(
          TRY_CONVERT(datetime2, InvoiceDate, 120),
          TRY_CONVERT(datetime2, InvoiceDate, 105)
          ) as InvoiceDate,

TRY_CONVERT(decimal(10,2), Price) as Price,
Customer_ID, Country, '2' AS SourceSheet
FROM dbo.[DATA 2];