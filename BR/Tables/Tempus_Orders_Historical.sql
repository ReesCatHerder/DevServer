CREATE TABLE [BR].[Tempus_Orders_Historical] (
    [order_accessionId]                     VARCHAR (50)  NULL,
    [schemaVersion]                         VARCHAR (MAX) NULL,
    [patient_lastName]                      VARCHAR (MAX) NULL,
    [lab_city]                              VARCHAR (MAX) NULL,
    [order_test_name]                       VARCHAR (MAX) NULL,
    [report_signoutDate]                    VARCHAR (MAX) NULL,
    [patient_diagnosis]                     VARCHAR (MAX) NULL,
    [lab_zip]                               VARCHAR (MAX) NULL,
    [metadata_manualEdits_editDate]         VARCHAR (MAX) NULL,
    [lab_state]                             VARCHAR (MAX) NULL,
    [report_workflow_details]               VARCHAR (MAX) NULL,
    [patient_dateOfBirth]                   VARCHAR (MAX) NULL,
    [report_bioInfPipeline]                 VARCHAR (MAX) NULL,
    [metadata_DISCLAIMER]                   VARCHAR (MAX) NULL,
    [lab_cliaNo]                            VARCHAR (MAX) NULL,
    [order_tempusOrderId]                   VARCHAR (MAX) NULL,
    [order_test_code]                       VARCHAR (MAX) NULL,
    [lab_labDirectorName]                   VARCHAR (MAX) NULL,
    [patient_emrId]                         VARCHAR (MAX) NULL,
    [metadata_copyright]                    VARCHAR (MAX) NULL,
    [patient_tempusId]                      VARCHAR (MAX) NULL,
    [patient_diagnosisDate]                 VARCHAR (MAX) NULL,
    [order_test_description]                VARCHAR (MAX) NULL,
    [order_physician]                       VARCHAR (MAX) NULL,
    [report_notes]                          VARCHAR (MAX) NULL,
    [patient_firstName]                     VARCHAR (MAX) NULL,
    [report_signingPathologist]             VARCHAR (MAX) NULL,
    [report_workflow_reportStatus]          VARCHAR (MAX) NULL,
    [lab_name]                              VARCHAR (MAX) NULL,
    [order_institution]                     VARCHAR (MAX) NULL,
    [lab_email]                             VARCHAR (MAX) NULL,
    [metadata_manualEdits_editorName]       VARCHAR (MAX) NULL,
    [lab_labDirectorTitle]                  VARCHAR (MAX) NULL,
    [patient_sex]                           VARCHAR (MAX) NULL,
    [results_tumorMutationalBurden]         VARCHAR (MAX) NULL,
    [report_reportId]                       VARCHAR (MAX) NULL,
    [results_tumorMutationBurdenPercentile] VARCHAR (MAX) NULL,
    [report_workflow_reportType]            VARCHAR (MAX) NULL,
    [lab_streetAddress]                     VARCHAR (MAX) NULL,
    [metadata_manualEdits_editDescription]  VARCHAR (MAX) NULL,
    [filename]                              VARCHAR (MAX) NULL,
    [ingested_at]                           DATETIME      NULL
);


GO
CREATE NONCLUSTERED INDEX [IX_TempusOrders_AccessionId]
    ON [BR].[Tempus_Orders_Historical]([order_accessionId] ASC)
    INCLUDE([filename], [report_workflow_reportStatus], [patient_firstName], [patient_lastName], [patient_emrId], [patient_dateOfBirth], [patient_sex], [patient_diagnosis], [order_test_name], [order_test_code], [order_physician], [order_institution], [schemaVersion], [ingested_at], [report_workflow_reportType]);

