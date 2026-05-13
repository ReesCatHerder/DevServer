CREATE TABLE [BR].[Tempus_clinicalTrials_2_0] (
    [Filename]              NVARCHAR (255) NOT NULL,
    [order_accessionId]     NVARCHAR (100) NOT NULL,
    [schemaVersion]         NVARCHAR (50)  NULL,
    [clinicalTrial_title]   NVARCHAR (MAX) NULL,
    [clinicalTrial_matches] NVARCHAR (MAX) NULL,
    [clinicalTrial_nctId]   NVARCHAR (50)  NULL,
    [clinicalTrial_phase]   NVARCHAR (100) NULL,
    [ingested_at]           DATETIME       DEFAULT (getutcdate()) NULL
);

