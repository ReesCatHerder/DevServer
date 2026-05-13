CREATE TABLE [BR].[Tempus_hlaTyping_3_4] (
    [Filename]                   NVARCHAR (255) NULL,
    [schemaVersion]              NVARCHAR (50)  NULL,
    [order_accessionId]          NVARCHAR (100) NULL,
    [hlaTyping]                  NVARCHAR (MAX) NULL,
    [ambiguousAllelesDisclaimer] NVARCHAR (MAX) NULL,
    [allele1]                    NVARCHAR (255) NULL,
    [allele1AmbiguousAlleles]    NVARCHAR (MAX) NULL,
    [allele2]                    NVARCHAR (255) NULL,
    [allele2AmbiguousAlleles]    NVARCHAR (MAX) NULL,
    [gene]                       NVARCHAR (255) NULL,
    [sourceSampleType]           NVARCHAR (255) NULL,
    [tumorOnlyFootNote]          NVARCHAR (MAX) NULL,
    [hrdAnalysisType]            NVARCHAR (255) NULL,
    [ingested_at]                DATETIME       NULL
);

