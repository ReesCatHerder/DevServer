

CREATE proc [BR].[Promote_Prod_Agendia]
as

/*
Modfied by: Rees
Modified Date: 10/8/2025
Modifications Made: Added Hugo lookup, added following UCLs: Provider, Location, RawResult

Modfied by: Rees
Modified Date: 10/10/2025
Modifications Made: Standard Table Structure, filled in more Txopm Columns

Modfied by: Som
Modified Date: 10/15/2025
Modifications Made: OPtimized Query, Standard Format Implementation, Created Index on Joining keys

*/



DROP TABLE IF EXISTS MDW.SI.Agendia;

-- Create table with optimized query

    -- Single scan of base table with CROSS APPLY for biomarkers
    SELECT  
        'Agendia' AS ReferenceLab,
		Null ReferralLab,
        g.[Source Name] AS InputFile,
        g.[TRF Req ID] AS AccessionNumber,
        g.[TRF Req ID] AS AccessionNumber_TXO,
        g.[Report Type] AS ReportType,
        CAST(g.[Created Date] AS date) AS OrderDate,
        CAST(g.[Created Date] AS date) AS OrderDate_txopm,
        CAST(g.[Collection Date] AS date) AS CollectionDate_normal,
        CAST(NULL AS date) CollectionDate_tumor,
        CAST(g.[Accessioned Date] AS date) AS ReceiveDate_normal,
        CAST(NULL AS date) ReceiveDate_tumor,
        CAST(NULL AS date) ApproveDate,
        CAST(g.[Actual Report Date] AS date) AS ReportDate,
        CAST(g.[Actual Report Date] AS date) AS ApproveOrReportDate_txopm,
        UPPER(g.[Patient Full Name]) AS PatientFullName_txopm,
        g.[Patient Full Name] AS PatientFullName,
        RIGHT(g.[Patient Full Name], LEN(g.[Patient Full Name]) - CHARINDEX(' ', g.[Patient Full Name])) AS PatientLastName,
        LEFT(g.[Patient Full Name], CHARINDEX(' ', g.[Patient Full Name]) - 1) AS PatientFirstName,
        NULL AS PatientMiddleName,
        g.MRN,
        CAST(g.[Date Of Birth] AS date) AS DOB,
        g.Gender,
        NULL AS CancerType_txopm,
        CASE 
            WHEN CHARINDEX(' ', g.[ICD-10 Code]) > 0 
            THEN LTRIM(SUBSTRING(g.[ICD-10 Code], CHARINDEX(' ', g.[ICD-10 Code]) + 1, LEN(g.[ICD-10 Code])))
            ELSE NULL
        END AS Diagnosis,
        CASE 
            WHEN CHARINDEX(' ', g.[ICD-10 Code]) > 0 
            THEN LEFT(g.[ICD-10 Code], CHARINDEX(' ', g.[ICD-10 Code]) - 1)
            ELSE g.[ICD-10 Code]
        END AS DiagnosisCode_txopm,
        NULL AS Lineage,
        g.[Location Comments] AS PrimaryTumorSite,
        NULL AS PanelName,
        g.[Tests Ordered] AS TestName,
        bm.Biomarker,
        NULL Biomarker_HUGO_txopm,
        NULL BiomarkerType_txopm,
        g.[MP Result] AS RawResult,
        NULL RawResult_txopm,
        NULL RawResult_Viz_txopm,
        NULL AS DNAAlteration,
        NULL AS DNAAlteration_txopm,
        NULL AS ProteinAlteration,
        NULL AS ProteinAlteration_3LC_txopm,
        NULL AS ProteinAlteration_1LC_txopm,
        'Somatic' AS VariantOrigin,
        NULL AS ClinicalSignificance,
        NULL AS ClinicalTier,
        NULL AS ClinicalTier_LOE,
        NULL AS ClinicalSignificance_txopm,
        NULL AS ClinicalTier_txopm,
        NULL AS Interpretation,
        NULL AS VariantType,
        NULL AS VariantType_txopm,
        NULL AS VariantDescription,
        NULL AS VariantDescription_txopm,
        NULL AS ReadDepth,
        NULL AS AlleleFrequency,
        NULL AS StartPositon_txopm,
        NULL AS StopPosition_txopm,
        NULL AS ReferenceAllele,
        NULL AS VariantAllele,
        NULL AS Position,
        NULL AS Exon,
        NULL AS TMB_Tumor_Fraction,
        NULL AS TMB_Change_Per_MB,
        NULL AS MSI_Protein_Change,
        NULL AS IHC_PositiveScore,
        NULL AS IHC_TumorPurportionScore,
        NULL AS IHC_PercentImmuneCellStaining,
        NULL AS IHC_PercentTumorCellStaining,
		NULL hrdScore,
		NULL Percentage_Genome_wide_LOH,
        g.[MP Result] AS AdditionalTestResult_1_Measure,
        g.[MP Index (Numeric)] AS AdditionalTestResult_1_Value,
        g.[BP Result] AS AdditionalTestResult_2_Measure,
        g.[BluePrint HER2 Index] AS AdditionalTestResult_2_Value,
        g.[BluePrint Luminal Index] AS AdditionalTestResult_3_Measure,
        g.[BluePrint Basal Index] AS AdditionalTestResult_3_Value,
        NULL AS AdditionalTestResult_4_Measure,
        NULL AS AdditionalTestResult_4_Value,
        NULL AS AdditionalTestResult_5_Measure,
        NULL AS AdditionalTestResult_5_Value,
        NULL AS AdditionalTestResult_6_Measure,
        NULL AS AdditionalTestResult_6_Value,
        NULL AS AdditionalTestResult_7_Measure,
        NULL AS AdditionalTestResult_7_Value,
        NULL AS Transcript_ID,
        NULL AS Protein_ID,
        NULL AS Chromosome,
        NULL AS ReferenceGenome,
        g.Methodology,
        NULL AS Technology,
        NULL AS Technology_txopm,
        NULL AS SpecimenSite_normal,
        NULL AS SpecimenSite_tumor,
        NULL AS SpecimenSite_Normal_TXOPM,
        NULL AS SpecimenSite_Tumor_TXOPM,
        g.[Sample Type] AS SpecimenType_normal,
        NULL AS SpecimenType_tumor,
        NULL AS SpecimenType_normal_TXOPM,
        NULL AS SpecimenType_Tumor_TXOPM,
        g.[Surgical Pathology Block Number(s) ] AS SpecimenID_normal,
        NULL AS SpecimenID_tumor,
        NULL AS OrderingPhysician_MDWID,
        NULL AS OrderingPhysicianNPI,
        NULL AS OrderingPhysicianFullName_txopm,
        CONCAT(g.[Ordering Physician  Last Name], g.[Ordering Physician  First Name]) AS OrderingPhysicianFullName,
        g.[Ordering Physician  Last Name] AS OrderingPhysicianLastName,
        g.[Ordering Physician  First Name] AS OrderingPhysicianFirstName,
        NULL AS OrderingPhysicianMiddleName,
        NULL AS ReferringPhysician_MDWID,
        NULL AS ReferringPhysicianNPI,
        NULL AS ReferringPhysicianFullName_txopm,
        NULL AS ReferringPhysicianFullName,
        NULL AS ReferringPhysicianLastName,
        NULL AS ReferringPhysicianFirstName,
        NULL AS ReferringPhysicianMiddleName,
        [Account  Account Name] LocationName,
        NULL LocationZip,
        NULL AS LocationIKM,
        NULL AS BenefitDrugs,
        NULL AS LackOfBenefitDrugs,
        NULL AS Notes_txopm,
        NULL AS MDW_PatID,
        LOWER(CONCAT(
            RIGHT(g.[Patient Full Name], LEN(g.[Patient Full Name]) - CHARINDEX(' ', g.[Patient Full Name])),
            ',',
            LEFT(g.[Patient Full Name], CHARINDEX(' ', g.[Patient Full Name]) - 1),
            '-',
            CONVERT(varchar(8), CAST(g.[Date Of Birth] AS date), 112)
        )) AS PatientKey,
        NULL AS PatientKeyMiddlename,
        NULL AS LoadID,
        convert(varchar(8),Getdate(),112)AS Staging_load_date,
        g.[Source Name] AS Staging_file_name INTO MDW.SI.Agendia
    FROM MDW.BR.Agendia g WITH (NOLOCK) 
    CROSS APPLY (
        VALUES 
            ('MP', CASE WHEN g.[Tests Ordered] LIKE '%MP%' THEN 1 ELSE 0 END),
            ('BP', CASE WHEN g.[Tests Ordered] LIKE '%BP%' THEN 1 ELSE 0 END),
            ('ER', CASE WHEN g.[Tests Ordered] LIKE '%ER%' THEN 1 ELSE 0 END),
            ('PR', CASE WHEN g.[Tests Ordered] LIKE '%PR%' THEN 1 ELSE 0 END),
            ('HER2', CASE WHEN g.[Tests Ordered] LIKE '%HER2%' THEN 1 ELSE 0 END)
    ) AS bm(Biomarker, IsMatch)
    WHERE bm.IsMatch = 1


