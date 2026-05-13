CREATE TABLE [SI].[PatID_Exceptions] (
    [PatientFirstName]   VARCHAR (8000) NULL,
    [PatientLastName]    VARCHAR (8000) NULL,
    [PatientMiddleName]  VARCHAR (8000) NULL,
    [DOB]                DATE           NULL,
    [MRN]                VARCHAR (8000) NULL,
    [Lab_Demography_key] VARCHAR (8000) NULL,
    [ReferenceLab]       VARCHAR (8000) NOT NULL
);

