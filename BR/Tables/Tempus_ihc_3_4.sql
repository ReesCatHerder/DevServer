CREATE TABLE [BR].[Tempus_ihc_3_4] (
    [Filename]                       NVARCHAR (255) NULL,
    [schemaVersion]                  NVARCHAR (50)  NULL,
    [order_accessionId]              NVARCHAR (100) NULL,
    [ihc]                            NVARCHAR (MAX) NULL,
    [mmr]                            NVARCHAR (MAX) NULL,
    [mmr_protein]                    NVARCHAR (255) NULL,
    [mmr_result]                     NVARCHAR (255) NULL,
    [mmr_interpretation]             NVARCHAR (MAX) NULL,
    [pdl1]                           NVARCHAR (MAX) NULL,
    [pdl1_combinedPositiveScore]     NVARCHAR (255) NULL,
    [pdl1_percentImmuneCellStaining] NVARCHAR (255) NULL,
    [pdl1_percentTumorCellStaining]  NVARCHAR (255) NULL,
    [pdl1_result]                    NVARCHAR (255) NULL,
    [pdl1_tumorProportionScore]      NVARCHAR (255) NULL,
    [ingested_at]                    DATETIME       NULL
);