-- Recommended indexes for further optimization
 --CREATE NONCLUSTERED INDEX IX_Agendia_TestsOrdered ON MDW.BR.Agendia([Tests Ordered]) INCLUDE ([TRF Req ID]);
 --CREATE NONCLUSTERED INDEX IX_ucl_Location_Name_RefLab ON SI.ucl_Location(LocationName, RefLab) INCLUDE (LocationZip, LocID);
 --CREATE NONCLUSTERED INDEX IX_ucl_Provider_NPI_RefLab ON SI.ucl_Provider(NPI, RefLab) INCLUDE (FullName, LastName, FirstName);
 --CREATE NONCLUSTERED INDEX IX_ucl_RawResult_Result_RefLab_Biomarker ON SI.ucl_RawResult(rawresult, RefLab, Biomarker) INCLUDE (RawResult_txopm, RawResult_Viz_txopm);













-------commented below script for optimization----

--drop table if exists MDW.SI.MDW_Std_AgendiaDT
----insert into MDW.SI.MDW_Std_AgendiaDT
--Select distinct 
--       'Agendia'[ReferenceLab]
--      ,g.[Source Name] [InputFile]
--      ,g.[TRF Req ID] [AccessionNumber]
--      ,g.[TRF Req ID] [AccessionNumber_TXO]
--      ,g.[Report Type] [ReportType]
--      ,cast(g.[Created Date] as date) [OrderDate]   
--      ,cast(g.[created date] as date) [OrderDate_txopm]
--      ,cast(g.[Collection Date] as date) [CollectionDate_normal]
--      ,NULL [CollectionDate_tumor]
--	  ,cast(g.[Accessioned Date] as date) [ReceiveDate_normal]
--	  ,NULL[ReceiveDate_tumor]
--      ,NULL [ApproveDate]
--      ,cast(g.[Actual Report Date] as date) [ReportDate]
--      ,cast(g.[Actual Report Date] as date) [ApproveOrReportDate_txopm]
--      ,UPPER(g.[Patient Full Name]) [PatientFullName_txopm]
--      ,g.[Patient Full Name] [PatientFullName]
--      ,RIGHT(g.[Patient Full Name] , LEN(g.[Patient Full Name] ) - CHARINDEX(' ', g.[Patient Full Name] )) [PatientLastName]
--      ,LEFT(g.[Patient Full Name], CHARINDEX(' ', g.[Patient Full Name]) - 1) [PatientFirstName]
--      ,NULL [PatientMiddleName]
--      ,g.MRN [MRN]
--      ,cast(g.[Date Of Birth] as date) [DOB]
--      ,g.Gender [Gender]
--      ,NULL[CancerType_txopm]
--      ,CASE 
--        WHEN CHARINDEX(' ', [ICD-10 Code]) > 0 
--        THEN LTRIM(SUBSTRING([ICD-10 Code], CHARINDEX(' ', [ICD-10 Code]) + 1, LEN([ICD-10 Code])))
--        ELSE NULL
--    END [Diagnosis]
--      ,CASE 
--        WHEN CHARINDEX(' ', [ICD-10 Code]) > 0 
--        THEN LEFT([ICD-10 Code], CHARINDEX(' ', [ICD-10 Code]) - 1)
--        ELSE [ICD-10 Code]
--    END [DiagnosisCode_txopm]
--      ,NULL [Lineage]
--      ,g.[Location Comments] [PrimaryTumorSite]
--      ,NULL [PanelName]
--      ,[Tests Ordered] [TestName]
--      ,Case when g.[Tests Ordered] like '%MP%' then 'MP' end as [Biomarker]
--      ,HM.Biomarker_HUGO_txopm [Biomarker_HUGO_txopm]
--      ,HM.[BiomarkerType_txopm]
--      ,g.[MP Result] [RawResult]    
--      ,urr.[RawResult_txopm]
--      ,urr.[RawResult_Viz_txopm]
--      ,NULL [DNAAlteration]
--      ,NULL[DNAAlteration_txopm]
--      ,NULL [ProteinAlteration]
--      ,NULL[ProteinAlteration_3LC_txopm]
--      ,NULL[ProteinAlteration_1LC_txopm]
--      ,NULL [VariantOrigin]
--      ,NULL [ClinicalSignificance]   
--      ,NULL [ClinicalTier]
--      ,NULL[ClinicalTier_LOE]
--      ,NULL [ClinicalSignificance_txopm]
--      ,NULL [ClinicalTier_txopm]
--	  ,NULL [Interpretation]
--      ,NULL [VariantType]
--      ,NULL [VariantType_txopm]
--      ,NULL [VariantDescription]
--      ,NULL[VariantDescription_txopm]
--      ,NULL [ReadDepth]
--      ,NULL [AlleleFrequency]
--      ,NULL [StartPositon_txopm]
--      ,NULL [StopPosition_txopm]
--      ,NULL [ReferenceAllele]
--      ,NULL [VariantAllele]
--      ,NULL [Position]
--      ,NULL [Exon]
--	  ,NULL[TMB_Tumor_Fraction]
--      ,NULL [TMB_Change_Per_MB]
--      ,NULL [MSI_Protein_Change]
--      ,NULL [IHC_PositiveScore]
--      ,NULL [IHC_TumorPurportionScore]
--      ,NULL [IHC_PercentImmuneCellStaining]
--      ,NULL [IHC_PercentTumorCellStaining]
--      ,g.[MP Result] [AdditionalTestResult_1_Measure]
--      ,g.[MP Index (Numeric)] [AdditionalTestResult_1_Value]               
--      ,g.[BP Result] [AdditionalTestResult_2_Measure]                  
--      ,g.[BluePrint HER2 Index] [AdditionalTestResult_2_Value]                  
--      ,g.[BluePrint Luminal Index] [AdditionalTestResult_3_Measure]                 
--      ,g.[BluePrint Basal Index] [AdditionalTestResult_3_Value]              
--      ,NULL [AdditionalTestResult_4_Measure]
--      ,NULL [AdditionalTestResult_4_Value]                  
--      ,NULL [AdditionalTestResult_5_Measure]              
--      ,NULL [AdditionalTestResult_5_Value]               
--      ,NULL [AdditionalTestResult_6_Measure]              
--      ,NULL [AdditionalTestResult_6_Value]             
--      ,NULL [AdditionalTestResult_7_Measure]               
--      ,NULL [AdditionalTestResult_7_Value]                  
--      ,NULL [Transcript_ID]
--      ,NULL [Protein_ID]
--      ,NULL [Chromosome]
--      ,NULL [ReferenceGenome]
--      ,g.Methodology [Methodology]
--      ,NULL [Technology]
--      ,NULL [Technology_txopm]
--      , NULL[SpecimenSite_normal]
--      ,NULL[SpecimenSite_tumor]
--	  ,NULL[SpecimenSite_normal_TXOPM]
--      ,NULL[SpecimenSite_tumor_TXOPM]
--      ,g.[Sample Type] [SpecimenType_normal]
--      ,NULL [SpecimenType_tumor]
--	  ,NULL [SpecimenType_normal_TXOPM]
--      ,NULL [SpecimenType_tumor_TXOPM]
--      ,g.[Surgical Pathology Block Number(s) ] [SpecimenID_normal]
--      ,NULL [SpecimenID_tumor]
--	  ,uPR.ProvID as OrderingPhysician_MDWID
--      ,uPR.NPI  [OrderingPhysicianNPI]
--      ,uPR.FullName [OrderingPhysicianFullName_txopm]
--      ,concat(g.[Ordering Physician  Last Name],g.[Ordering Physician  First Name]) [OrderingPhysicianFullName]
--      ,g.[Ordering Physician  Last Name] [OrderingPhysicianLastName]
--      ,g.[Ordering Physician  First Name] [OrderingPhysicianFirstName]
--      ,NULL [OrderingPhysicianMiddleName]
--	  ,NULL ReferringPhysician_MDWID
--      ,NULL [ReferringPhysicianNPI]
--      ,NULL [ReferringPhysicianFullName_txopm]
--      ,NULL [ReferringPhysicianFullName]
--      ,NULL [ReferringPhysicianLastName]
--      ,NULL [ReferringPhysicianFirstName]
--      ,NULL [ReferringPhysicianMiddleName]
--      ,uL.LocationName [LocationName]
--      ,UL.LocationZip [LocationZip]
--      ,UL.LocID [LocationIKM]
--      ,NULL [BenefitDrugs]
--      ,NULL [LackOfBenefitDrugs]
--      ,NULL [Notes_txopm]
--	  ,NULL [MDW_PatID] 
--      ,lower(concat(RIGHT(g.[Patient Full Name] , LEN(g.[Patient Full Name] ) - CHARINDEX(' ', g.[Patient Full Name] )),',',LEFT(g.[Patient Full Name], CHARINDEX(' ', g.[Patient Full Name]) - 1),'-',convert(varchar(8),cast(g.[Date Of Birth] as date),112))) [PatientKey]
--      ,NULL [PatientKeyMiddlename]
--      ,NULL [LoadID]
--      ,NULL [Staging_load_date]
--      ,g.[Source Name] [Staging_file_name]
--	  from MDW.BR.Agendia g
--	  left join SI.ucl_HUGO_Biomarker hm on HM.Biomarker='MP'
--	  left join si.ucl_Location uL on g.[Account  Account Name]=UL.LocationName and uL.RefLab='Agendia'
--	  left join si.ucl_Provider uPr on g.[Ordering Physician NPI]=uPR.NPI or (uPR.LastName=g.[Ordering Physician  Last Name] and uPR.FirstName=g.[Ordering Physician  First Name]) and uPr.RefLab='Agendia'
--	  left join si.ucl_RawResult urr on g.[MP Result]=urr.rawresult and urr.RefLab='Agendia'
--	  where [Tests Ordered] like '%MP%'

