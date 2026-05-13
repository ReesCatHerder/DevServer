CREATE TABLE [BR].[Tempus_pertinentNegatives_3_4] (
    [Filename]                             NVARCHAR (255) NULL,
    [schemaVersion]                        NVARCHAR (50)  NULL,
    [order_accessionId]                    NVARCHAR (255) NULL,
    [pertinentNegatives_notes]             NVARCHAR (MAX) NULL,
    [pertinentNegatives_variants_entrezId] NVARCHAR (255) NULL,
    [pertinentNegatives_variants_gene]     NVARCHAR (255) NULL,
    [pertinentNegatives_variants_hgncId]   NVARCHAR (255) NULL,
    [pertinentNegatives_variants_symbol]   NVARCHAR (255) NULL,
    [ingested_at]                          DATETIME       NULL
);

