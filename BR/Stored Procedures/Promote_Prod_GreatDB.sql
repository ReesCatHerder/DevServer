
CREATE PROC [BR].[Promote_Prod_GreatDB]
AS
--Column structure is updated according to the Data Dictionary in path:\\10.255.249.30\PM_Data\Precision Medicine BI\12_MDW Refresh\Data Dictionary\MDW_DataDictionary and Layout_072025_V2 1.xlsx

/*
Date Modified: 10/9/2025
Modified By: Rees
Modificaations: Added UCL Tables: RawResult, Provider - referring, Location, Standard Format

Modifided By: SOM
Modified Date: 10/16/2025
Modifications: OPtimized Query, Standard Format Implementation,Created Index on Joining Keys,Removed OrderingPhysician_MDWID Mapping to removed redundency.
*/

--drop table if exists MDW.SI.MDW_Std_GreatDB
drop table if exists  MDW.SI.MDW_Std_GreatDB
	select
	Cast(a.ReferenceLab as varchar(100)) as ReferenceLab,
Cast(a.InputFile as varchar(1000)) as InputFile,
Cast(a.AccessionNumber as varchar(100)) as AccessionNumber,
Cast(a.AccessionNumber_TXO as varchar(100)) as AccessionNumber_TXO,
Cast(a.ReportType as varchar(100)) as ReportType,
Cast(a.OrderDate as date) as OrderDate,
Cast(a.OrderDate_txopm as date) as OrderDate_txopm,
Cast(a.CollectionDate_normal as date) as CollectionDate_normal,
Cast(a.CollectionDate_tumor as date) as CollectionDate_tumor,
Cast(a.ReceiveDate_normal as date) as ReceiveDate_normal,
Cast(a.ReceiveDate_tumor as date) as ReceiveDate_tumor,
Cast(a.ApproveDate as date) as ApproveDate,
Cast(a.ReportDate as date) as ReportDate,
Cast(a.ApproveOrReportDate_txopm as date) as ApproveOrReportDate_txopm,
Cast(a.PatientFullName_txopm as varchar(800)) as PatientFullName_txopm,
Cast(a.PatientFullName as varchar(100)) as PatientFullName,
Cast(a.PatientLastName as varchar(150)) as PatientLastName,
Cast(a.PatientFirstName as varchar(100)) as PatientFirstName,
Cast(a.PatientMiddleName as varchar(50)) as PatientMiddleName,
Cast(a.MRN as varchar(50)) as MRN,
Cast(a.DOB as date) as DOB,
Cast(a.Gender as varchar(15)) as Gender,
Cast(a.CancerType_txopm as varchar(50)) as CancerType_txopm,
Cast(a.Diagnosis as varchar(100)) as Diagnosis,
Cast(a.DiagnosisCode_txopm as varchar(300)) as DiagnosisCode_txopm,
Cast(a.Lineage as varchar(500)) as Lineage,
Cast(a.PrimaryTumorSite as varchar(100)) as PrimaryTumorSite,
Cast(a.PanelName as varchar(250)) as PanelName,
Cast(a.TestName as varchar(250)) as TestName,
Cast(a.Biomarker as varchar(300)) as Biomarker,
Cast(a.Biomarker_HUGO_txopm as varchar(100)) as Biomarker_HUGO_txopm,
Cast(a.BiomarkerType_txopm as varchar(20)) as BiomarkerType_txopm,
Cast(a.RawResult as varchar(200)) as RawResult,
Cast(a.RawResult_txopm as varchar(75)) as RawResult_txopm,
NULL as RawResult_Viz_txopm,
Cast(a.DNAAlteration as varchar(150)) as DNAAlteration,
Cast(a.DNAAlteration_txopm as varchar(200)) as DNAAlteration_txopm,
Cast(a.ProteinAlteration as varchar(100)) as ProteinAlteration,
Cast(a.ProteinAlteration_3LC_txopm as varchar(50)) as ProteinAlteration_3LC_txopm,
Cast(a.ProteinAlteration_1LC_txopm as varchar(50)) as ProteinAlteration_1LC_txopm,
Cast(a.VariantOrigin as varchar(200)) as VariantOrigin,
Cast(a.ClinicalSignificance as varchar(500)) as ClinicalSignificance,
Cast(a.ClinicalTier as varchar(150)) as ClinicalTier,
Cast(a.ClinicalTier_LOE as varchar(300)) as ClinicalTier_LOE,
Cast(a.ClinicalSignificance_txopm as varchar(150)) as ClinicalSignificance_txopm,
Cast(a.ClinicalTier_txopm as varchar(300)) as ClinicalTier_txopm,
Cast(a.Interpretation as varchar(MAX)) as Interpretation,
Cast(a.VariantType as varchar(200)) as VariantType,
Cast(a.VariantType_txopm as varchar(80)) as VariantType_txopm,
Cast(a.VariantDescription as varchar(1000)) as VariantDescription,
Cast(a.VariantDescription_txopm as varchar(1000)) as VariantDescription_txopm,
Cast(a.ReadDepth as varchar(800)) as ReadDepth,
Cast(a.AlleleFrequency as varchar(300)) as AlleleFrequency,
Cast(a.StartPositon_txopm as varchar(500)) as StartPositon_txopm,
Cast(a.StopPosition_txopm as varchar(500)) as StopPosition_txopm,
Cast(a.ReferenceAllele as varchar(80)) as ReferenceAllele,
Cast(a.VariantAllele as varchar(80)) as VariantAllele,
Cast(a.Position as varchar(500)) as Position,
Cast(a.Exon as varchar(50)) as Exon,
Cast(a.TMB_Tumor_Fraction as varchar(50)) as TMB_Tumor_Fraction,
Cast(a.TMB_Change_Per_MB as varchar(50)) as TMB_Change_Per_MB,
Cast(a.MSI_Protein_Change as varchar(50)) as MSI_Protein_Change,
Cast(a.IHC_PositiveSCore as varchar(50)) as IHC_PositiveSCore,
Cast(a.IHC_TumorPurportionScore as varchar(50)) as IHC_TumorPurportionScore,
Cast(a.IHC_PercentImmuneCellStaining as varchar(50)) as IHC_PercentImmuneCellStaining,
Cast(a.IHC_PercentTumorCellStaining as varchar(50)) as IHC_PercentTumorCellStaining,
Cast(a.AdditionalTestResult_1_Measure as varchar(500)) as AdditionalTestResult_1_Measure,
Cast(a.AdditionalTestResult_1_Value as varchar(500)) as AdditionalTestResult_1_Value,
Cast(a.AdditionalTestResult_2_Measure as varchar(500)) as AdditionalTestResult_2_Measure,
Cast(a.AdditionalTestResult_2_Value as varchar(500)) as AdditionalTestResult_2_Value,
Cast(a.AdditionalTestResult_3_Measure as varchar(500)) as AdditionalTestResult_3_Measure,
Cast(a.AdditionalTestResult_3_Value as varchar(500)) as AdditionalTestResult_3_Value,
Cast(a.AdditionalTestResult_4_Measure as varchar(500)) as AdditionalTestResult_4_Measure,
Cast(a.AdditionalTestResult_4_Value as varchar(500)) as AdditionalTestResult_4_Value,
Cast(a.AdditionalTestResult_5_Measure as varchar(500)) as AdditionalTestResult_5_Measure,
Cast(a.AdditionalTestResult_5_Value as varchar(500)) as AdditionalTestResult_5_Value,
Cast(a.AdditionalTestResult_6_Measure as varchar(500)) as AdditionalTestResult_6_Measure,
Cast(a.AdditionalTestResult_6_Value as varchar(500)) as AdditionalTestResult_6_Value,
Cast(a.AdditionalTestResult_7_Measure as varchar(500)) as AdditionalTestResult_7_Measure,
Cast(a.AdditionalTestResult_7_Value as varchar(500)) as AdditionalTestResult_7_Value,
Cast(a.Transcript_ID as varchar(500)) as Transcript_ID,
Cast(a.Protein_ID as varchar(150)) as Protein_ID,
Cast(a.Chromosome as varchar(150)) as Chromosome,
Cast(a.ReferenceGenome as varchar(150)) as ReferenceGenome,
Cast(a.Methodology as varchar(300)) as Methodology,
Cast(a.Technology as varchar(300)) as Technology,
Cast(a.Technology_txopm as varchar(300)) as Technology_txopm,
Cast(a.SpecimenSite_normal as varchar(300)) as SpecimenSite_normal,
Cast(a.SpecimenSite_tumor as varchar(300)) as SpecimenSite_tumor,
Cast(a.SpecimenSite_Normal_Txopm as varchar(300)) as SpecimenSite_Normal_Txopm,
Cast(a.SpecimenSite_Tumor_Txopm as varchar(300)) as SpecimenSite_Tumor_Txopm,
Cast(a.SpecimenType_normal as varchar(300)) as SpecimenType_normal,
Cast(a.SpecimenType_tumor as varchar(300)) as SpecimenType_tumor,
Cast(a.SpecimenType_normal_txopm as varchar(300)) as SpecimenType_normal_txopm,
Cast(a.SpecimenType_Tumor_Txopm as varchar(300)) as SpecimenType_Tumor_Txopm,
Cast(a.SpecimenID_normal as varchar(300)) as SpecimenID_normal,
Cast(a.SpecimenID_tumor as varchar(300)) as SpecimenID_tumor,
Cast(a.orderingPhysician_MDWID as int) as orderingPhysician_MDWID,
Cast(a.OrderingPhysicianNPI as varchar(20)) as OrderingPhysicianNPI,
Cast(a.OrderingPhysicianFullName_txopm as varchar(500)) as OrderingPhysicianFullName_txopm,
Cast(a.OrderingPhysicianFullName as varchar(500)) as OrderingPhysicianFullName,
Cast(a.OrderingPhysicianLastName as varchar(300)) as OrderingPhysicianLastName,
Cast(a.OrderingPhysicianFirstName as varchar(150)) as OrderingPhysicianFirstName,
Cast(a.OrderingPhysicianMiddleName as varchar(150)) as OrderingPhysicianMiddleName,
Cast(a.ReferringPhysician_MDWID as int) as ReferringPhysician_MDWID,
Cast(a.ReferringPhysicianNPI as varchar(20)) as ReferringPhysicianNPI,
Cast(a.ReferringPhysicianFullName_txopm as varchar(500)) as ReferringPhysicianFullName_txopm,
Cast(a.ReferringPhysicianFullName as varchar(500)) as ReferringPhysicianFullName,
Cast(a.ReferringPhysicianLastName as varchar(300)) as ReferringPhysicianLastName,
Cast(a.ReferringPhysicianFirstName as varchar(150)) as ReferringPhysicianFirstName,
Cast(a.ReferringPhysicianMiddleName as varchar(150)) as ReferringPhysicianMiddleName,
Cast(a.LocationName as varchar(200)) as LocationName,
Cast(a.LocationZip as varchar(15)) as LocationZip,
NULL as LocationIKM,
Cast(a.BenefitDrugs as varchar(800)) as BenefitDrugs,
Cast(a.LackOfBenefitDrugs as varchar(800)) as LackOfBenefitDrugs,
Cast(a.Notes_txopm as varchar(MAX)) as Notes_txopm,
Cast(a.MDW_PatID as numeric(18, 0)) as MDW_PatID,
Cast(a.PatientKey as varchar(2000)) as PatientKey,
Cast(a.PatientKeyMiddlename as varchar(2000)) as PatientKeyMiddlename,
Cast(a.LoadID as varchar(200)) as LoadID,
Cast(a.Staging_load_date as date) as Staging_load_date,
Cast(a.Staging_file_name as varchar(300)) as Staging_file_name
	INTO MDW.SI.MDW_Std_GreatDB
	from
	(SELECT 
        'GreatDB ' + COALESCE(gt.panelLab, NULL) AS ReferenceLab,
        CONVERT(VARCHAR(8), GETDATE(), 112) AS InputFile,
        NULL AS AccessionNumber,
        NULL AS AccessionNumber_TXO,
        CASE WHEN gtg.mutationName IS NOT NULL THEN 'Complete' END AS ReportType,
        gt.TestDate AS OrderDate,
        gt.TestDate AS OrderDate_txopm,
        NULL AS CollectionDate_normal,
        appt.apptDateTime AS CollectionDate_tumor,
        NULL AS ReceiveDate_normal,
        gt.TestDate AS ReceiveDate_tumor,
        appt.riskDataCompleted AS ApproveDate,
        appt.riskDataCompleted AS ReportDate,
        appt.riskDataCompleted AS ApproveOrReportDate_txopm,
        appt.patientName AS PatientFullName_txopm,
        appt.patientName AS PatientFullName,
        CASE 
            WHEN CHARINDEX(',', appt.patientName) > 0 THEN LEFT(appt.patientName, CHARINDEX(',', appt.patientName) - 1)
            WHEN CHARINDEX(' ', appt.patientName) > 0 THEN RIGHT(appt.patientName, LEN(appt.patientName) - CHARINDEX(' ', TRIM(appt.patientName)))
            ELSE appt.patientName
        END AS PatientLastName,
        CASE 
            WHEN CHARINDEX(',', appt.patientName) > 0 THEN RIGHT(appt.patientName, LEN(appt.patientName) - CHARINDEX(',', appt.patientName))
            WHEN CHARINDEX(' ', TRIM(appt.patientName)) > 0 THEN LEFT(appt.patientName, CHARINDEX(' ', TRIM(appt.patientName)))
            ELSE appt.patientName
        END AS PatientFirstName,
        NULL AS PatientMiddleName,
        appt.unitnum AS MRN,
        CONVERT(VARCHAR(11), appt.dob, 101) AS DOB,
        appt.gender AS Gender,
        NULL AS CancerType_txopm,
        d.diseaseName AS Diagnosis,
        NULL AS DiagnosisCode_txopm,
        NULL AS Lineage,
        NULL AS PrimaryTumorSite,
        ISNULL(GTG.panelName, GT.panelName) AS PanelName,
        appt.AssessmentType AS TestName,
        gtg.geneName AS Biomarker,
        hm.Biomarker_HUGO_txopm AS Biomarker_HUGO_txopm,
        hm.BiomarkerType_txopm AS BiomarkerType_txopm,
        gtg.resultSignificance AS RawResult,
        urr.rawresult_txopm AS RawResult_txopm,
        NULL AS RawResult_Viz_txopm,
        gtg.mutationName AS DNAAlteration,
        NULL AS DNAAlteration_txopm,
        gtg.mutationAA AS ProteinAlteration,
        NULL AS ProteinAlteration_3LC_txopm,
        NULL AS ProteinAlteration_1LC_txopm,
        'Germline' AS VariantOrigin,
        NULL AS ClinicalSignificance,
        NULL AS ClinicalTier,
        NULL AS ClinicalTier_LOE,
        NULL AS ClinicalSignificance_txopm,
        NULL AS ClinicalTier_txopm,
		gtg.asoResultSignificance AS Interpretation,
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
		NULL TMB_Tumor_Fraction,
        NULL TMB_Change_Per_MB,
        NULL MSI_Protein_Change,
        NULL IHC_PositiveScore,
        NULL IHC_TumorPurportionScore,
        NULL IHC_PercentImmuneCellStaining,
        NULL IHC_PercentTumorCellStaining,
        NULL AS AdditionalTestResult_1_Measure,
        NULL AS AdditionalTestResult_1_Value,
        NULL AS AdditionalTestResult_2_Measure,
        NULL AS AdditionalTestResult_2_Value,
        NULL AS AdditionalTestResult_3_Measure,
        NULL AS AdditionalTestResult_3_Value,
        NULL AS AdditionalTestResult_4_Measure,
        NULL AS AdditionalTestResult_4_Value,
        NULL AS AdditionalTestResult_5_Measure,
        NULL AS AdditionalTestResult_5_Value,
        NULL AS AdditionalTestResult_6_Measure,
        NULL AS AdditionalTestResult_6_Value,
        NULL AS AdditionalTestResult_7_Measure,
        NULL AS AdditionalTestResult_7_Value,
		--NULL hrdScore,
	 --   NULL Percentage_Genome_wide_LOH,
        NULL AS Transcript_ID,
        NULL AS Protein_ID,
        NULL AS Chromosome,
        NULL AS ReferenceGenome,
        tpg.panelType AS Methodology,
        tpg.panelType AS Technology,
        NULL AS Technology_txopm,
        NULL AS SpecimenSite_normal,
        NULL AS SpecimenSite_tumor,
		NULL AS SpecimenSite_normal_TXOPM,
        NULL AS SpecimenSite_tumor_TXOPM,
        NULL AS SpecimenType_normal,
        NULL AS SpecimenType_tumor,
		NULL AS SpecimenType_normal_TXOPM,
        NULL AS SpecimenType_tumor_TXOPM,
        NULL AS SpecimenID_normal,
        NULL AS SpecimenID_tumor,
		NULL as OrderingPhysician_MDWID,
        NULL AS OrderingPhysicianNPI,
        NULL AS OrderingPhysicianFullName_txopm,
        NULL AS OrderingPhysicianFullName,
        NULL AS OrderingPhysicianLastName,
        NULL AS OrderingPhysicianFirstName,
        NULL AS OrderingPhysicianMiddleName,
		upr.ProvID as ReferringPhysician_MDWID,
        uPR.NPI AS ReferringPhysicianNPI,
        uPR.FullName AS ReferringPhysicianFullName_txopm,
        appt.refProviderName AS ReferringPhysicianFullName,

        CASE 
            WHEN CHARINDEX(',', appt.refProviderName) > 1 THEN LEFT(appt.refProviderName, CHARINDEX(',', appt.refProviderName) - 1)
        END AS ReferringPhysicianLastName,

        CASE 
            WHEN CHARINDEX(',', appt.refProviderName) > 1 THEN RIGHT(appt.refProviderName, LEN(appt.refProviderName) - CHARINDEX(',', appt.refProviderName))
        END AS ReferringPhysicianFirstName,

        NULL AS ReferringPhysicianMiddleName,
        uL.LocationName AS LocationName,
        uL.LocationZip AS LocationZip,
        NULL AS LocationIKM,
        NULL AS BenefitDrugs,
        NULL AS LackOfBenefitDrugs,
        NULL AS Notes_txopm,
		NULL as MDW_PatID,
       		lower(Replace(Case when charindex(',',appt.patientName)>0 then left(appt.patientName,charindex(',',appt.patientname)-1) 
	  when charindex(' ',appt.patientName)>0 then right(appt.patientName,LEN(appt.PatientName)-charindex(' ',trim(appt.patientname)))
	  else appt.patientName
 end+','+
Case when charindex(',',appt.patientName)>0 then right(appt.patientName,len(appt.patientname)-charindex(',',appt.patientName))
	  when charindex(' ',trim(appt.patientName))>0 then left(appt.patientName,charindex(' ',trim(appt.patientName)))
	  ELSE appt.patientName
END+'-'+CONVERT(VARCHAR(8),CAST(appt.dob as Date),112),' ',NULL)) as PatientKey,
        NULL AS PatientKeyMiddlename,
        'Greatdb' + CONVERT(VARCHAR(8), GETDATE(), 112) AS LoadID,
        CONVERT(VARCHAR(8), GETDATE(), 112) AS Staging_load_date,
        CONVERT(VARCHAR(8), GETDATE(), 112) AS Staging_file_name
    FROM si.GreatDB_CompletedAppointment appt
    inner JOIN si.GreatDB_GeneticTest GT ON appt.apptId = gt.apptId
    inner JOIN si.GreatDB_RelativeDisease RD ON appt.apptId = RD.apptId
    inner JOIN si.GreatDB_GeneticTestGene GTG ON GTG.apptId = appt.apptId
    left JOIN (select distinct panelId,panelType from mdw.br.GreatDB_TestPanelGene) tpg ON tpg.panelId = gtg.panelId
    LEFT JOIN si.GreatDB_Disease D ON RD.disease = D.diseaseName
    LEFT JOIN si.ucl_HUGO_Biomarker hm ON hm.Biomarker = gtg.geneName
	LEFT JOIN si.ucl_Location uL on appt.clinicName=UL.LocationName and uL.lab = 'GreatDB'
	LEFT JOIN si.ucl_Provider uPr on appt.refProviderName=uPR.FullName and uPr.RefLab='GreatDB'
	LEFT JOIN si.ucl_RawResult URR on resultSignificance=uRR.RawResult and uRR.ReferenceLab = 'GreatDB' and urr.Biomarker=gtg.geneName)a