--	  union 
	  
--	  Select distinct 
--       'Agendia'[ReferenceLab]
--      ,g.[Source Name] [InputFile]
--      ,g.[TRF Req ID] [AccessionNumber]
--      ,g.[TRF Req ID] [AccessionNumber_TXO]
--      ,g.[Report Type] [ReportType]
--      ,cast(g.[Created Date] as date) [OrderDate]   
--      ,cast(g.[created date] as date) [OrderDate_txopm]
--      ,cast(g.[Collection Date] as date) [CollectionDate_normal]
--      ,NULL [CollectionDate_tumor]
--	  ,cast(g.[Accessioned Date] as date) [ReceiveDate_normal]
--	  ,NULL[ReceiveDate_tumor]
--      ,NULL [ApproveDate]
--      ,cast(g.[Actual Report Date] as date) [ReportDate]
--      ,cast(g.[Actual Report Date] as date) [ApproveOrReportDate_txopm]
--      ,g.[Patient Full Name] [PatientFullName_txopm]
--      ,g.[Patient Full Name] [PatientFullName]
--      ,RIGHT(g.[Patient Full Name] , LEN(g.[Patient Full Name] ) - CHARINDEX(' ', g.[Patient Full Name] )) [PatientLastName]
--      ,LEFT(g.[Patient Full Name], CHARINDEX(' ', g.[Patient Full Name]) - 1) [PatientFirstName]
--      ,NULL [PatientMiddleName]
--      ,g.MRN [MRN]
--      ,cast(g.[Date Of Birth] as date) [DOB]
--      ,g.Gender [Gender]
--      ,NULL[CancerType_txopm]
--      ,CASE 
--        WHEN CHARINDEX(' ', [ICD-10 Code]) > 0 
--        THEN LTRIM(SUBSTRING([ICD-10 Code], CHARINDEX(' ', [ICD-10 Code]) + 1, LEN([ICD-10 Code])))
--        ELSE NULL
--    END [Diagnosis]
--      ,CASE 
--        WHEN CHARINDEX(' ', [ICD-10 Code]) > 0 
--        THEN LEFT([ICD-10 Code], CHARINDEX(' ', [ICD-10 Code]) - 1)
--        ELSE [ICD-10 Code]
--    END [DiagnosisCode_txopm]
--      ,NULL [Lineage]
--      ,g.[Location Comments] [PrimaryTumorSite]
--      ,NULL [PanelName]
--      ,[Tests Ordered] [TestName]
--      ,Case when g.[Tests Ordered] like '%BP%' then 'BP' end as [Biomarker]
--      ,HM.Biomarker_HUGO_txopm [Biomarker_HUGO_txopm]
--      ,HM.[BiomarkerType_txopm]
--      ,g.[MP Result] [RawResult]    
--      ,urr.[RawResult_txopm]
--      ,urr.[RawResult_Viz_txopm]
--      ,NULL [DNAAlteration]
--      ,NULL[DNAAlteration_txopm]
--      ,NULL [ProteinAlteration]
--      ,NULL[ProteinAlteration_3LC_txopm]
--      ,NULL[ProteinAlteration_1LC_txopm]
--      ,NULL [VariantOrigin]
--      ,NULL [ClinicalSignificance]   
--      ,NULL [ClinicalTier]
--      ,NULL[ClinicalTier_LOE]
--      ,NULL [ClinicalSignificance_txopm]
--      ,NULL [ClinicalTier_txopm]
--	  ,NULL [Interpretation]
--      ,NULL [VariantType]
--      ,NULL [VariantType_txopm]
--      ,NULL [VariantDescription]
--      ,NULL[VariantDescription_txopm]
--      ,NULL [ReadDepth]
--      ,NULL [AlleleFrequency]
--      ,NULL [StartPositon_txopm]
--      ,NULL [StopPosition_txopm]
--      ,NULL [ReferenceAllele]
--      ,NULL [VariantAllele]
--      ,NULL [Position]
--      ,NULL [Exon]
--	  ,NULL[TMB_Tumor_Fraction]
--      ,NULL [TMB_Change_Per_MB]
--      ,NULL [MSI_Protein_Change]
--      ,NULL [IHC_PositiveScore]
--      ,NULL [IHC_TumorPurportionScore]
--      ,NULL [IHC_PercentImmuneCellStaining]
--      ,NULL [IHC_PercentTumorCellStaining]
--      ,g.[MP Result] [AdditionalTestResult_1_Measure]
--      ,g.[MP Index (Numeric)] [AdditionalTestResult_1_Value]               
--      ,g.[BP Result] [AdditionalTestResult_2_Measure]                  
--      ,g.[BluePrint HER2 Index] [AdditionalTestResult_2_Value]                  
--      ,g.[BluePrint Luminal Index] [AdditionalTestResult_3_Measure]                 
--      ,g.[BluePrint Basal Index] [AdditionalTestResult_3_Value]              
--      ,NULL [AdditionalTestResult_4_Measure]
--      ,NULL [AdditionalTestResult_4_Value]                  
--      ,NULL [AdditionalTestResult_5_Measure]              
--      ,NULL [AdditionalTestResult_5_Value]               
--      ,NULL [AdditionalTestResult_6_Measure]              
--      ,NULL [AdditionalTestResult_6_Value]             
--      ,NULL [AdditionalTestResult_7_Measure]               
--      ,NULL [AdditionalTestResult_7_Value]                  
--      ,NULL [Transcript_ID]
--      ,NULL [Protein_ID]
--      ,NULL [Chromosome]
--      ,NULL [ReferenceGenome]
--      ,g.Methodology [Methodology]
--      ,NULL [Technology]
--      ,NULL [Technology_txopm]
--      , NULL[SpecimenSite_normal]
--      ,NULL[SpecimenSite_tumor]
--	  ,NULL[SpecimenSite_normal_TXOPM]
--      ,NULL[SpecimenSite_tumor_TXOPM]
--      ,g.[Sample Type] [SpecimenType_normal]
--      ,NULL [SpecimenType_tumor]
--	  ,NULL [SpecimenType_normal_TXOPM]
--      ,NULL [SpecimenType_tumor_TXOPM]
--      ,g.[Surgical Pathology Block Number(s) ] [SpecimenID_normal]
--      ,NULL [SpecimenID_tumor]
--	  ,UPR.PROVID OrderingPhysician_MDWID
--      ,uPR.NPI  [OrderingPhysicianNPI]
--      ,uPR.FullName [OrderingPhysicianFullName_txopm]
--      ,concat(g.[Ordering Physician  Last Name],g.[Ordering Physician  First Name]) [OrderingPhysicianFullName]
--      ,g.[Ordering Physician  Last Name] [OrderingPhysicianLastName]
--      ,g.[Ordering Physician  First Name] [OrderingPhysicianFirstName]
--      ,NULL [OrderingPhysicianMiddleName]
--	  ,NULL referringPhysician_MDWID
--      ,NULL [ReferringPhysicianNPI]
--      ,NULL [ReferringPhysicianFullName_txopm]
--      ,NULL [ReferringPhysicianFullName]
--      ,NULL [ReferringPhysicianLastName]
--      ,NULL [ReferringPhysicianFirstName]
--      ,NULL [ReferringPhysicianMiddleName]
--      ,uL.LocationName [LocationName]
--      ,UL.LocationZip [LocationZip]
--      ,UL.LocID [LocationIKM]
--      ,NULL [BenefitDrugs]
--      ,NULL [LackOfBenefitDrugs]
--      ,NULL [Notes_txopm]
--	  ,NULL [MDW_PatID] 
--      ,lower(concat(RIGHT(g.[Patient Full Name] , LEN(g.[Patient Full Name] ) - CHARINDEX(' ', g.[Patient Full Name] )),',',LEFT(g.[Patient Full Name], CHARINDEX(' ', g.[Patient Full Name]) - 1),'-',convert(varchar(8),cast(g.[Date Of Birth] as date),112))) [PatientKey]
--      ,NULL [PatientKeyMiddlename]
--      ,NULL [LoadID]
--      ,NULL [Staging_load_date]
--      ,g.[Source Name] [Staging_file_name]
--	  from MDW.BR.Agendia g
--	  left join SI.ucl_HUGO_Biomarker hm on HM.Biomarker='BP'
--	  left join si.ucl_Location uL on g.[Account  Account Name]=UL.LocationName and uL.RefLab='Agendia'
--	  left join si.ucl_Provider uPr on g.[Ordering Physician NPI]=uPR.NPI or (uPR.LastName=g.[Ordering Physician  Last Name] and uPR.FirstName=g.[Ordering Physician  First Name]) and uPr.RefLab='Agendia'
--	  left join si.ucl_RawResult urr on g.[MP Result]=urr.rawresult and urr.RefLab='Agendia' and urr.Biomarker='BP'
--	  where [Tests Ordered] like '%BP%'

