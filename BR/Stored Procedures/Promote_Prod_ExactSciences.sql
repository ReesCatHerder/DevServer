



CREATE proc [BR].[Promote_Prod_ExactSciences]
as
Begin

set nocount on;

INSERT INTO MDW.SI.ExactSciences_CSV
Select
	   [Order ID]
      ,[Current Specimen External Specimen ID]
      ,[Failure Code]
      ,[Order Line Item Test]
      ,[Patient - First Name]
      ,[Patient - Middle Name]
      ,[Patient - Last Name]
      ,[Patient - Medical Record Number]
      ,[Patient - Date Of Birth]
      ,[Patient - Gender]
      ,[033_1-BillType]
      ,[028_Tier2PayorName Payor]
      ,[030_Tier4PayorName Plan]
      ,[Current Ordering HCO Name]
      ,[Ordering HCP Full Name]
      ,[Ordering HCP NPI]
      ,[Speciment Submitting HCO]
      ,[Current Ordering HCO ID]
      ,Cast([Specimen Collection Date] as Date) [Specimen Collection Date]
      ,Cast([Order Start Date] as Date) [Order Start Date]
      ,Cast([Test Delivered Date] as Date) [Test Delivered Date]
      ,[Specimen Type]
      ,[IBC Nodal Status]
      ,[IBC Clinical Stage]
      ,[IBC Tumor Size (cm)]
      ,[ER Status]
      ,[ER Gene Score]
      ,[PR Status]
      ,[PR Gene Score]
      ,[HER2 Status]
      ,[HER2 Gene Score]
      ,[Recurrence Score]
      ,[DCIS Clinical Stage]
      ,[DCIS Score]
      ,[DCIS Tumor Size]
      ,[Path]
      ,[Loaded_date]
      ,[FileName]
	From br.ExactSciences_CSV
	WHERE NOT([Patient - First Name] IS NULL or [Patient - First Name] = '' or [Patient - Last Name] IS NULL or [Patient - Last Name] = ''
		  Or [Patient - Date Of Birth] IS NULL or Cast([Patient - Date Of Birth] as Date)<'1/2/1900') and Loaded_date>(Select Max(Loaded_Date) from si.ExactSciences_CSV)

INSERT INTO mdw.si.ExactSciences_json
select 
[Section]
      ,[Gene]
      ,[Effect]
      ,[AlterationType]
      ,[AlleleFrequency]
      ,[ReadDepth]
      ,[Rank]
      ,[PatientID]
      ,[PatientName]
      ,[MRN]
      ,[DOB]
      ,[Gender]
      ,[PrimaryDiagnosis]
      ,[TumorCollectionDate]
      ,[NormalCollectionDate]
      ,[ReceivedDate]
      ,[ReportDate]
      ,[CAN]
      ,[ExpectedAnalytes]
      ,[IsNYSOrder]
      ,[OrderingClient]
      ,[OrderingPhysician]
      ,[ProjectID]
      ,[SnomedCode]
      ,[SnomedDisease]
      ,[SpecimenSite]
      ,[SpecimenType]
      ,[PipelineVersion]
      ,[ReportType]
      ,[ashionOrderID]
      ,[lims]
      ,[LoadDate]
      ,[FileName]
      ,[FilePath]
From MDW.BR.ExactSciences_Json
WHERE NOT (PatientName is null or PatientName='' or DOB <'1/2/1900') and cast(LoadDate as date)>(select cast(max(loaddate) as date) from mdw.si.ExactSciences_Json)


--Truncate Table SI.ExactScience_VCF
--Insert into SI.ExactSciences_VCF select * from br.ExactSciences_VCF

end


Truncate Table MDW.si.exactsciences	

--INSERT INTO MDW.si.exactsciences	
-- Final unified UNION ALL (5 SELECTs) with 124 aligned expressions each

