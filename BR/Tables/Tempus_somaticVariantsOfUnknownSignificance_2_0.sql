CREATE TABLE [BR].[Tempus_somaticVariantsOfUnknownSignificance_2_0] (
    [Filename]             VARCHAR (255) NULL,
    [order_accessionId]    VARCHAR (255) NULL,
    [schemaVersion]        VARCHAR (255) NULL,
    [ingested_at]          DATETIME      NULL,
    [entrezId]             VARCHAR (255) NULL,
    [gene]                 VARCHAR (255) NULL,
    [hgncId]               VARCHAR (255) NULL,
    [display]              VARCHAR (255) NULL,
    [geneDescription]      VARCHAR (MAX) NULL,
    [variantType]          VARCHAR (255) NULL,
    [variantDescription]   VARCHAR (MAX) NULL,
    [transcript]           VARCHAR (255) NULL,
    [mutationEffect]       VARCHAR (MAX) NULL,
    [nucleotideAlteration] VARCHAR (255) NULL,
    [referenceGenome]      VARCHAR (255) NULL,
    [allelicFraction]      VARCHAR (255) NULL,
    [HGVS.c]               VARCHAR (255) NULL,
    [HGVS.p]               VARCHAR (255) NULL,
    [HGVS.pFull]           VARCHAR (MAX) NULL
);

