CREATE TABLE [BR].[Tempus_ihcFindings_Historical] (
    [Filename]                  VARCHAR (MAX) NULL,
    [order_accessionId]         VARCHAR (50)  NULL,
    [antigen_name]              VARCHAR (MAX) NULL,
    [antigen_pdl1clone]         VARCHAR (MAX) NULL,
    [mmr_interpretation]        VARCHAR (MAX) NULL,
    [mmr_protein]               VARCHAR (MAX) NULL,
    [mmr_result]                VARCHAR (MAX) NULL,
    [interpretation]            VARCHAR (MAX) NULL,
    [combinedPositiveScore]     VARCHAR (MAX) NULL,
    [percentImmuneCellStaining] VARCHAR (MAX) NULL,
    [percentTumorCellStaining]  VARCHAR (MAX) NULL,
    [tumorProportionScore]      VARCHAR (MAX) NULL,
    [ingested_at]               DATETIME      NULL,
    [schemaVersion]             VARCHAR (MAX) NULL
);


GO
CREATE NONCLUSTERED INDEX [IX_TempusIHC_AccessionId]
    ON [BR].[Tempus_ihcFindings_Historical]([order_accessionId] ASC)
    INCLUDE([combinedPositiveScore], [tumorProportionScore], [percentImmuneCellStaining], [percentTumorCellStaining]);