-- ----------------------------
-- SELECT 1: CSV (ER/PR/HER2 all blank)
-- ----------------------------
Insert INTO MDW.si.exactsciences
SELECT DISTINCT
    'Exact Sciences' AS ReferenceLab,
    NULL AS ReferralLab,
    FileName AS InputFile,
    [Order ID] AS AccessionNumber,
    [Order ID] AS AccessionNumber_txopm,
    'Final' AS ReportType,
    CAST([Order Start Date] AS date) AS OrderDate,
    CAST([Order Start Date] AS date) AS OrderDate_txopm,
    cast(NULL as date) AS CollectionDate_Normal,
    CAST([Specimen Collection Date] AS date) AS CollectionDate_Tumor,
    cast(NULL as date) AS ReceivedDate_Normal,
    CAST([Order Start Date] AS date) AS ReceivedDate_Tumor,
    CAST([Test Delivered Date] AS date) AS ApproveDate,
    CAST([Test Delivered Date] AS date) AS ReportDate,
    CAST([Test Delivered Date] AS date) AS ApproveOrReportDate_Txopm,
    UPPER([Patient - Last Name] + ', ' + [Patient - First Name] + ' ' + [Patient - Middle Name]) AS PatientFullName_txopm,
    [Patient - Last Name] + ', ' + [Patient - First Name] + ' ' + [Patient - Middle Name] AS PatientFullName,
    [Patient - Last Name] AS PatientLastName,
    [Patient - First Name] AS PatientFirstName,
    [Patient - Middle Name] AS PatientMiddleName,
    [Patient - Medical Record Number] AS MRN,
    CAST([Patient - Date Of Birth] AS date) AS DOB,
    [Patient - Gender] AS Gender,
    'Breast' AS CancerType_txopm,
    '' AS Diagnosis,
    '' AS Diagnosiscode_txopmn,
    '' AS Lineage,
    '' AS PrimaryTumorSite,
    [Order Line Item Test] AS PanelName,
    [Order Line Item Test] AS TestName,
    '' AS Biomarker,
    'Not Applicable' AS Biomarker_HUGO_txopm,
    'Not Applicable' AS BiomarkerType_txopm,
    '' AS RawResult,
    '' AS RawResult_txopm,
    '' AS RawResult_viz_txopm,
    [Failure Code] AS DNAAlteration,
    [Failure Code] AS DNAAlteration_txopm,
    [Failure Code] AS ProteinAlteration,
    '' AS ProteinAlteration3LC,
    '' AS ProteinAlteration1LC,
    '' AS VariantOrigin,
    [IBC Clinical Stage] AS ClinicalSignificance,
    '' AS ClinicalTier,
    '' AS ClinicalTier_LOE,
    NULL AS ClinicalSignificance_TXOPM,
    '' AS ClinicalTier_txopm,
    '' AS Interpretation,
    '' AS Variant_Type,
    '' AS VariantType_txopm,
    '' AS VariantDescription,
    '' AS VariantDescription_txopm,
    '' AS ReadDepth,
    '' AS AlleleFrequency,
    '' AS StartPosition_txopm,
    '' AS StopPosition_txopm,
    '' AS ReferenceAllele,
    '' AS VariantAllele,
    '' AS Position,
    '' AS Exon,
    '' AS TMB_Tumor_Fraction,
    '' AS TMB_Chance_Per_MB,
    '' AS MSI_Protein_Change,
    '' AS IHC_PositiveScore,
    NULL AS IHC_TumorPurportionScore,
    NULL AS IHC_PercentImmuneCellStaining,
    NULL AS IHC_PercentTumorCellStaining,
    NULL AS hrdScore,
    NULL AS Percentage_Genome_wide_LOH,
    '' AS AdditionalTestResult_1_Measure,
    '' AS AdditionalTestResult_1_Value,
    '' AS AdditionalTestResult_2_Measure,
    '' AS AdditionalTestResult_2_Value,
    '' AS AdditionalTestResult_3_Measure,
    '' AS AdditionalTestResult_3_Value,
    '' AS AdditionalTestResult_4_Measure,
    '' AS AdditionalTestResult_4_Value,
    '' AS AdditionalTestResult_5_Measure,
    '' AS AdditionalTestResult_5_Value,
    '' AS AdditionalTestResult_6_Measure,
    '' AS AdditionalTestResult_6_Value,
    '' AS AdditionalTestResult_7_Measure,
    '' AS AdditionalTestResult_7_Value,
    '' AS TranscriptID,
    '' AS Protein_ID,
    '' AS Chromosome,
    '' AS ReferenceGenome,
    '' AS Methodology,
    '' AS Technology,
    '' AS Technology_txopm,
    '' AS Specimensite_normal,
    '' AS SpecimenSite_tumor,
    '' AS Specimensite_normal_txopm,
    '' AS SpecimenSite_tumor_txopm,
    '' AS SpecimentType_Normal,
    [Specimen Type] AS SpecimenType_Tumor,
    '' AS SpecimenType_Normal_txopm,
    NULL AS specimenType_tumor_txopm,
    '' AS specimenID_normal,
    [Current Specimen External Specimen ID] AS SpecimentID_Tumor,
    NULL AS orderingPhysician_MDWID,
    [Ordering HCP NPI] AS [Ordering HCP NPI],
    NULL AS OrderingPhysicianNPI,
    NULL AS OrderingPhysicianFullName_txopm,
    [Ordering HCP Full Name] AS OrderingPhysicianFullName,
    NULL AS OrderingPhysicianLastName,
    NULL AS OrderingPhysicianFirstName,
    '' AS OrderingPhysicianMiddleName,
    NULL AS ReferringPhysician_MDWID,
    '' AS ReferringPhysicianNPI,
    '' AS ReferringPhysicianFullName_txopm,
    '' AS ReferringPHysicianFullName,
    '' AS ReferringPhysicianLastName,
    '' AS ReferringPhysicianFirstName,
    '' AS ReferringPhysicianMiddleName,
    [Current Ordering HCO Name] AS LocationName,
    NULL AS LocationZip,
    NULL AS LocationIKM,
    '' AS BenefitDrugs,
    '' AS LackOfBenefitDrugs,
    '' AS Notes_txopm,
    NULL AS MDW_PatID,
    [Patient - Last Name] + ',' + [Patient - First Name] + '-' + CONVERT(VARCHAR(8), CAST([Patient - Date Of Birth] AS date), 112) AS PatientKey,
    [Patient - Last Name] + ',' + [Patient - First Name] + ' ' + [Patient - Middle Name] + '-' + CONVERT(VARCHAR(8), CAST([Patient - Date Of Birth] AS date), 112) AS PatientKeyMiddlename,
    Loaded_date AS Loaded_date,
    FileName AS FileName --INTO MDW.si.exactsciences
