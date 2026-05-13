CREATE TABLE [BR].[Tempus_somaticVariantsOfUnknownSignificance_Historical] (
    [Filename]             VARCHAR (MAX) NULL,
    [order_accessionId]    VARCHAR (MAX) NULL,
    [schemaVersion]        VARCHAR (MAX) NULL,
    [ingested_at]          DATETIME      NULL,
    [entrezId]             VARCHAR (MAX) NULL,
    [gene]                 VARCHAR (MAX) NULL,
    [hgncId]               VARCHAR (MAX) NULL,
    [display]              VARCHAR (MAX) NULL,
    [geneDescription]      VARCHAR (MAX) NULL,
    [variantType]          VARCHAR (MAX) NULL,
    [variantDescription]   VARCHAR (MAX) NULL,
    [transcript]           VARCHAR (MAX) NULL,
    [mutationEffect]       VARCHAR (MAX) NULL,
    [nucleotideAlteration] VARCHAR (MAX) NULL,
    [referenceGenome]      VARCHAR (MAX) NULL,
    [allelicFraction]      VARCHAR (MAX) NULL,
    [coverage]             VARCHAR (MAX) NULL,
    [HGVS.c]               VARCHAR (MAX) NULL,
    [HGVS.p]               VARCHAR (MAX) NULL,
    [HGVS.pFull]           VARCHAR (MAX) NULL
);

