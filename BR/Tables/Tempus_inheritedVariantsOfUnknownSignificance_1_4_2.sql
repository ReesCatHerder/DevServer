CREATE TABLE [BR].[Tempus_inheritedVariantsOfUnknownSignificance_1_4_2] (
    [Filename]             NVARCHAR (255) NULL,
    [order_accessionId]    NVARCHAR (100) NULL,
    [alt]                  NVARCHAR (50)  NULL,
    [chromosome]           NVARCHAR (20)  NULL,
    [variantDescription]   NVARCHAR (MAX) NULL,
    [HGVS_pFull]           NVARCHAR (255) NULL,
    [ref]                  NVARCHAR (50)  NULL,
    [HGVS_p]               NVARCHAR (255) NULL,
    [disease]              NVARCHAR (255) NULL,
    [gene]                 NVARCHAR (100) NULL,
    [geneDescription]      NVARCHAR (MAX) NULL,
    [HGVS_c]               NVARCHAR (255) NULL,
    [pos]                  NVARCHAR (50)  NULL,
    [clinicalSignificance] NVARCHAR (100) NULL,
    [note]                 NVARCHAR (MAX) NULL,
    [entrezId]             NVARCHAR (50)  NULL,
    [hgncId]               NVARCHAR (50)  NULL,
    [mutationEffect]       NVARCHAR (255) NULL,
    [transcript]           NVARCHAR (255) NULL,
    [display]              NVARCHAR (255) NULL
);

