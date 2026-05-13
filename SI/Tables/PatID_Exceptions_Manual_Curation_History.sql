CREATE TABLE [SI].[PatID_Exceptions_Manual_Curation_History] (
    [PatientFirstName]    VARCHAR (8000) NULL,
    [PatientLastName]     VARCHAR (8000) NULL,
    [PatientMiddleName]   VARCHAR (8000) NULL,
    [DOB]                 VARCHAR (8000) NULL,
    [MRN]                 VARCHAR (8000) NULL,
    [Lab_Demography_key]  VARCHAR (8000) NULL,
    [ReferenceLab]        VARCHAR (8000) NULL,
    [PRIMARYID]           VARCHAR (8000) NULL,
    [IKM_FullName]        VARCHAR (8000) NULL,
    [FIRSTNAME]           VARCHAR (8000) NULL,
    [MIDDLENAME]          VARCHAR (8000) NULL,
    [LASTNAME]            VARCHAR (8000) NULL,
    [DOB1]                VARCHAR (8000) NULL,
    [PREVIOUSNAME]        VARCHAR (8000) NULL,
    [MARITALSTATUS]       VARCHAR (8000) NULL,
    [IKM Patient matched] VARCHAR (8000) NULL,
    [Comments]            VARCHAR (8000) NULL,
    [ETL_date]            DATETIME       NOT NULL
);

