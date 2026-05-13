CREATE TABLE [BR].[Tempus_ips_3_4] (
    [Filename]                               NVARCHAR (255) NULL,
    [schemaVersion]                          NVARCHAR (50)  NULL,
    [order_accessionId]                      NVARCHAR (100) NULL,
    [ips]                                    NVARCHAR (MAX) NULL,
    [detailedInterpretation_description]     NVARCHAR (MAX) NULL,
    [detailedInterpretation_header]          NVARCHAR (255) NULL,
    [detailedInterpretation_listCancerTypes] NVARCHAR (MAX) NULL,
    [interpretation_description]             NVARCHAR (MAX) NULL,
    [interpretation_header]                  NVARCHAR (255) NULL,
    [results_call]                           NVARCHAR (255) NULL,
    [results_description]                    NVARCHAR (MAX) NULL,
    [results_header]                         NVARCHAR (255) NULL,
    [results_leftThreshold]                  NVARCHAR (255) NULL,
    [results_rightThreshold]                 NVARCHAR (255) NULL,
    [results_score]                          NVARCHAR (255) NULL,
    [ingested_at]                            DATETIME       NULL
);