--	  union
	  
--	  Select distinct 
--       'Agendia'[ReferenceLab]
--      ,g.[Source Name] [InputFile]
--      ,g.[TRF Req ID] [AccessionNumber]
--      ,g.[TRF Req ID] [AccessionNumber_TXO]
--      ,g.[Report Type] [ReportType]
--      ,cast(g.[Created Date] as date) [OrderDate]   
--      ,cast(g.[created date] as date) [OrderDate_txopm]
--      ,cast(g.[Collection Date] as date) [CollectionDate_normal]
--      ,NULL [CollectionDate_tumor]
--	  ,cast(g.[Accessioned Date] as date) [ReceiveDate_normal]
--	  ,NULL[ReceiveDate_tumor]
--      ,NULL [ApproveDate]
--      ,cast(g.[Actual Report Date] as date) [ReportDate]
--      ,cast(g.[Actual Report Date] as date) [ApproveOrReportDate_txopm]
--      ,g.[Patient Full Name] [PatientFullName_txopm]
--      ,g.[Patient Full Name] [PatientFullName]
--      ,RIGHT(g.[Patient Full Name] , LEN(g.[Patient Full Name] ) - CHARINDEX(' ', g.[Patient Full Name] )) [PatientLastName]
--      ,LEFT(g.[Patient Full Name], CHARINDEX(' ', g.[Patient Full Name]) - 1) [PatientFirstName]
--      ,NULL [PatientMiddleName]
--      ,g.MRN [MRN]
--      ,cast(g.[Date Of Birth] as date) [DOB]
--      ,g.Gender [Gender]
--      ,NULL[CancerType_txopm]
--      ,CASE 
--        WHEN CHARINDEX(' ', [ICD-10 Code]) > 0 
--        THEN LTRIM(SUBSTRING([ICD-10 Code], CHARINDEX(' ', [ICD-10 Code]) + 1, LEN([ICD-10 Code])))
--        ELSE NULL
--    END [Diagnosis]
--      ,CASE 
--        WHEN CHARINDEX(' ', [ICD-10 Code]) > 0 
--        THEN LEFT([ICD-10 Code], CHARINDEX(' ', [ICD-10 Code]) - 1)
--        ELSE [ICD-10 Code]
--    END [DiagnosisCode_txopm]
--      ,NULL [Lineage]
--      ,g.[Location Comments] [PrimaryTumorSite]
--      ,NULL [PanelName]
--      ,[Tests Ordered] [TestName]
--      ,Case when g.[Tests Ordered] like '%ER%' then 'ER' end as [Biomarker]
--      ,HM.Biomarker_HUGO_txopm [Biomarker_HUGO_txopm]
--      ,HM.[BiomarkerType_txopm]
--      ,g.[MP Result] [RawResult]    
--      ,urr.[RawResult_txopm]
--      ,urr.[RawResult_Viz_txopm]
--      ,NULL [DNAAlteration]
--      ,NULL[DNAAlteration_txopm]
--      ,NULL [ProteinAlteration]
--      ,NULL[ProteinAlteration_3LC_txopm]
--      ,NULL[ProteinAlteration_1LC_txopm]
--      ,NULL [VariantOrigin]
--      ,NULL [ClinicalSignificance]   
--      ,NULL [ClinicalTier]
--      ,NULL[ClinicalTier_LOE]
--      ,NULL [ClinicalSignificance_txopm]
--      ,NULL [ClinicalTier_txopm]
--	  ,NULL [Interpretation]
--      ,NULL [VariantType]
--      ,NULL [VariantType_txopm]
--      ,NULL [VariantDescription]
--      ,NULL[VariantDescription_txopm]
--      ,NULL [ReadDepth]
--      ,NULL [AlleleFrequency]
--      ,NULL [StartPositon_txopm]
--      ,NULL [StopPosition_txopm]
--      ,NULL [ReferenceAllele]
--      ,NULL [VariantAllele]
--      ,NULL [Position]
--      ,NULL [Exon]
--	  ,NULL[TMB_Tumor_Fraction]
--      ,NULL [TMB_Change_Per_MB]
--      ,NULL [MSI_Protein_Change]
--      ,NULL [IHC_PositiveScore]
--      ,NULL [IHC_TumorPurportionScore]
--      ,NULL [IHC_PercentImmuneCellStaining]
--      ,NULL [IHC_PercentTumorCellStaining]
--      ,g.[MP Result] [AdditionalTestResult_1_Measure]
--      ,g.[MP Index (Numeric)] [AdditionalTestResult_1_Value]               
--      ,g.[BP Result] [AdditionalTestResult_2_Measure]                  
--      ,g.[BluePrint HER2 Index] [AdditionalTestResult_2_Value]                  
--      ,g.[BluePrint Luminal Index] [AdditionalTestResult_3_Measure]                 
--      ,g.[BluePrint Basal Index] [AdditionalTestResult_3_Value]              
--      ,NULL [AdditionalTestResult_4_Measure]
--      ,NULL [AdditionalTestResult_4_Value]                  
--      ,NULL [AdditionalTestResult_5_Measure]              
--      ,NULL [AdditionalTestResult_5_Value]               
--      ,NULL [AdditionalTestResult_6_Measure]              
--      ,NULL [AdditionalTestResult_6_Value]             
--      ,NULL [AdditionalTestResult_7_Measure]               
--      ,NULL [AdditionalTestResult_7_Value]                  
--      ,NULL [Transcript_ID]
--      ,NULL [Protein_ID]
--      ,NULL [Chromosome]
--      ,NULL [ReferenceGenome]
--      ,g.Methodology [Methodology]
--      ,NULL [Technology]
--      ,NULL [Technology_txopm]
--      , NULL[SpecimenSite_normal]
--      ,NULL[SpecimenSite_tumor]
--	  ,NULL[SpecimenSite_normal_TXOPM]
--      ,NULL[SpecimenSite_tumor_TXOPM]
--      ,g.[Sample Type] [SpecimenType_normal]
--      ,NULL [SpecimenType_tumor]
--	  ,NULL [SpecimenType_normal_TXOPM]
--      ,NULL [SpecimenType_tumor_TXOPM]
--      ,g.[Surgical Pathology Block Number(s) ] [SpecimenID_normal]
--      ,NULL [SpecimenID_tumor]
--	  ,uPR.ProvID OrderingPhycian_MDWID
--      ,uPR.NPI  [OrderingPhysicianNPI]
--      ,uPR.FullName [OrderingPhysicianFullName_txopm]
--      ,concat(g.[Ordering Physician  Last Name],g.[Ordering Physician  First Name]) [OrderingPhysicianFullName]
--      ,g.[Ordering Physician  Last Name] [OrderingPhysicianLastName]
--      ,g.[Ordering Physician  First Name] [OrderingPhysicianFirstName]
--      ,NULL [OrderingPhysicianMiddleName]
--	  ,NULL ReferringPhysician_MDWID
--      ,NULL [ReferringPhysicianNPI]
--      ,NULL [ReferringPhysicianFullName_txopm]
--      ,NULL [ReferringPhysicianFullName]
--      ,NULL [ReferringPhysicianLastName]
--      ,NULL [ReferringPhysicianFirstName]
--      ,NULL [ReferringPhysicianMiddleName]
--      ,uL.LocationName [LocationName]
--      ,UL.LocationZip [LocationZip]
--      ,UL.LocID [LocationIKM]
--      ,NULL [BenefitDrugs]
--      ,NULL [LackOfBenefitDrugs]
--      ,NULL [Notes_txopm]
--	  ,NULL [MDW_PatID] 
--      ,lower(concat(RIGHT(g.[Patient Full Name] , LEN(g.[Patient Full Name] ) - CHARINDEX(' ', g.[Patient Full Name] )),',',LEFT(g.[Patient Full Name], CHARINDEX(' ', g.[Patient Full Name]) - 1),'-',convert(varchar(8),cast(g.[Date Of Birth] as date),112))) [PatientKey]
--      ,NULL [PatientKeyMiddlename]
--      ,NULL [LoadID]
--      ,NULL [Staging_load_date]
--      ,g.[Source Name] [Staging_file_name]
--	  from MDW.BR.Agendia g
--	  left join SI.ucl_HUGO_Biomarker hm on HM.Biomarker='ER'
--	  left join si.ucl_Location uL on g.[Account  Account Name]=UL.LocationName and uL.RefLab='Agendia'
--	  left join si.ucl_Provider uPr on g.[Ordering Physician NPI]=uPR.NPI or (uPR.LastName=g.[Ordering Physician  Last Name] and uPR.FirstName=g.[Ordering Physician  First Name]) and uPr.RefLab='Agendia'
--	  left join si.ucl_RawResult urr on g.[MP Result]=urr.rawresult and urr.RefLab='Agendia' and urr.Biomarker = 'ER'
--	  where [Tests Ordered] like '%ER%'

