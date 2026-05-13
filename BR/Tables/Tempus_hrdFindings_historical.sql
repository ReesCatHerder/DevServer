CREATE TABLE [BR].[Tempus_hrdFindings_historical] (
    [Filename]                                       VARCHAR (MAX) NULL,
    [order_accessionId]                              VARCHAR (50)  NULL,
    [schemaVersion]                                  VARCHAR (MAX) NULL,
    [BRCADoubleHit]                                  VARCHAR (MAX) NULL,
    [hrdScore]                                       VARCHAR (MAX) NULL,
    [hrdAnalysisType]                                VARCHAR (MAX) NULL,
    [percentageGenomeWideLoh]                        VARCHAR (MAX) NULL,
    [threshold]                                      VARCHAR (MAX) NULL,
    [hrdResult]                                      VARCHAR (MAX) NULL,
    [percentageCohortSpecificGenomeWideLohThreshold] VARCHAR (MAX) NULL,
    [cohortSpecificGenomeWideLohThreshold]           VARCHAR (MAX) NULL,
    [genomeWideLoh]                                  VARCHAR (MAX) NULL,
    [ingested_at]                                    DATETIME      NULL
);


GO
CREATE NONCLUSTERED INDEX [IX_TempusHRD_AccessionId]
    ON [BR].[Tempus_hrdFindings_historical]([order_accessionId] ASC)
    INCLUDE([hrdScore], [percentageGenomeWideLoh]);