--	CREATE NONCLUSTERED INDEX IX_GreatDB_CompletedAppointment_apptId 
--    ON si.GreatDB_CompletedAppointment(apptId) 
--    INCLUDE (patientName, unitnum, dob, gender, apptDateTime, riskDataCompleted, 
--             AssessmentType, refProviderName, clinicName);

--CREATE NONCLUSTERED INDEX IX_GreatDB_GeneticTest_apptId 
--    ON si.GreatDB_GeneticTest(apptId) 
--    INCLUDE (TestDate, panelLab, panelName);

--CREATE NONCLUSTERED INDEX IX_GreatDB_RelativeDisease_apptId 
--    ON si.GreatDB_RelativeDisease(apptId) 
--    INCLUDE (disease);

--CREATE NONCLUSTERED INDEX IX_GreatDB_GeneticTestGene_apptId_panelId 
--    ON si.GreatDB_GeneticTestGene(apptId, panelId) 
--    INCLUDE (geneName, mutationName, mutationAA, resultSignificance, 
--             asoResultSignificance, panelName);

--CREATE NONCLUSTERED INDEX IX_GreatDB_TestPanelGene_panelId 
--    ON mdw.br.GreatDB_TestPanelGene(panelId) 
--    INCLUDE (panelType);

--CREATE NONCLUSTERED INDEX IX_ucl_Location_GreatDB 
--    ON si.ucl_Location(LocationName, Reflab) 
--    INCLUDE (LocationZip, LOCID)
--    WHERE Reflab = 'GreatDB';

--CREATE NONCLUSTERED INDEX IX_ucl_Provider_GreatDB 
--    ON si.ucl_Provider(FullName, RefLab) 
--    INCLUDE (ProvID, NPI)
--    WHERE RefLab = 'GreatDB';

--CREATE NONCLUSTERED INDEX IX_ucl_RawResult_GreatDB 
--    ON si.ucl_RawResult(RawResult, Reflab, Biomarker) 
--    INCLUDE (rawresult_txopm, rawresult_viz_txopm)
--    WHERE Reflab = 'GreatDB';
