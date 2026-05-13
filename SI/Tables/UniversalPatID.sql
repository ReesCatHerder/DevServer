CREATE TABLE [SI].[UniversalPatID] (
    [PatientOracleID] VARCHAR (50)   NULL,
    [PatientTokenID]  VARCHAR (5000) NULL,
    [FIRSTNAME]       VARCHAR (255)  NULL,
    [LASTNAME]        VARCHAR (255)  NULL,
    [MIDDLENAME]      VARCHAR (255)  NULL,
    [DOB]             DATETIME       NULL,
    [GENDER]          VARCHAR (255)  NULL,
    [PatientKey]      VARCHAR (8000) NULL,
    [MRN]             VARCHAR (255)  NULL,
    [MDW_PatientKey]  VARCHAR (8000) NULL,
    [MDWPATKEY1]      VARCHAR (8000) NULL,
    [ETL_date]        DATETIME       NOT NULL,
    [Comments]        VARCHAR (8000) NULL
);

