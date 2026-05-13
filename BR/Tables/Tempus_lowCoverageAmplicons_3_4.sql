CREATE TABLE [BR].[Tempus_lowCoverageAmplicons_3_4] (
    [ID]                INT            IDENTITY (1, 1) NOT NULL,
    [Filename]          NVARCHAR (255) NULL,
    [schemaVersion]     NVARCHAR (50)  NULL,
    [order_accessionId] NVARCHAR (100) NULL,
    [notes]             NVARCHAR (MAX) NULL,
    [entrezId]          NVARCHAR (100) NULL,
    [gene]              NVARCHAR (255) NULL,
    [hgncId]            NVARCHAR (100) NULL,
    [symbol]            NVARCHAR (255) NULL,
    [amplicon]          NVARCHAR (255) NULL,
    [display]           NVARCHAR (255) NULL,
    [ingested_at]       DATETIME       NULL,
    PRIMARY KEY CLUSTERED ([ID] ASC)
);

