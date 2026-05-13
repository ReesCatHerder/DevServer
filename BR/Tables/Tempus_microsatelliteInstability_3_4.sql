CREATE TABLE [BR].[Tempus_microsatelliteInstability_3_4] (
    [Filename]                                           NVARCHAR (255) NULL,
    [schemaVersion]                                      NVARCHAR (50)  NULL,
    [order_accessionId]                                  NVARCHAR (100) NULL,
    [loh_details]                                        NVARCHAR (MAX) NULL,
    [loh_percentageCohortSpecificGenomeWideLohThreshold] NVARCHAR (255) NULL,
    [loh_percentageGenomeWideLoh]                        NVARCHAR (255) NULL,
    [ltp]                                                NVARCHAR (MAX) NULL,
    [ltp_results_description]                            NVARCHAR (MAX) NULL,
    [ltp_results_header]                                 NVARCHAR (255) NULL,
    [microsatelliteInstability_notes]                    NVARCHAR (MAX) NULL,
    [microsatelliteInstability_status]                   NVARCHAR (255) NULL,
    [noCall]                                             NVARCHAR (255) NULL,
    [notes]                                              NVARCHAR (MAX) NULL,
    [rna]                                                NVARCHAR (MAX) NULL,
    [rna_notes]                                          NVARCHAR (MAX) NULL,
    [rnaExpression_details]                              NVARCHAR (MAX) NULL,
    [rnaExpression_details_hrdScore]                     NVARCHAR (255) NULL,
    [rnaExpression_details_threshold]                    NVARCHAR (255) NULL,
    [ingested_at]                                        DATETIME       NULL
);

