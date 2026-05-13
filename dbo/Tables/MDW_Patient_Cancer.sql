CREATE TABLE [dbo].[MDW_Patient_Cancer] (
    [MDW_PatientID]       VARCHAR (50)  NOT NULL,
    [Cancer_Name]         VARCHAR (250) NULL,
    [Cancer_Type]         VARCHAR (100) NULL,
    [Diagnosis_Date]      DATE          NULL,
    [Current_Stage]       VARCHAR (250) NULL,
    [Current_Stage_Start] DATE          NULL,
    [Previous_Stage]      VARCHAR (250) NULL,
    [Reason_for_Change]   VARCHAR (250) NULL,
    [Last_Visit_Date]     DATE          NULL,
    [Active]              VARCHAR (1)   NULL
);

