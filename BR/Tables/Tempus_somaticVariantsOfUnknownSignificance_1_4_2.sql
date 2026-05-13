CREATE TABLE [BR].[Tempus_somaticVariantsOfUnknownSignificance_1_4_2] (
    [Filename]             VARCHAR (255)  NULL,
    [order_accessionId]    VARCHAR (100)  NULL,
    [hgncId]               INT            NULL,
    [HGVS_p]               VARCHAR (255)  NULL,
    [mutationEffect]       VARCHAR (255)  NULL,
    [nucleotideAlteration] VARCHAR (MAX)  NULL,
    [allelicFraction]      FLOAT (53)     NULL,
    [geneDescription]      VARCHAR (1000) NULL,
    [display]              VARCHAR (500)  NULL,
    [transcript]           VARCHAR (255)  NULL,
    [HGVS_pFull_nested]    VARCHAR (255)  NULL,
    [HGVS_c_nested]        VARCHAR (255)  NULL,
    [variantDescription]   VARCHAR (MAX)  NULL,
    [gene]                 VARCHAR (100)  NULL,
    [entrezId]             INT            NULL,
    [HGVS_c]               VARCHAR (255)  NULL,
    [HGVS_p_nested]        VARCHAR (255)  NULL,
    [HGVS_pFull]           VARCHAR (255)  NULL,
    [variantType]          VARCHAR (100)  NULL
);

