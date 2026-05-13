CREATE TABLE [BR].[Tempus_Order_3_4_Backup] (
    [Filename]                   NVARCHAR (255) NULL,
    [schemaVersion]              NVARCHAR (50)  NULL,
    [order_accessionId]          NVARCHAR (255) NULL,
    [order_institution]          NVARCHAR (255) NULL,
    [order_physician]            NVARCHAR (255) NULL,
    [order_tempusOrderId]        NVARCHAR (255) NULL,
    [order_test_code]            NVARCHAR (255) NULL,
    [order_test_description]     NVARCHAR (MAX) NULL,
    [order_test_name]            NVARCHAR (255) NULL,
    [order_test_referenceGenome] NVARCHAR (255) NULL,
    [patient_dateOfBirth]        NVARCHAR (50)  NULL,
    [patient_diagnosis]          NVARCHAR (255) NULL,
    [patient_diagnosisDate]      NVARCHAR (50)  NULL,
    [patient_emrId]              NVARCHAR (255) NULL,
    [patient_firstName]          NVARCHAR (255) NULL,
    [patient_lastName]           NVARCHAR (255) NULL,
    [patient_sex]                NVARCHAR (50)  NULL,
    [patient_tempusId]           NVARCHAR (255) NULL,
    [ingested_at]                DATETIME       NULL
);

