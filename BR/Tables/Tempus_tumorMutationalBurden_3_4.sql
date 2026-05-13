CREATE TABLE [BR].[Tempus_tumorMutationalBurden_3_4] (
    [Filename]                     NVARCHAR (255) NULL,
    [schemaVersion]                NVARCHAR (50)  NULL,
    [order_accessionId]            NVARCHAR (100) NULL,
    [tumorMutationalBurden]        NVARCHAR (MAX) NULL,
    [tumorMutationalBurden_code]   NVARCHAR (255) NULL,
    [interpretation_code]          NVARCHAR (255) NULL,
    [interpretation_disclaimer]    NVARCHAR (MAX) NULL,
    [interpretation_system]        NVARCHAR (255) NULL,
    [interpretation_value_code]    NVARCHAR (255) NULL,
    [interpretation_value_display] NVARCHAR (255) NULL,
    [interpretation_value_system]  NVARCHAR (255) NULL,
    [percentile]                   NVARCHAR (255) NULL,
    [data_value]                   NVARCHAR (255) NULL,
    [notes]                        NVARCHAR (MAX) NULL,
    [tumorMutationalBurden_system] NVARCHAR (255) NULL,
    [ingested_at]                  DATETIME       NULL
);

