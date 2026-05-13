CREATE TABLE [BR].[err_MDW_Patid_Table] (
    [Patient_MDWID]         INT            NULL,
    [MDW_PatientFullName]   VARCHAR (8000) NOT NULL,
    [MDW_PatientFirstName]  VARCHAR (8000) NULL,
    [IKM_Firstname]         VARCHAR (500)  NULL,
    [MDW_PatientLastName]   VARCHAR (8000) NULL,
    [IKM_lastname]          VARCHAR (500)  NULL,
    [MDW_PatientMiddleName] VARCHAR (8000) NULL,
    [IKM_MiddleName]        VARCHAR (500)  NULL,
    [MDW_dob]               DATE           NULL,
    [IKM_DOB]               DATE           NULL,
    [MDW_MRN]               VARCHAR (8000) NULL,
    [IKM_MRN]               VARCHAR (50)   NULL,
    [Lab_Demography_key]    VARCHAR (8000) NULL,
    [Match_rule]            VARCHAR (500)  NULL,
    [Numberofmatches]       INT            NULL,
    [MDW_PatientKey]        VARCHAR (MAX)  NULL,
    [MDW_Source]            VARCHAR (16)   NOT NULL
);

