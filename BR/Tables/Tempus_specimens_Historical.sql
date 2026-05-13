CREATE TABLE [BR].[Tempus_specimens_Historical] (
    [Filename]                                 VARCHAR (MAX) NULL,
    [order_accessionId]                        VARCHAR (50)  NULL,
    [schemaVersion]                            VARCHAR (MAX) NULL,
    [ingested_at]                              DATETIME      NULL,
    [specimen_sampleSite]                      VARCHAR (MAX) NULL,
    [specimen_institutionData_blockId]         VARCHAR (MAX) NULL,
    [specimen_contentsReceivedLabel]           VARCHAR (MAX) NULL,
    [specimen_sampleCategory]                  VARCHAR (MAX) NULL,
    [specimen_receiptDate]                     VARCHAR (MAX) NULL,
    [specimen_collectionDate]                  VARCHAR (MAX) NULL,
    [specimen_notes]                           VARCHAR (MAX) NULL,
    [specimen_institutionData_caseId]          VARCHAR (MAX) NULL,
    [specimen_institutionData_tumorPercentage] VARCHAR (MAX) NULL,
    [specimen_sampleType]                      VARCHAR (MAX) NULL,
    [specimen_tempusSampleId]                  VARCHAR (MAX) NULL
);


GO
CREATE NONCLUSTERED INDEX [IX_TempusSpecimens_AccessionId]
    ON [BR].[Tempus_specimens_Historical]([order_accessionId] ASC)
    INCLUDE([specimen_receiptDate], [specimen_collectionDate], [specimen_sampleCategory], [specimen_sampleSite], [specimen_institutionData_blockId]);