FROM SI.ExactSciences_CSV sc
LEFT JOIN MDW_Patient ept
    ON sc.[Patient - Last Name] = ept.PatientLastName
    AND sc.[Patient - First Name] = ept.PatientFirstName
    AND CAST(sc.[Patient - Date Of Birth] AS date) = CAST(ept.DateOfBirth AS date)
WHERE NOT (
    sc.[Patient - First Name] IS NULL OR sc.[Patient - First Name] = ''
    OR sc.[Patient - Last Name] IS NULL OR sc.[Patient - Last Name] = ''
    OR sc.[Patient - Date Of Birth] IS NULL OR sc.[Patient - Date Of Birth] = ''
    OR ISDATE(sc.[Patient - Date Of Birth]) = 0
)
AND sc.[ER Status] = '' AND sc.[PR Status] = '' AND sc.[HER2 Status] = ''

UNION ALL

-- ----------------------------
-- SELECT 2: CSV (ER populated)
-- ----------------------------
SELECT DISTINCT
    'Exact Sciences' AS ReferenceLab,
    NULL AS ReferralLab,
    FileName AS InputFile,
    [Order ID] AS AccessionNumber,
    [Order ID] AS AccessionNumber_txopm,
    'Final' AS ReportType,
    CAST([Order Start Date] AS date) AS OrderDate,
    CAST([Order Start Date] AS date) AS OrderDate_txopm,
    NULL AS CollectionDate_Normal,
    CAST([Specimen Collection Date] AS date) AS CollectionDate_Tumor,
    NULL AS ReceivedDate_Normal,
    CAST([Order Start Date] AS date) AS ReceivedDate_Tumor,
    CAST([Test Delivered Date] AS date) AS ApproveDate,
    CAST([Test Delivered Date] AS date) AS ReportDate,
    CAST([Test Delivered Date] AS date) AS ApproveOrReportDate_Txopm,
    UPPER([Patient - Last Name] + ', ' + [Patient - First Name] + ' ' + [Patient - Middle Name]) AS PatientFullName_txopm,
    [Patient - Last Name] + ', ' + [Patient - First Name] + ' ' + [Patient - Middle Name] AS PatientFullName,
    [Patient - Last Name] AS PatientLastName,
    [Patient - First Name] AS PatientFirstName,
    [Patient - Middle Name] AS PatientMiddleName,
    [Patient - Medical Record Number] AS MRN,
    CAST([Patient - Date Of Birth] AS date) AS DOB,
    [Patient - Gender] AS Gender,
    'Breast' AS CancerType_txopm,
    '' AS Diagnosis,
    '' AS Diagnosiscode_txopmn,
    '' AS Lineage,
    '' AS PrimaryTumorSite,
    [Order Line Item Test] AS PanelName,
    [Order Line Item Test] AS TestName,
    'ER' AS Biomarker,
    NULL AS Biomarker_HUGO_txopm,
    NULL AS BiomarkerType_txopm,
    '' AS RawResult,
    '' AS RawResult_txopm,
    '' AS RawResult_viz_txopm,
    [Failure Code] AS DNAAlteration,
    [Failure Code] AS DNAAlteration_txopm,
    [Failure Code] AS ProteinAlteration,
    '' AS ProteinAlteration3LC,
    '' AS ProteinAlteration1LC,
    '' AS VariantOrigin,
    [IBC Clinical Stage] AS ClinicalSignificance,
    '' AS ClinicalTier,
    '' AS ClinicalTier_LOE,
    NULL AS ClinicalSignificance_TXOPM,
    '' AS ClinicalTier_txopm,
    '' AS Interpretation,
    '' AS Variant_Type,
    '' AS VariantType_txopm,
    '' AS VariantDescription,
    '' AS VariantDescription_txopm,
    '' AS ReadDepth,
    '' AS AlleleFrequency,
    '' AS StartPosition_txopm,
    '' AS StopPosition_txopm,
    '' AS ReferenceAllele,
    '' AS VariantAllele,
    '' AS Position,
    '' AS Exon,
    '' AS TMB_Tumor_Fraction,
    '' AS TMB_Chance_Per_MB,
    '' AS MSI_Protein_Change,
    '' AS IHC_PositiveScore,
    NULL AS IHC_TumorPurportionScore,
    NULL AS IHC_PercentImmuneCellStaining,
    NULL AS IHC_PercentTumorCellStaining,
    NULL AS hrdScore,
    NULL AS Percentage_Genome_wide_LOH,
    'ER Gene Score' AS AdditionalTestResult_1_Measure,
    [ER Gene Score] AS AdditionalTestResult_1_Value,
    '' AS AdditionalTestResult_2_Measure,
    '' AS AdditionalTestResult_2_Value,
    '' AS AdditionalTestResult_3_Measure,
    '' AS AdditionalTestResult_3_Value,
    '' AS AdditionalTestResult_4_Measure,
    '' AS AdditionalTestResult_4_Value,
    '' AS AdditionalTestResult_5_Measure,
    '' AS AdditionalTestResult_5_Value,
    '' AS AdditionalTestResult_6_Measure,
    '' AS AdditionalTestResult_6_Value,
    '' AS AdditionalTestResult_7_Measure,
    '' AS AdditionalTestResult_7_Value,
    '' AS TranscriptID,
    '' AS Protein_ID,
    '' AS Chromosome,
    '' AS ReferenceGenome,
    '' AS Methodology,
    '' AS Technology,
    '' AS Technology_txopm,
    '' AS Specimensite_normal,
    '' AS SpecimenSite_tumor,
    '' AS Specimensite_normal_txopm,
    '' AS SpecimenSite_tumor_txopm,
    '' AS SpecimentType_Normal,
    [Specimen Type] AS SpecimenType_Tumor,
    '' AS SpecimenType_Normal_txopm,
    NULL AS specimenType_tumor_txopm,
    '' AS specimenID_normal,
    [Current Specimen External Specimen ID] AS SpecimentID_Tumor,
    NULL AS orderingPhysician_MDWID,
    [Ordering HCP NPI] AS [Ordering HCP NPI],
    NULL AS OrderingPhysicianNPI,
    NULL AS OrderingPhysicianFullName_txopm,
    [Ordering HCP Full Name] AS OrderingPhysicianFullName,
    NULL AS OrderingPhysicianLastName,
    NULL AS OrderingPhysicianFirstName,
    '' AS OrderingPhysicianMiddleName,
    NULL AS ReferringPhysician_MDWID,
    '' AS ReferringPhysicianNPI,
    '' AS ReferringPhysicianFullName_txopm,
    '' AS ReferringPHysicianFullName,
    '' AS ReferringPhysicianLastName,
    '' AS ReferringPhysicianFirstName,
    '' AS ReferringPhysicianMiddleName,
    [Current Ordering HCO Name] AS LocationName,
    NULL AS LocationZip,
    NULL AS LocationIKM,
    '' AS BenefitDrugs,
    '' AS LackOfBenefitDrugs,
    '' AS Notes_txopm,
    NULL AS MDW_PatID,
    [Patient - Last Name] + ',' + [Patient - First Name] + '-' + CONVERT(VARCHAR(8), CAST([Patient - Date Of Birth] AS date), 112) AS PatientKey,
    [Patient - Last Name] + ',' + [Patient - First Name] + ' ' + [Patient - Middle Name] + '-' + CONVERT(VARCHAR(8), CAST([Patient - Date Of Birth] AS date), 112) AS PatientKeyMiddlename,
    Loaded_date AS Loaded_date,
    FileName AS FileName
