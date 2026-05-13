CREATE TABLE [dbo].[MDW_Patient] (
    [Patient_MDWID]     VARCHAR (50)  NOT NULL,
    [Patien_OptimID]    VARCHAR (100) NULL,
    [PatientFullName]   VARCHAR (250) NULL,
    [PatientLastName]   VARCHAR (250) NULL,
    [PatientFirstName]  VARCHAR (250) NULL,
    [PatientMiddleName] VARCHAR (250) NULL,
    [PatientGender]     VARCHAR (50)  NULL,
    [DateOfBirth]       DATE          NULL,
    [DateOfDeath]       DATE          NULL,
    [DateOfHospice]     DATE          NULL,
    [MRN]               VARCHAR (50)  NULL,
    [IKM_PatientID]     VARCHAR (50)  NULL,
    [Status]            VARCHAR (50)  NULL
);


GO
CREATE NONCLUSTERED INDEX [IX_MDW_patient_MRN]
    ON [dbo].[MDW_Patient]([MRN] ASC);

