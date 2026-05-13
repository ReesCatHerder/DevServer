
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [BR].[Validation_Tempus]

AS
delete from MDW.BR.err_Tempus
where schemaVersion='v2.0.0'

INSERT INTO MDW.BR.err_Tempus (
      order_accessionId
    , schemaVersion
    , patient_lastName
    , lab_city
    , order_test_name
    , report_signoutDate
    , patient_diagnosis
    , lab_zip
    , metadata_manualEdits_editDate
    , lab_state
    , report_workflow_details
    , patient_dateOfBirth
    , report_bioInfPipeline
    , metadata_DISCLAIMER
    , lab_cliaNo
    , order_tempusOrderId
    , order_test_code
    , lab_labDirectorName
    , patient_emrId
    , metadata_copyright
    , patient_tempusId
    , patient_diagnosisDate
    , order_test_description
    , order_physician
    , report_notes
    , patient_firstName
    , report_signingPathologist
    , report_workflow_reportStatus
    , lab_name
    , order_institution
    , lab_email
    , metadata_manualEdits_editorName
    , lab_labDirectorTitle
    , patient_sex
    , results_tumorMutationalBurden
    , report_reportId
    , results_tumorMutationBurdenPercentile
    , report_workflow_reportType
    , lab_streetAddress
    , metadata_manualEdits_editDescription
    , filename
    , ingested_at
    , Error_Description
    , LoadDate
)
SELECT
      t.order_accessionId
    , t.schemaVersion
    , t.patient_lastName
    , t.lab_city
    , t.order_test_name
    , t.report_signoutDate
    , t.patient_diagnosis
    , t.lab_zip
    , t.metadata_manualEdits_editDate
    , t.lab_state
    , t.report_workflow_details
    , t.patient_dateOfBirth
    , t.report_bioInfPipeline
    , t.metadata_DISCLAIMER
    , t.lab_cliaNo
    , t.order_tempusOrderId
    , t.order_test_code
    , t.lab_labDirectorName
    , t.patient_emrId
    , t.metadata_copyright
    , t.patient_tempusId
    , t.patient_diagnosisDate
    , t.order_test_description
    , t.order_physician
    , t.report_notes
    , t.patient_firstName
    , t.report_signingPathologist
    , t.report_workflow_reportStatus
    , t.lab_name
    , t.order_institution
    , t.lab_email
    , t.metadata_manualEdits_editorName
    , t.lab_labDirectorTitle
    , t.patient_sex
    , t.results_tumorMutationalBurden
    , t.report_reportId
    , t.results_tumorMutationBurdenPercentile
    , t.report_workflow_reportType
    , t.lab_streetAddress
    , t.metadata_manualEdits_editDescription
    , t.filename
    , t.ingested_at
    , err.Error_Description
    , GETDATE()LoadDate--INTO MDW.BR.err_Tempus
FROM MDW.BR.Tempus_Orders_2_0 t
CROSS APPLY (
    SELECT STRING_AGG(errorText, '; ') AS Error_Description
    FROM (
        SELECT CASE WHEN t.order_accessionId IS NULL OR LTRIM(RTRIM(t.order_accessionId)) = '' 
                    THEN 'Missing order_accessionId' END
        UNION ALL SELECT CASE WHEN t.schemaVersion IS NULL OR LTRIM(RTRIM(t.schemaVersion)) = '' 
                    THEN 'Missing schemaVersion' END
        UNION ALL SELECT CASE WHEN t.patient_lastName IS NULL OR LTRIM(RTRIM(t.patient_lastName)) = '' 
                    THEN 'Missing patient_lastName' END
        UNION ALL SELECT CASE WHEN t.patient_dateOfBirth IS NULL 
                    THEN 'Missing patient_dateOfBirth' END
        UNION ALL SELECT CASE WHEN t.patient_sex IS NULL OR LTRIM(RTRIM(t.patient_sex)) = '' 
                    THEN 'Missing patient_sex' END
        UNION ALL SELECT CASE WHEN t.report_reportId IS NULL OR LTRIM(RTRIM(t.report_reportId)) = '' 
                    THEN 'Missing report_reportId' END
        UNION ALL SELECT CASE WHEN t.report_signoutDate IS NULL 
                    THEN 'Missing report_signoutDate' END
        UNION ALL SELECT CASE WHEN t.filename IS NULL OR LTRIM(RTRIM(t.filename)) = '' 
                    THEN 'Missing filename' END
        UNION ALL SELECT CASE WHEN t.ingested_at IS NULL 
                    THEN 'Missing ingested_at' END
    ) errors(errorText)
    WHERE errorText IS NOT NULL
) err
WHERE err.Error_Description IS NOT NULL;
