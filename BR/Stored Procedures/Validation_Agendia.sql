/****** Script for SelectTopNRows command from SSMS  ******/
CREATE Proc [BR].[Validation_Agendia]
as

TRUNCATE TABLE MDW.[BR].[err_Agendia];

INSERT INTO MDW.[BR].[err_Agendia] 
(
        [Source Name], 
    [TRF Req ID], 
    [Order Name], 
    [Report Type], 
    [Collection Date], 
    [Created Date], 
    [Accessioned Date], 
    [Actual Report Date],
    [Patient Full Name], 
    [MRN], 
    [Date Of Birth], 
    [Gender], 
    [ICD-10 Code], 
    [Tests Ordered],
    [MP Result], 
    [MP Index (Numeric)], 
    [BP Result], 
    [BluePrint HER2 Index], 
    [BluePrint Luminal Index], 
    [BluePrint Basal Index],
    [Methodology], 
    [Location Comments], 
    [Sample Type], 
    [Surgical Pathology Block Number(s) ],
    [Ordering Physician NPI], 
    [Ordering Physician  Last Name], 
    [Ordering Physician  First Name], 
    [Ordering Physician  Middle Name],
    [Account  Account Name], 
    [Account  Billing Zip Postal Code],
    Exception_Code, 
    Exception_Column, 
    Exception_Description,
    created_date, 
     Exception_Status, 
     ResolvedDate

)
SELECT
    d.[Source Name], d.[TRF Req ID], d.[Order Name], d.[Report Type], d.[Collection Date], d.[Created Date], d.[Accessioned Date], d.[Actual Report Date],
    d.[Patient Full Name], d.MRN, d.[Date Of Birth], d.Gender, d.[ICD-10 Code], d.[Tests Ordered],
    d.[MP Result], d.[MP Index (Numeric)], d.[BP Result], d.[BluePrint HER2 Index], d.[BluePrint Luminal Index], d.[BluePrint Basal Index],
    d.Methodology, d.[Location Comments], d.[Sample Type], d.[Surgical Pathology Block Number(s) ],
    d.[Ordering Physician NPI], d.[Ordering Physician  Last Name], d.[Ordering Physician  First Name], d.[Ordering Physician  Middle Name],
     d.[Account  Account Name], d.[Account  Billing Zip Postal Code],
    v.Exception_Code, v.Exception_Column, v.Exception_Description,
    GETDATE(), '', '' 
FROM MDW.[BR].Agendia d
CROSS APPLY (
    -- SourceName
    SELECT 'MISSING_VALUE','Source Name','Source Name is missing or empty'
    WHERE d.[Source Name] IS NULL OR TRIM(d.[Source Name]) = ''

    UNION ALL
    -- TRFReqID numeric
    SELECT 'INVALID_VALUE','TRF Req ID','TRF Req ID is missing or not numeric'
    WHERE d.[TRF Req ID] IS NULL OR d.[TRF Req ID] NOT LIKE '[0-9]%'

    UNION ALL
    -- OrderName
    SELECT 'MISSING_VALUE','OrderName','Order Name is missing'
    WHERE d.[Order Name] IS NULL OR TRIM(d.[Order Name]) = ''

    UNION ALL
    -- ReportType
    SELECT 'MISSING_VALUE','ReportType','Report Type is missing'
    WHERE d.[Report Type] IS NULL OR TRIM(d.[Report Type]) = ''

    UNION ALL
    -- CollectionDate
    SELECT 'INVALID_DATE','CollectionDate','Collection Date missing or invalid'
    WHERE d.[Collection Date] IS NULL OR TRY_CONVERT(DATETIME, d.[Collection Date]) IS NULL OR d.[Collection Date] > GETDATE()

    UNION ALL
    -- PatientFullName
    SELECT 'MISSING_VALUE','PatientFullName','Patient Full Name is missing'
    WHERE d.[Patient Full Name] IS NULL OR TRIM(d.[Patient Full Name]) = ''

    UNION ALL
    -- Gender
    SELECT 'INVALID_VALUE','Gender','Gender must be Male or Female'
    WHERE d.Gender NOT IN ('Male','Female') OR d.Gender IS NULL

    UNION ALL
    -- ICD10Code
    SELECT 'INVALID_VALUE','ICD10Code','ICD-10 Code missing or invalid'
    WHERE d.[ICD-10 Code] IS NULL OR d.[ICD-10 Code] NOT LIKE '[A-Z]%[0-9]%'

    UNION ALL
    -- MPIndexNumeric
    SELECT 'INVALID_VALUE','MPIndexNumeric','MP Index must be numeric'
    WHERE d.[MP Index (Numeric)] IS NOT NULL AND TRY_CONVERT(NUMERIC(10,2), d.[MP Index (Numeric)]) IS NULL

    UNION ALL
    -- OrderingPhysicianNPI
    SELECT 'INVALID_VALUE','OrderingPhysicianNPI','NPI must be 10 digit numeric'
    WHERE d.[Ordering Physician NPI] IS NULL OR d.[Ordering Physician NPI] NOT LIKE '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'

    UNION ALL
    -- AccountBillingZipPostalCode
    SELECT 'INVALID_VALUE','AccountBillingZipPostalCode','Zip Code must be 5 digit numeric'
    WHERE d.[Account  Billing Zip Postal Code] IS NULL OR d.[Account  Billing Zip Postal Code] NOT LIKE '[0-9][0-9][0-9][0-9][0-9]'
) v(Exception_Code, Exception_Column, Exception_Description)
WHERE v.Exception_Code IS NOT NULL;