FROM SI.ExactSciences_CSV sc
LEFT JOIN MDW_Patient ept
    ON sc.[Patient - Last Name] = ept.PatientLastName
    AND sc.[Patient - First Name] = ept.PatientFirstName
    AND CAST(sc.[Patient - Date Of Birth] AS date) = CAST(ept.DateOfBirth AS date)
WHERE NOT (
    sc.[Patient - First Name] IS NULL OR sc.[Patient - First Name] = ''
    OR sc.[Patient - Last Name] IS NULL OR sc.[Patient - Last Name] = ''
    OR sc.[Patient - Date Of Birth] IS NULL OR sc.[Patient - Date Of Birth] = ''
    OR ISDATE(sc.[Patient - Date Of Birth]) = 0
)
AND NOT (sc.[ER Status] = '' AND sc.[PR Status] = '' AND sc.[HER2 Status] = '' )
AND sc.[ER Status] <> ''

UNION ALL

-- ----------------------------
-- SELECT 3: CSV (PR populated)
-- ----------------------------
SELECT DISTINCT
    'Exact Sciences' AS ReferenceLab,
    NULL AS ReferralLab,
    FileName AS InputFile,
    [Order ID] AS AccessionNumber,
    [Order ID] AS AccessionNumber_txopm,
    'Final' AS ReportType,
    CAST([Order Start Date] AS date) AS OrderDate,
    CAST([Order Start Date] AS date) AS OrderDate_txopm,
    NULL AS CollectionDate_Normal,
    CAST([Specimen Collection Date] AS date) AS CollectionDate_Tumor,
    NULL AS ReceivedDate_Normal,
    CAST([Order Start Date] AS date) AS ReceivedDate_Tumor,
    CAST([Test Delivered Date] AS date) AS ApproveDate,
    CAST([Test Delivered Date] AS date) AS ReportDate,
    CAST([Test Delivered Date] AS date) AS ApproveOrReportDate_Txopm,
    UPPER([Patient - Last Name] + ', ' + [Patient - First Name] + ' ' + [Patient - Middle Name]) AS PatientFullName_txopm,
    [Patient - Last Name] + ', ' + [Patient - First Name] + ' ' + [Patient - Middle Name] AS PatientFullName,
    [Patient - Last Name] AS PatientLastName,
    [Patient - First Name] AS PatientFirstName,
    [Patient - Middle Name] AS PatientMiddleName,
    [Patient - Medical Record Number] AS MRN,
    CAST([Patient - Date Of Birth] AS date) AS DOB,
    [Patient - Gender] AS Gender,
    'Breast' AS CancerType_txopm,
    '' AS Diagnosis,
    '' AS Diagnosiscode_txopmn,
    '' AS Lineage,
    '' AS PrimaryTumorSite,
    [Order Line Item Test] AS PanelName,
    [Order Line Item Test] AS TestName,
    'PR' AS Biomarker,
    NULL AS Biomarker_HUGO_txopm,
    NULL AS BiomarkerType_txopm,
    '' AS RawResult,
    '' AS RawResult_txopm,
    '' AS RawResult_viz_txopm,
    [Failure Code] AS DNAAlteration,
    [Failure Code] AS DNAAlteration_txopm,
    [Failure Code] AS ProteinAlteration,
    '' AS ProteinAlteration3LC,
    '' AS ProteinAlteration1LC,
    '' AS VariantOrigin,
    [IBC Clinical Stage] AS ClinicalSignificance,
    '' AS ClinicalTier,
    '' AS ClinicalTier_LOE,
    NULL AS ClinicalSignificance_TXOPM,
    '' AS ClinicalTier_txopm,
    '' AS Interpretation,
    '' AS Variant_Type,
    '' AS VariantType_txopm,
    '' AS VariantDescription,
    '' AS VariantDescription_txopm,
    '' AS ReadDepth,
    '' AS AlleleFrequency,
    '' AS StartPosition_txopm,
    '' AS StopPosition_txopm,
    '' AS ReferenceAllele,
    '' AS VariantAllele,
    '' AS Position,
    '' AS Exon,
    '' AS TMB_Tumor_Fraction,
    '' AS TMB_Chance_Per_MB,
    '' AS MSI_Protein_Change,
    '' AS IHC_PositiveScore,
    NULL AS IHC_TumorPurportionScore,
    NULL AS IHC_PercentImmuneCellStaining,
    NULL AS IHC_PercentTumorCellStaining,
    NULL AS hrdScore,
    NULL AS Percentage_Genome_wide_LOH,
    'PR Gene Score' AS AdditionalTestResult_1_Measure,
    [PR Gene Score] AS AdditionalTestResult_1_Value,
    '' AS AdditionalTestResult_2_Measure,
    '' AS AdditionalTestResult_2_Value,
    '' AS AdditionalTestResult_3_Measure,
    '' AS AdditionalTestResult_3_Value,
    '' AS AdditionalTestResult_4_Measure,
    '' AS AdditionalTestResult_4_Value,
    '' AS AdditionalTestResult_5_Measure,
    '' AS AdditionalTestResult_5_Value,
    '' AS AdditionalTestResult_6_Measure,
    '' AS AdditionalTestResult_6_Value,
    '' AS AdditionalTestResult_7_Measure,
    '' AS AdditionalTestResult_7_Value,
    '' AS TranscriptID,
    '' AS Protein_ID,
    '' AS Chromosome,
    '' AS ReferenceGenome,
    '' AS Methodology,
    '' AS Technology,
    '' AS Technology_txopm,
    '' AS Specimensite_normal,
    '' AS SpecimenSite_tumor,
    '' AS Specimensite_normal_txopm,
    '' AS SpecimenSite_tumor_txopm,
    '' AS SpecimentType_Normal,
    [Specimen Type] AS SpecimenType_Tumor,
    '' AS SpecimenType_Normal_txopm,
    NULL AS specimenType_tumor_txopm,
    '' AS specimenID_normal,
    [Current Specimen External Specimen ID] AS SpecimentID_Tumor,
    NULL AS orderingPhysician_MDWID,
    [Ordering HCP NPI] AS [Ordering HCP NPI],
    NULL AS OrderingPhysicianNPI,
    NULL AS OrderingPhysicianFullName_txopm,
    [Ordering HCP Full Name] AS OrderingPhysicianFullName,
    NULL AS OrderingPhysicianLastName,
    NULL AS OrderingPhysicianFirstName,
    '' AS OrderingPhysicianMiddleName,
    NULL AS ReferringPhysician_MDWID,
    '' AS ReferringPhysicianNPI,
    '' AS ReferringPhysicianFullName_txopm,
    '' AS ReferringPHysicianFullName,
    '' AS ReferringPhysicianLastName,
    '' AS ReferringPhysicianFirstName,
    '' AS ReferringPhysicianMiddleName,
    [Current Ordering HCO Name] AS LocationName,
    NULL AS LocationZip,
    NULL AS LocationIKM,
    '' AS BenefitDrugs,
    '' AS LackOfBenefitDrugs,
    '' AS Notes_txopm,
    NULL AS MDW_PatID,
    [Patient - Last Name] + ',' + [Patient - First Name] + '-' + CONVERT(VARCHAR(8), CAST([Patient - Date Of Birth] AS date), 112) AS PatientKey,
    [Patient - Last Name] + ',' + [Patient - First Name] + ' ' + [Patient - Middle Name] + '-' + CONVERT(VARCHAR(8), CAST([Patient - Date Of Birth] AS date), 112) AS PatientKeyMiddlename,
    Loaded_date AS Loaded_date,
    FileName AS FileName