--	  union
	  
--	  Select distinct 
--       'Agendia'[ReferenceLab]
--      ,g.[Source Name] [InputFile]
--      ,g.[TRF Req ID] [AccessionNumber]
--      ,g.[TRF Req ID] [AccessionNumber_TXO]
--      ,g.[Report Type] [ReportType]
--      ,cast(g.[Created Date] as date) [OrderDate]   
--      ,cast(g.[created date] as date) [OrderDate_txopm]
--      ,cast(g.[Collection Date] as date) [CollectionDate_normal]
--      ,NULL [CollectionDate_tumor]
--	  ,cast(g.[Accessioned Date] as date) [ReceiveDate_normal]
--	  ,NULL[ReceiveDate_tumor]
--      ,NULL [ApproveDate]
--      ,cast(g.[Actual Report Date] as date) [ReportDate]
--      ,cast(g.[Actual Report Date] as date) [ApproveOrReportDate_txopm]
--      ,g.[Patient Full Name] [PatientFullName_txopm]
--      ,g.[Patient Full Name] [PatientFullName]
--      ,RIGHT(g.[Patient Full Name] , LEN(g.[Patient Full Name] ) - CHARINDEX(' ', g.[Patient Full Name] )) [PatientLastName]
--      ,LEFT(g.[Patient Full Name], CHARINDEX(' ', g.[Patient Full Name]) - 1) [PatientFirstName]
--      ,NULL [PatientMiddleName]
--      ,g.MRN [MRN]
--      ,cast(g.[Date Of Birth] as date) [DOB]
--      ,g.Gender [Gender]
--      ,NULL[CancerType_txopm]
--      ,CASE 
--        WHEN CHARINDEX(' ', [ICD-10 Code]) > 0 
--        THEN LTRIM(SUBSTRING([ICD-10 Code], CHARINDEX(' ', [ICD-10 Code]) + 1, LEN([ICD-10 Code])))
--        ELSE NULL
--    END [Diagnosis]
--      ,CASE 
--        WHEN CHARINDEX(' ', [ICD-10 Code]) > 0 
--        THEN LEFT([ICD-10 Code], CHARINDEX(' ', [ICD-10 Code]) - 1)
--        ELSE [ICD-10 Code]
--    END [DiagnosisCode_txopm]
--      ,NULL [Lineage]
--      ,g.[Location Comments] [PrimaryTumorSite]
--      ,NULL [PanelName]
--      ,[Tests Ordered] [TestName]
--      ,Case when g.[Tests Ordered] like '%PR%' then 'PR' end as [Biomarker]
--      ,HM.Biomarker_HUGO_txopm [Biomarker_HUGO_txopm]
--      ,HM.[BiomarkerType_txopm]
--      ,g.[MP Result] [RawResult]    
--      ,urr.[RawResult_txopm]
--      ,urr.[RawResult_Viz_txopm]
--      ,NULL [DNAAlteration]
--      ,NULL[DNAAlteration_txopm]
--      ,NULL [ProteinAlteration]
--      ,NULL[ProteinAlteration_3LC_txopm]
--      ,NULL[ProteinAlteration_1LC_txopm]
--      ,NULL [VariantOrigin]
--      ,NULL [ClinicalSignificance]   
--      ,NULL [ClinicalTier]
--      ,NULL[ClinicalTier_LOE]
--      ,NULL [ClinicalSignificance_txopm]
--      ,NULL [ClinicalTier_txopm]
--	  ,NULL [Interpretation]
--      ,NULL [VariantType]
--      ,NULL [VariantType_txopm]
--      ,NULL [VariantDescription]
--      ,NULL[VariantDescription_txopm]
--      ,NULL [ReadDepth]
--      ,NULL [AlleleFrequency]
--      ,NULL [StartPositon_txopm]
--      ,NULL [StopPosition_txopm]
--      ,NULL [ReferenceAllele]
--      ,NULL [VariantAllele]
--      ,NULL [Position]
--      ,NULL [Exon]
--	  ,NULL[TMB_Tumor_Fraction]
--      ,NULL [TMB_Change_Per_MB]
--      ,NULL [MSI_Protein_Change]
--      ,NULL [IHC_PositiveScore]
--      ,NULL [IHC_TumorPurportionScore]
--      ,NULL [IHC_PercentImmuneCellStaining]
--      ,NULL [IHC_PercentTumorCellStaining]
--      ,g.[MP Result] [AdditionalTestResult_1_Measure]
--      ,g.[MP Index (Numeric)] [AdditionalTestResult_1_Value]               
--      ,g.[BP Result] [AdditionalTestResult_2_Measure]                  
--      ,g.[BluePrint HER2 Index] [AdditionalTestResult_2_Value]                  
--      ,g.[BluePrint Luminal Index] [AdditionalTestResult_3_Measure]                 
--      ,g.[BluePrint Basal Index] [AdditionalTestResult_3_Value]              
--      ,NULL [AdditionalTestResult_4_Measure]
--      ,NULL [AdditionalTestResult_4_Value]                  
--      ,NULL [AdditionalTestResult_5_Measure]              
--      ,NULL [AdditionalTestResult_5_Value]               
--      ,NULL [AdditionalTestResult_6_Measure]              
--      ,NULL [AdditionalTestResult_6_Value]             
--      ,NULL [AdditionalTestResult_7_Measure]               
--      ,NULL [AdditionalTestResult_7_Value]                  
--      ,NULL [Transcript_ID]
--      ,NULL [Protein_ID]
--      ,NULL [Chromosome]
--      ,NULL [ReferenceGenome]
--      ,g.Methodology [Methodology]
--      ,NULL [Technology]
--      ,NULL [Technology_txopm]
--      , NULL[SpecimenSite_normal]
--      ,NULL[SpecimenSite_tumor]
--	  ,NULL[SpecimenSite_normal_TXOPM]
--      ,NULL[SpecimenSite_tumor_TXOPM]
--      ,g.[Sample Type] [SpecimenType_normal]
--      ,NULL [SpecimenType_tumor]
--	  ,NULL [SpecimenType_normal_TXOPM]
--      ,NULL [SpecimenType_tumor_TXOPM]
--      ,g.[Surgical Pathology Block Number(s) ] [SpecimenID_normal]
--      ,NULL [SpecimenID_tumor]
--	  ,uPR.ProvID OrderingPhysician_MDWID
--      ,uPR.NPI  [OrderingPhysicianNPI]
--      ,uPR.FullName [OrderingPhysicianFullName_txopm]
--      ,concat(g.[Ordering Physician  Last Name],g.[Ordering Physician  First Name]) [OrderingPhysicianFullName]
--      ,g.[Ordering Physician  Last Name] [OrderingPhysicianLastName]
--      ,g.[Ordering Physician  First Name] [OrderingPhysicianFirstName]
--      ,NULL [OrderingPhysicianMiddleName]
--	  ,Null ReferringPhysician_MDWID
--      ,NULL [ReferringPhysicianNPI]
--      ,NULL [ReferringPhysicianFullName_txopm]
--      ,NULL [ReferringPhysicianFullName]
--      ,NULL [ReferringPhysicianLastName]
--      ,NULL [ReferringPhysicianFirstName]
--      ,NULL [ReferringPhysicianMiddleName]
--      ,uL.LocationName [LocationName]
--      ,UL.LocationZip [LocationZip]
--      ,UL.LocID [LocationIKM]
--      ,NULL [BenefitDrugs]
--      ,NULL [LackOfBenefitDrugs]
--      ,NULL [Notes_txopm]
--	  ,NULL [MDW_PatID] 
--      ,lower(concat(RIGHT(g.[Patient Full Name] , LEN(g.[Patient Full Name] ) - CHARINDEX(' ', g.[Patient Full Name] )),',',LEFT(g.[Patient Full Name], CHARINDEX(' ', g.[Patient Full Name]) - 1),'-',convert(varchar(8),cast(g.[Date Of Birth] as date),112))) [PatientKey]
--      ,NULL [PatientKeyMiddlename]
--      ,NULL [LoadID]
--      ,NULL [Staging_load_date]
--      ,g.[Source Name] [Staging_file_name]
--	  from MDW.BR.Agendia g
--	  left join SI.ucl_HUGO_Biomarker hm on HM.Biomarker='PR'
--	  left join si.ucl_Location uL on g.[Account  Account Name]=UL.LocationName and uL.RefLab='Agendia'
--	  left join si.ucl_Provider uPr on g.[Ordering Physician NPI]=uPR.NPI or (uPR.LastName=g.[Ordering Physician  Last Name] and uPR.FirstName=g.[Ordering Physician  First Name]) and uPr.RefLab='Agendia'
--	  left join si.ucl_RawResult urr on g.[MP Result]=urr.rawresult and urr.RefLab='Agendia' and urr.Biomarker='PR'
--	  where [Tests Ordered] like '%PR%'
	  
