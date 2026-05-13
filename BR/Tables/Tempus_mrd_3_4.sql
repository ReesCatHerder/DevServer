CREATE TABLE [BR].[Tempus_mrd_3_4] (
    [Filename]                                                 NVARCHAR (255) NULL,
    [schemaVersion]                                            NVARCHAR (50)  NULL,
    [order_accessionId]                                        NVARCHAR (100) NULL,
    [mrd]                                                      NVARCHAR (MAX) NULL,
    [mrd_minimalResidualDisease_code]                          NVARCHAR (255) NULL,
    [mrd_minimalResidualDisease_description]                   NVARCHAR (MAX) NULL,
    [mrd_minimalResidualDisease_interpretation_code]           NVARCHAR (255) NULL,
    [mrd_minimalResidualDisease_interpretation_result_code]    NVARCHAR (255) NULL,
    [mrd_minimalResidualDisease_interpretation_result_display] NVARCHAR (255) NULL,
    [mrd_minimalResidualDisease_interpretation_result_system]  NVARCHAR (255) NULL,
    [mrd_minimalResidualDisease_interpretation_system]         NVARCHAR (255) NULL,
    [mrd_minimalResidualDisease_system]                        NVARCHAR (255) NULL,
    [mrd_resultTimeline_result_code]                           NVARCHAR (255) NULL,
    [mrd_resultTimeline_result_display]                        NVARCHAR (255) NULL,
    [mrd_resultTimeline_result_system]                         NVARCHAR (255) NULL,
    [mrd_resultTimeline_sampleCollectionDate]                  NVARCHAR (255) NULL,
    [ingested_at]                                              DATETIME       NULL
);