FROM SI.ExactSciences_CSV sc
LEFT JOIN MDW_Patient ept
    ON sc.[Patient - Last Name] = ept.PatientLastName
    AND sc.[Patient - First Name] = ept.PatientFirstName
    AND CAST(sc.[Patient - Date Of Birth] AS date) = CAST(ept.DateOfBirth AS date)
WHERE NOT (
    sc.[Patient - First Name] IS NULL OR sc.[Patient - First Name] = ''
    OR sc.[Patient - Last Name] IS NULL OR sc.[Patient - Last Name] = ''
    OR sc.[Patient - Date Of Birth] IS NULL OR sc.[Patient - Date Of Birth] = ''
    OR ISDATE(sc.[Patient - Date Of Birth]) = 0
)
AND NOT (sc.[ER Status] = '' AND sc.[PR Status] = '' AND sc.[HER2 Status] = '' )
AND sc.[PR Status] <> ''

UNION ALL

-- ----------------------------
-- SELECT 4: CSV (HER2 populated)
-- ----------------------------
SELECT DISTINCT
    'Exact Sciences' AS ReferenceLab,
    NULL AS ReferralLab,
    FileName AS InputFile,
    [Order ID] AS AccessionNumber,
    [Order ID] AS AccessionNumber_txopm,
    'Final' AS ReportType,
    CAST([Order Start Date] AS date) AS OrderDate,
    CAST([Order Start Date] AS date) AS OrderDate_txopm,
    NULL AS CollectionDate_Normal,
    CAST([Specimen Collection Date] AS date) AS CollectionDate_Tumor,
    NULL AS ReceivedDate_Normal,
    CAST([Order Start Date] AS date) AS ReceivedDate_Tumor,
    CAST([Test Delivered Date] AS date) AS ApproveDate,
    CAST([Test Delivered Date] AS date) AS ReportDate,
    CAST([Test Delivered Date] AS date) AS ApproveOrReportDate_Txopm,
    UPPER([Patient - Last Name] + ', ' + [Patient - First Name] + ' ' + [Patient - Middle Name]) AS PatientFullName_txopm,
    [Patient - Last Name] + ', ' + [Patient - First Name] + ' ' + [Patient - Middle Name] AS PatientFullName,
    [Patient - Last Name] AS PatientLastName,
    [Patient - First Name] AS PatientFirstName,
    [Patient - Middle Name] AS PatientMiddleName,
    [Patient - Medical Record Number] AS MRN,
    CAST([Patient - Date Of Birth] AS date) AS DOB,
    [Patient - Gender] AS Gender,
    'Breast' AS CancerType_txopm,
    '' AS Diagnosis,
    '' AS Diagnosiscode_txopmn,
    '' AS Lineage,
    '' AS PrimaryTumorSite,
    [Order Line Item Test] AS PanelName,
    [Order Line Item Test] AS TestName,
    'HER2' AS Biomarker,
    NULL AS Biomarker_HUGO_txopm,
    NULL AS BiomarkerType_txopm,
    '' AS RawResult,
    '' AS RawResult_txopm,
    '' AS RawResult_viz_txopm,
    [Failure Code] AS DNAAlteration,
    [Failure Code] AS DNAAlteration_txopm,
    [Failure Code] AS ProteinAlteration,
    '' AS ProteinAlteration3LC,
    '' AS ProteinAlteration1LC,
    '' AS VariantOrigin,
    [IBC Clinical Stage] AS ClinicalSignificance,
    '' AS ClinicalTier,
    '' AS ClinicalTier_LOE,
    NULL AS ClinicalSignificance_TXOPM,
    '' AS ClinicalTier_txopm,
    '' AS Interpretation,
    '' AS Variant_Type,
    '' AS VariantType_txopm,
    '' AS VariantDescription,
    '' AS VariantDescription_txopm,
    '' AS ReadDepth,
    '' AS AlleleFrequency,
    '' AS StartPosition_txopm,
    '' AS StopPosition_txopm,
    '' AS ReferenceAllele,
    '' AS VariantAllele,
    '' AS Position,
    '' AS Exon,
    '' AS TMB_Tumor_Fraction,
    '' AS TMB_Chance_Per_MB,
    '' AS MSI_Protein_Change,
    '' AS IHC_PositiveScore,
    NULL AS IHC_TumorPurportionScore,
    NULL AS IHC_PercentImmuneCellStaining,
    NULL AS IHC_PercentTumorCellStaining,
    NULL AS hrdScore,
    NULL AS Percentage_Genome_wide_LOH,
    'HER2 Gene Score' AS AdditionalTestResult_1_Measure,
    [HER2 Gene Score] AS AdditionalTestResult_1_Value,
    '' AS AdditionalTestResult_2_Measure,
    '' AS AdditionalTestResult_2_Value,
    '' AS AdditionalTestResult_3_Measure,
    '' AS AdditionalTestResult_3_Value,
    '' AS AdditionalTestResult_4_Measure,
    '' AS AdditionalTestResult_4_Value,
    '' AS AdditionalTestResult_5_Measure,
    '' AS AdditionalTestResult_5_Value,
    '' AS AdditionalTestResult_6_Measure,
    '' AS AdditionalTestResult_6_Value,
    '' AS AdditionalTestResult_7_Measure,
    '' AS AdditionalTestResult_7_Value,
    '' AS TranscriptID,
    '' AS Protein_ID,
    '' AS Chromosome,
    '' AS ReferenceGenome,
    '' AS Methodology,
    '' AS Technology,
    '' AS Technology_txopm,
    '' AS Specimensite_normal,
    '' AS SpecimenSite_tumor,
    '' AS Specimensite_normal_txopm,
    '' AS SpecimenSite_tumor_txopm,
    '' AS SpecimentType_Normal,
    [Specimen Type] AS SpecimenType_Tumor,
    '' AS SpecimenType_Normal_txopm,
    NULL AS specimenType_tumor_txopm,
    '' AS specimenID_normal,
    [Current Specimen External Specimen ID] AS SpecimentID_Tumor,
    NULL AS orderingPhysician_MDWID,
    [Ordering HCP NPI] AS [Ordering HCP NPI],
    NULL AS OrderingPhysicianNPI,
    NULL AS OrderingPhysicianFullName_txopm,
    [Ordering HCP Full Name] AS OrderingPhysicianFullName,
    NULL AS OrderingPhysicianLastName,
    NULL AS OrderingPhysicianFirstName,
    '' AS OrderingPhysicianMiddleName,
    NULL AS ReferringPhysician_MDWID,
    '' AS ReferringPhysicianNPI,
    '' AS ReferringPhysicianFullName_txopm,
    '' AS ReferringPHysicianFullName,
    '' AS ReferringPhysicianLastName,
    '' AS ReferringPhysicianFirstName,
    '' AS ReferringPhysicianMiddleName,
    [Current Ordering HCO Name] AS LocationName,
    NULL AS LocationZip,
    NULL AS LocationIKM,
    '' AS BenefitDrugs,
    '' AS LackOfBenefitDrugs,
    '' AS Notes_txopm,
    NULL AS MDW_PatID,
    [Patient - Last Name] + ',' + [Patient - First Name] + '-' + CONVERT(VARCHAR(8), CAST([Patient - Date Of Birth] AS date), 112) AS PatientKey,
    [Patient - Last Name] + ',' + [Patient - First Name] + ' ' + [Patient - Middle Name] + '-' + CONVERT(VARCHAR(8), CAST([Patient - Date Of Birth] AS date), 112) AS PatientKeyMiddlename,
    Loaded_date AS Loaded_date,
    FileName AS FileName
