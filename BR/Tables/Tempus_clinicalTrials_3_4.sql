CREATE TABLE [BR].[Tempus_clinicalTrials_3_4] (
    [Filename]             NVARCHAR (255) NULL,
    [schemaVersion]        NVARCHAR (50)  NULL,
    [order_accessionId]    NVARCHAR (100) NULL,
    [facility_city]        NVARCHAR (255) NULL,
    [facility_state]       NVARCHAR (255) NULL,
    [distanceUnit]         NVARCHAR (50)  NULL,
    [distanceValue]        NVARCHAR (50)  NULL,
    [matches_msi]          NVARCHAR (MAX) NULL,
    [matches_tmb]          NVARCHAR (MAX) NULL,
    [matches_variants]     NVARCHAR (MAX) NULL,
    [nctId]                NVARCHAR (50)  NULL,
    [nctUrl]               NVARCHAR (500) NULL,
    [phase]                NVARCHAR (100) NULL,
    [title]                NVARCHAR (MAX) NULL,
    [clinicalTrials_notes] NVARCHAR (MAX) NULL,
    [ingested_at]          DATETIME       NULL
);

