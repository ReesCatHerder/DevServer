CREATE TABLE [BR].[Tempus_report_3_4] (
    [Filename]                     NVARCHAR (255) NULL,
    [schemaVersion]                NVARCHAR (50)  NULL,
    [order_accessionId]            NVARCHAR (255) NULL,
    [report_bioInfoPipeline]       NVARCHAR (255) NULL,
    [report_bioInfPipeline]        NVARCHAR (255) NULL,
    [report_modifiesReportId]      NVARCHAR (255) NULL,
    [report_notes]                 NVARCHAR (MAX) NULL,
    [report_reportId]              NVARCHAR (255) NULL,
    [report_signingPathologist]    NVARCHAR (255) NULL,
    [report_signoutDate]           NVARCHAR (255) NULL,
    [report_workflow_details]      NVARCHAR (MAX) NULL,
    [report_workflow_reportStatus] NVARCHAR (255) NULL,
    [report_workflow_reportType]   NVARCHAR (255) NULL,
    [ingested_at]                  DATETIME       NULL
);