--	  union

--	  Select distinct 
--       'Agendia'[ReferenceLab]
--      ,g.[Source Name] [InputFile]
--      ,g.[TRF Req ID] [AccessionNumber]
--      ,g.[TRF Req ID] [AccessionNumber_TXO]
--      ,g.[Report Type] [ReportType]
--      ,cast(g.[Created Date] as date) [OrderDate]   
--      ,cast(g.[created date] as date) [OrderDate_txopm]
--      ,cast(g.[Collection Date] as date) [CollectionDate_normal]
--      ,NULL [CollectionDate_tumor]
--	  ,cast(g.[Accessioned Date] as date) [ReceiveDate_normal]
--	  ,NULL[ReceiveDate_tumor]
--      ,NULL [ApproveDate]
--      ,cast(g.[Actual Report Date] as date) [ReportDate]
--      ,cast(g.[Actual Report Date] as date) [ApproveOrReportDate_txopm]
--      ,g.[Patient Full Name] [PatientFullName_txopm]
--      ,g.[Patient Full Name] [PatientFullName]
--      ,RIGHT(g.[Patient Full Name] , LEN(g.[Patient Full Name] ) - CHARINDEX(' ', g.[Patient Full Name] )) [PatientLastName]
--      ,LEFT(g.[Patient Full Name], CHARINDEX(' ', g.[Patient Full Name]) - 1) [PatientFirstName]
--      ,NULL [PatientMiddleName]
--      ,g.MRN [MRN]
--      ,cast(g.[Date Of Birth] as date) [DOB]
--      ,g.Gender [Gender]
--      ,NULL[CancerType_txopm]
--      ,CASE 
--        WHEN CHARINDEX(' ', [ICD-10 Code]) > 0 
--        THEN LTRIM(SUBSTRING([ICD-10 Code], CHARINDEX(' ', [ICD-10 Code]) + 1, LEN([ICD-10 Code])))
--        ELSE NULL
--    END [Diagnosis]
--      ,CASE 
--        WHEN CHARINDEX(' ', [ICD-10 Code]) > 0 
--        THEN LEFT([ICD-10 Code], CHARINDEX(' ', [ICD-10 Code]) - 1)
--        ELSE [ICD-10 Code]
--    END [DiagnosisCode_txopm]
--      ,NULL [Lineage]
--      ,g.[Location Comments] [PrimaryTumorSite]
--      ,NULL [PanelName]
--      ,[Tests Ordered] [TestName]
--      ,Case when g.[Tests Ordered] like '%HER2%' then 'HER2' end as [Biomarker]
--      ,HM.Biomarker_HUGO_txopm [Biomarker_HUGO_txopm]
--      ,HM.[BiomarkerType_txopm]
--      ,g.[MP Result] [RawResult]    
--      ,urr.[RawResult_txopm]
--      ,urr.[RawResult_Viz_txopm]
--      ,NULL [DNAAlteration]
--      ,NULL[DNAAlteration_txopm]
--      ,NULL [ProteinAlteration]
--      ,NULL[ProteinAlteration_3LC_txopm]
--      ,NULL[ProteinAlteration_1LC_txopm]
--      ,NULL [VariantOrigin]
--      ,NULL [ClinicalSignificance]   
--      ,NULL [ClinicalTier]
--      ,NULL[ClinicalTier_LOE]
--      ,NULL [ClinicalSignificance_txopm]
--      ,NULL [ClinicalTier_txopm]
--	  ,NULL [Interpretation]
--      ,NULL [VariantType]
--      ,NULL [VariantType_txopm]
--      ,NULL [VariantDescription]
--      ,NULL[VariantDescription_txopm]
--      ,NULL [ReadDepth]
--      ,NULL [AlleleFrequency]
--      ,NULL [StartPositon_txopm]
--      ,NULL [StopPosition_txopm]
--      ,NULL [ReferenceAllele]
--      ,NULL [VariantAllele]
--      ,NULL [Position]
--      ,NULL [Exon]
--	  ,NULL[TMB_Tumor_Fraction]
--      ,NULL [TMB_Change_Per_MB]
--      ,NULL [MSI_Protein_Change]
--      ,NULL [IHC_PositiveScore]
--      ,NULL [IHC_TumorPurportionScore]
--      ,NULL [IHC_PercentImmuneCellStaining]
--      ,NULL [IHC_PercentTumorCellStaining]
--      ,g.[MP Result] [AdditionalTestResult_1_Measure]
--      ,g.[MP Index (Numeric)] [AdditionalTestResult_1_Value]               
--      ,g.[BP Result] [AdditionalTestResult_2_Measure]                  
--      ,g.[BluePrint HER2 Index] [AdditionalTestResult_2_Value]                  
--      ,g.[BluePrint Luminal Index] [AdditionalTestResult_3_Measure]                 
--      ,g.[BluePrint Basal Index] [AdditionalTestResult_3_Value]              
--      ,NULL [AdditionalTestResult_4_Measure]
--      ,NULL [AdditionalTestResult_4_Value]                  
--      ,NULL [AdditionalTestResult_5_Measure]              
--      ,NULL [AdditionalTestResult_5_Value]               
--      ,NULL [AdditionalTestResult_6_Measure]              
--      ,NULL [AdditionalTestResult_6_Value]             
--      ,NULL [AdditionalTestResult_7_Measure]               
--      ,NULL [AdditionalTestResult_7_Value]                  
--      ,NULL [Transcript_ID]
--      ,NULL [Protein_ID]
--      ,NULL [Chromosome]
--      ,NULL [ReferenceGenome]
--      ,g.Methodology [Methodology]
--      ,NULL [Technology]
--      ,NULL [Technology_txopm]
--      , NULL[SpecimenSite_normal]
--      ,NULL[SpecimenSite_tumor]
--	  ,NULL[SpecimenSite_normal_TXOPM]
--      ,NULL[SpecimenSite_tumor_TXOPM]
--      ,g.[Sample Type] [SpecimenType_normal]
--      ,NULL [SpecimenType_tumor]
--	  ,NULL [SpecimenType_normal_TXOPM]
--      ,NULL [SpecimenType_tumor_TXOPM]
--      ,g.[Surgical Pathology Block Number(s) ] [SpecimenID_normal]
--      ,NULL [SpecimenID_tumor]
--	  ,uPR.ProvID OrderingPhysician_MDWID
--      ,uPR.NPI  [OrderingPhysicianNPI]
--      ,uPR.FullName [OrderingPhysicianFullName_txopm]
--      ,concat(g.[Ordering Physician  Last Name],g.[Ordering Physician  First Name]) [OrderingPhysicianFullName]
--      ,g.[Ordering Physician  Last Name] [OrderingPhysicianLastName]
--      ,g.[Ordering Physician  First Name] [OrderingPhysicianFirstName]
--      ,NULL [OrderingPhysicianMiddleName]
--	  ,NULL ReferringPhysician_MDWID
--      ,NULL [ReferringPhysicianNPI]
--      ,NULL [ReferringPhysicianFullName_txopm]
--      ,NULL [ReferringPhysicianFullName]
--      ,NULL [ReferringPhysicianLastName]
--      ,NULL [ReferringPhysicianFirstName]
--      ,NULL [ReferringPhysicianMiddleName]
--      ,uL.LocationName [LocationName]
--      ,UL.LocationZip [LocationZip]
--      ,UL.LocID [LocationIKM]
--      ,NULL [BenefitDrugs]
--      ,NULL [LackOfBenefitDrugs]
--      ,NULL [Notes_txopm]
--	  ,NULL [MDW_PatID] 
--      ,lower(concat(RIGHT(g.[Patient Full Name] , LEN(g.[Patient Full Name] ) - CHARINDEX(' ', g.[Patient Full Name] )),',',LEFT(g.[Patient Full Name], CHARINDEX(' ', g.[Patient Full Name]) - 1),'-',convert(varchar(8),cast(g.[Date Of Birth] as date),112))) [PatientKey]
--      ,NULL [PatientKeyMiddlename]
--      ,NULL [LoadID]
--      ,NULL [Staging_load_date]
--      ,g.[Source Name] [Staging_file_name]
--	  from MDW.BR.Agendia g
--	  left join SI.ucl_HUGO_Biomarker hm on HM.Biomarker='HER2'
--	  left join si.ucl_Location uL on g.[Account  Account Name]=UL.LocationName and uL.RefLab='Agendia'
--	  left join si.ucl_Provider uPr on g.[Ordering Physician NPI]=uPR.NPI or (uPR.LastName=g.[Ordering Physician  Last Name] and uPR.FirstName=g.[Ordering Physician  First Name]) and uPr.RefLab='Agendia'
--	  left join si.ucl_RawResult urr on g.[MP Result]=urr.rawresult and urr.RefLab='Agendia' and urr.Biomarker='HER2'
--	  where [Tests Ordered] like '%HER2%'

	  