FROM SI.ExactSciences_CSV sc
LEFT JOIN MDW_Patient ept
    ON sc.[Patient - Last Name] = ept.PatientLastName
    AND sc.[Patient - First Name] = ept.PatientFirstName
    AND CAST(sc.[Patient - Date Of Birth] AS date) = CAST(ept.DateOfBirth AS date)
WHERE NOT (
    sc.[Patient - First Name] IS NULL OR sc.[Patient - First Name] = ''
    OR sc.[Patient - Last Name] IS NULL OR sc.[Patient - Last Name] = ''
    OR sc.[Patient - Date Of Birth] IS NULL OR sc.[Patient - Date Of Birth] = ''
    OR ISDATE(sc.[Patient - Date Of Birth]) = 0
)
AND NOT (sc.[ER Status] = '' AND sc.[PR Status] = '' AND sc.[HER2 Status] = '' )
AND sc.[HER2 Status] <> ''

UNION ALL

-- ----------------------------
-- SELECT 5: JSON (ej)
-- ----------------------------
SELECT DISTINCT
    'Exact Sciences' AS ReferenceLab,
    NULL AS ReferralLab,
    ej.FileName AS InputFile,
    ej.ashionOrderID AS AccessionNumber,
    ej.ashionOrderID AS AccessionNumber_txopm,
    CASE WHEN ej.ReportType = 'preliminary' THEN ej.ReportType ELSE 'Final' END AS ReportType,
    CAST(ej.ReceivedDate AS date) AS OrderDate,
    CAST(ej.ReceivedDate AS date) AS OrderDate_txopm,
    CAST(ej.NormalCollectionDate AS date) AS CollectionDate_Normal,
    CAST(ej.TumorCollectionDate AS date) AS CollectionDate_Tumor,
    NULL AS ReceivedDate_Normal,
    CAST(ej.ReceivedDate AS date) AS ReceivedDate_Tumor,
    CAST(ej.ReportDate AS date) AS ApproveDate,
    CAST(ej.ReportDate AS date) AS ReportDate,
    CAST(ej.ReportDate AS date) AS ApproveOrReportDate_Txopm,
    UPPER(RIGHT(ej.PatientName, LEN(ej.PatientName) - CHARINDEX(' ', ej.PatientName)) + ',' +
          LEFT(ej.PatientName, CHARINDEX(' ', ej.PatientName) - 1)) AS PatientFullName_txopm,
    ej.PatientName AS PatientFullName,
    RIGHT(ej.PatientName, LEN(ej.PatientName) - CHARINDEX(' ', ej.PatientName)) AS PatientLastName,
    LEFT(ej.PatientName, CHARINDEX(' ', ej.PatientName) - 1) AS PatientFirstName,
    '' AS PatientMiddleName,
    ej.MRN AS MRN,
    CAST(ej.DOB AS date) AS DOB,
    ej.Gender AS Gender,
    NULL AS CancerType_txopm,
    ej.PrimaryDiagnosis AS Diagnosis,
    ej.SnomedCode + '-' + ej.SnomedDisease AS Diagnosiscode_txopmn,
    '' AS Lineage,
    ej.SpecimenSite AS PrimaryTumorSite,
    'OncoExtra' AS PanelName,
    'OncoExtra' AS TestName,
    ej.Gene AS Biomarker,
    NULL AS Biomarker_HUGO_txopm,
    NULL AS BiomarkerType_txopm,
    ej.effect AS RawResult,
    NULL AS RawResult_txopm,
    NULL AS RawResult_viz_txopm,
    NULL AS DNAAlteration,
    NULL AS DNAAlteration_txopm,
    NULL AS ProteinAlteration,
    '' AS ProteinAlteration3LC,
    '' AS ProteinAlteration1LC,
    NULL AS VariantOrigin,
    '' AS ClinicalSignificance,
    '' AS ClinicalTier,
    '' AS ClinicalTier_LOE,
    NULL AS ClinicalSignificance_TXOPM,
    '' AS ClinicalTier_txopm,
    '' AS Interpretation,
    NULL AS Variant_Type,
    NULL AS VariantType_txopm,
    '' AS VariantDescription,
    '' AS VariantDescription_txopm,
    ej.ReadDepth AS ReadDepth,
    ej.AlleleFrequency AS AlleleFrequency,
    '' AS StartPosition_txopm,
    '' AS StopPosition_txopm,
    NULL AS ReferenceAllele,
    NULL AS VariantAllele,
    NULL AS Position,
    '' AS Exon,
    CASE WHEN ej.Gene = 'TMB' THEN ej.AlterationType END AS TMB_Tumor_Fraction,
    CASE WHEN ej.Gene = 'TMB' THEN ej.effect END AS TMB_Chance_Per_MB,
    CASE WHEN ej.Gene = 'MSI' THEN ej.AlterationType END AS MSI_Protein_Change,
    '' AS IHC_PositiveScore,
    NULL AS IHC_TumorPurportionScore,
    NULL AS IHC_PercentImmuneCellStaining,
    NULL AS IHC_PercentTumorCellStaining,
    NULL AS hrdScore,
    NULL AS Percentage_Genome_wide_LOH,
    '' AS AdditionalTestResult_1_Measure,
    '' AS AdditionalTestResult_1_Value,
    '' AS AdditionalTestResult_2_Measure,
    '' AS AdditionalTestResult_2_Value,
    '' AS AdditionalTestResult_3_Measure,
    '' AS AdditionalTestResult_3_Value,
    '' AS AdditionalTestResult_4_Measure,
    '' AS AdditionalTestResult_4_Value,
    '' AS AdditionalTestResult_5_Measure,
    '' AS AdditionalTestResult_5_Value,
    '' AS AdditionalTestResult_6_Measure,
    '' AS AdditionalTestResult_6_Value,
    '' AS AdditionalTestResult_7_Measure,
    '' AS AdditionalTestResult_7_Value,
    NULL AS TranscriptID,
    '' AS Protein_ID,
    NULL AS Chromosome,
    'GRCh37' AS ReferenceGenome,
    '' AS Methodology,
    'Technology_Illumina:' AS Technology,
    '' AS Technology_txopm,
    '' AS Specimensite_normal,
    ej.SpecimenSite AS SpecimenSite_tumor,
    '' AS Specimensite_normal_txopm,
    NULL AS SpecimenSite_tumor_txopm,
    '' AS SpecimenType_Normal,
    ej.SpecimenType AS SpecimenType_Tumor,
    '' AS SpecimenType_Normal_txopm,
    NULL AS specimenType_tumor_txopm,
    '' AS specimenID_normal,
    '' AS SpecimentID_Tumor,
    NULL AS orderingPhysician_MDWID,
    NULL AS [Ordering HCP NPI],
    NULL AS OrderingPhysicianNPI,
    NULL AS OrderingPhysicianFullName_txopm,
    ej.OrderingPhysician AS OrderingPhysicianFullName,
    LEFT(ej.OrderingPhysician, CHARINDEX(',', ej.OrderingPhysician)) AS OrderingPhysicianLastName,
    RIGHT(ej.OrderingPhysician, LEN(ej.OrderingPhysician) - CHARINDEX(',', ej.OrderingPhysician)) AS OrderingPhysicianFirstName,
    '' AS OrderingPhysicianMiddleName,
    NULL AS ReferringPhysician_MDWID,
    '' AS ReferringPhysicianNPI,
    '' AS ReferringPhysicianFullName_txopm,
    '' AS ReferringPHysicianFullName,
    '' AS ReferringPhysicianLastName,
    '' AS ReferringPhysicianFirstName,
    '' AS ReferringPhysicianMiddleName,
    ej.OrderingClient AS LocationName,
    NULL AS LocationZip,
    NULL AS LocationIKM,
    '' AS BenefitDrugs,
    '' AS LackOfBenefitDrugs,
    '' AS Notes_txopm,
    ept.IKM_PatientID AS MDW_PatID,
    RIGHT(ej.PatientName, LEN(ej.PatientName) - CHARINDEX(' ', ej.PatientName)) + ',' +
        LEFT(ej.PatientName, CHARINDEX(' ', ej.PatientName) - 1) + '-' +
        CONVERT(VARCHAR(8), CAST(ej.DOB AS date), 112) AS PatientKey,
    RIGHT(ej.PatientName, LEN(ej.PatientName) - CHARINDEX(' ', ej.PatientName)) + ',' +
        LEFT(ej.PatientName, CHARINDEX(' ', ej.PatientName) - 1) + '-' +
        CONVERT(VARCHAR(8), CAST(ej.DOB AS date), 112) AS PatientKeyMiddlename,
    ej.LoadDate AS Loaded_date,
    ej.FileName AS FileName
FROM SI.ExactSciences_Json ej
LEFT JOIN MDW_Patient ept
    ON ej.PatientName = ept.PatientFirstName + ' ' + ept.PatientLastName
    AND CAST(ej.DOB AS date) = CAST(ept.DateOfBirth AS date)
WHERE NOT (
    ej.PatientName IS NULL OR ej.PatientName = ''
    OR ej.DOB IS NULL OR ej.DOB < '1900-01-02'
);

-- End of UNION ALL
