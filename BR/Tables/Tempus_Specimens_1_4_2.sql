CREATE TABLE [BR].[Tempus_Specimens_1_4_2] (
    [Filename]                                  NVARCHAR (255) NULL,
    [order_accessionId]                         NVARCHAR (100) NULL,
    [Specimen_SLNo]                             INT            NULL,
    [specimens_notes]                           NVARCHAR (MAX) NULL,
    [specimens_sampleSite]                      NVARCHAR (255) NULL,
    [specimens_collectionDate]                  DATETIME       NULL,
    [specimens_sampleCategory]                  NVARCHAR (50)  NULL,
    [specimens_contentsReceivedLabel]           NVARCHAR (255) NULL,
    [specimens_receiptDate]                     DATETIME       NULL,
    [specimens_tempusSampleId]                  NVARCHAR (100) NULL,
    [specimens_sampleType]                      NVARCHAR (100) NULL,
    [specimens_institutionData_caseId]          NVARCHAR (255) NULL,
    [specimens_institutionData_blockId]         NVARCHAR (50)  NULL,
    [specimens_institutionData_tumorPercentage] FLOAT (53)     NULL
);

