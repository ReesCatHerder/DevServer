CREATE TABLE [BR].[Tempus_somaticVariantsOfUnknownSignificance_3_4] (
    [Filename]             NVARCHAR (255) NULL,
    [schemaVersion]        NVARCHAR (50)  NULL,
    [order_accessionId]    NVARCHAR (100) NULL,
    [HGVS_p]               NVARCHAR (255) NULL,
    [HGVS_c]               NVARCHAR (255) NULL,
    [transcript]           NVARCHAR (255) NULL,
    [gene]                 NVARCHAR (255) NULL,
    [geneDescription]      NVARCHAR (MAX) NULL,
    [HGVS_pFull]           NVARCHAR (255) NULL,
    [display]              NVARCHAR (255) NULL,
    [allelicFraction]      NVARCHAR (255) NULL,
    [mutationEffect]       NVARCHAR (MAX) NULL,
    [entrezId]             NVARCHAR (255) NULL,
    [hgncId]               NVARCHAR (255) NULL,
    [variantType]          NVARCHAR (255) NULL,
    [nucleotideAlteration] NVARCHAR (255) NULL,
    [variantDescription]   NVARCHAR (MAX) NULL,
    [ingested_at]          DATETIME       NULL
);

