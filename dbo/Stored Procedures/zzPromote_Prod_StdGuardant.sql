-- =============================================
-- Author:		Rees
-- Create date: 2/9/2026
-- Description: This stored procedure loads the data into the STD format forthe MDW as of creation date.
		-- The mapping used is located here: W:\Precision Medicine BI\12_MDW Refresh\Data Dictionary
		-- This will have 4 paths: one for Biomarkers and one for Gene and one for MRD  There are a few fields in the bronze table that will need to be split.  Step 0
-- =============================================
CREATE PROCEDURE [zzPromote_Prod_StdGuardant]

AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

--Step 0 Need to split ICD and Biomarkers when PGX
Select AccessionID, ICD1, Value
INTO #ICD_Split
FROM si.Guardant_Report_Table 
	Cross apply string_split(icd1,';')
UNION
Select AccessionID, ICD1, Value
FROM si.Guardant_Report_Table
	Cross apply string_split(icd1,',')
WHERE icd1 like '%,%'
DELETE from #ICD_Split where Value like '%,%' --needed due to 2 types of icd delimiters.

Select  Accession_ID, b.value
into #Biomarker_Split --PGX and NULLS
From si.guardant_Biomarkers
	Cross Apply string_split (Name,',') b

--Step 1: Gene Load
INSERT INTO SI.MDW_STD_Guardant
SELECT DISTINCT
'Guardant' AS ReferenceLab
,'' as ReferralLab
,RPT.Souce_File AS InputFile
,RPT.AccessionID AS AccessionNumber
,RPT.AccessionID AS AccessionNumber_TXO
,RPT.RPT_Status AS ReportType
,RPT.Accession_Date AS OrderDate
,RPT.Accession_Date AS OrderDate_txopm
,CASE WHEN RPT.Specimen = 'Blood' Then RPT.Collection_Date ELSE NULL END AS CollectionDate_normal
,CASE WHEN RPT.Specimen = 'Tissue' Then RPT.Collection_Date ELSE NULL END AS CollectionDate_tumor
,CASE WHEN RPT.Specimen = 'Blood' Then RPT.Receive_Date ELSE NULL END AS ReceiveDate_normal
,CASE WHEN RPT.Specimen = 'Tissue' Then RPT.Receive_Date ELSE NULL END AS ReceiveDate_tumor
,RPT.Report_Date AS ApproveDate
,RPT.Report_Date AS ReportDate
,RPT.Report_Date AS ApproveOrReportDate_txopm
,UPPER(RPT.Pat_LastName + ', '+ RPT.Pat_FirstName) AS PatientFullName_txopm
,NULL AS PatientFullName
,RPT.Pat_LastName AS PatientLastName
,RPT.Pat_FirstName AS PatientFirstName
,NULL AS PatientMiddleName
,RPT.Pat_MRN AS MRN
,RPT.Pat_DOB AS DOB
,RPT.Pat_Gender AS Gender
,NULL AS CancerType_txopm
,RPT.Disease_Name AS Diagnosis
,TMP.value AS DiagnosisCode_txopm
,Null AS Lineage
,NULL AS PrimaryTumorSite
,RPT.Test_Name AS PanelName
,RPT.Test_Name AS TestName
,G.Gene_name AS Biomarker
,Coalesce(HB.Biomarker_HUGO_txopm, 'New Value') AS Biomarker_HUGO_txopm
,COALESCE(HB.BiomarkerType_txopm, 'New Value') AS BiomarkerType_txopm
,G.Alt_Name AS RawResult
,Coalesce(Urr.RawResult_Txopm, 'New Value') AS RawResult_txopm
,NULL AS RawResult_Viz_txopm
,g.snv_cnda AS DNAAlteration
,'No Table Defined' AS DNAAlteration_txopm
,G.Protein AS ProteinAlteration
,NULL AS ProteinAlteration_3LC_txopm
,NULL AS ProteinAlteration_1LC_txopm
,Coalesce(g.snv_somatic_call,g.indel_somatic_call) AS VariantOrigin
,CASE WHEN g.Alt_Trmt_Tier='3' then 'VUS' ELSE NULL END AS ClinicalSignificance
,g.Alt_Trmt_Tier AS ClinicalTier
,NULL AS ClinicalTier_LOE
,NULL AS ClinicalSignificance_txopm
,NULL AS ClinicalTier_txopm
,g.Content AS Interpretation
,g.Type AS VariantType
,CASE When g.Alt_Trmt_Tier='3' THEN Coalesce(uV.VariantType_txopm, 'New Value') ELSE NULL END AS VariantType_txopm
,g.Molecular_Function AS VariantDescription
,Case when g.Molecular_function <>'' and g.Molecular_Function is not null Then 
	 Coalesce(uVd.VariantDescription_Txopm, 'New Value') ELSE NULL END AS VariantDescription_txopm
,g.snv_Nucleotide_mutation AS ReadDepth
,g.snv_Nucleotide_mutation AS AlleleFrequency
,NULL AS StartPositon_txopm
,NULL AS StopPosition_txopm
,NULL AS ReferenceAllele
,NULL AS VariantAllele
,g.snv_position AS Position
,g.snv_exon AS Exon
,NULL AS Tumor_Fraction
,NULL AS Change_Per_MB
,NULL AS Protein_Change
,NULL AS IHC_PositiveSCore
,NULL AS IHC_TumorPurportionScore
,NULL AS IHC_PercentImmuneCellStaining
,NULL AS IHC_PercentCellStaining
,NULL as Score
,NULL as Percent_Genome_Wide_LOH
,CASE WHEN g.chip <>'' and g.chip is not null then 'CHIP' ELSE NULL END AS AdditionalTestResult_1_Measure
,g.chip AS AdditionalTestResult_1_Value
,Case when g.value like '%' Then 'CfDNA' ELSE NULL END AS AdditionalTestResult_2_Measure
,Case when g.value like '%' Then g.value ELSE NULL END AS AdditionalTestResult_2_Value
,Case when g.value not like '%' and g.value is not null and g.value = '' then 'Copy Number' else NULL END AS AdditionalTestResult_3_Measure
,Case when g.value not like '%' and g.Value is not null and g.value = '' then g.value else NULL END AS AdditionalTestResult_3_Value
,NULL AS AdditionalTestResult_4_Measure
,NULL AS AdditionalTestResult_4_Value
,NULL AS AdditionalTestResult_5_Measure
,NULL AS AdditionalTestResult_5_Value
,NULL AS AdditionalTestResult_6_Measure
,NULL AS AdditionalTestResult_6_Value
,NULL AS AdditionalTestResult_7_Measure
,NULL AS AdditionalTestResult_7_Value
,NULL AS Transcript_ID
,NULL AS Protein_ID
,COALESCe(g.snv_chromosome, g.Fus_Chromosome, g.Denovo_Chromosome) AS Chromosome
,NULL AS ReferenceGenome
,DEF.Method_Limits_Description AS Methodology
,NULL AS Technology
,NULL AS Technology_txopm
,NULL AS SpecimenSite_normal
,NULL as SpecimenSite_Normal_Txopm
,NULL AS SpecimenSite_tumor
,NULL AS SpecimenSite_Tumor_Txopm
,NULL AS SpecimenType_normal
,NULL AS SpecimenType_normal_Txopm
,NULL AS SpecimenType_tumor
,NULL AS SpecimenType_Tumor_Txopm
,NULL AS SpecimenID_normal
,NULL AS SpecimenID_tumor
,NULL AS orderingPhysician_MDWID
,RPT.Phys_NPI AS OrderingPhysicianNPI
,RPT.Phys_Last_Name + ', ' + RPT.Phys_First_Name AS OrderingPhysicianFullName_txopm
,NULL AS OrderingPhysicianFullName
,RPT.Phys_Last_Name AS OrderingPhysicianLastName
,RPT.Phys_First_Name AS OrderingPhysicianFirstName
,NULL AS OrderingPhysicianMiddleName
,NULL AS ReferringPhysician_MDWID
,NULL AS ReferringPhysicianNPI
,NULL AS ReferringPhysicianFullName_txopm
,NULL AS ReferringPhysicianFullName
,NULL AS ReferringPhysicianLastName
,NULL AS ReferringPhysicianFirstName
,NULL AS ReferringPhysicianMiddleName
,RPT.Client_Name AS LocationName
,NULL as Location_MDWID
,Null as Location_Txopm
,NULL AS LocationZip
,NULL AS LocationIKM
,NULL AS BenefitDrugs
,NULL AS LackOfBenefitDrugs
,NULL AS Notes_txopm
,NULL AS MDW_PatID
,RPT.Pat_LastName+','+RPT.Phys_First_Name+CONVERT(VARCHAR(8),CAST(RPT.PAT_DOB as Date), 112) AS PatientKey
,NULL AS PatientKeywMiddlename
,RPT.ETL_ID AS LoadID
,RPT.ETL_Loaded_At_UTC AS Staging_load_date
,RPt.Souce_File AS Staging_file_name
From SI.Guardant_Report_Table RPT
INNER JOIN SI.guardant_Gene G on RPT.AccessionID=G.AccessionID
LEFT JOIN #ICD_Split TMP on RPT.AccessionID=TMP.AccessionID and RPT.ICD1=TMP.ICD1
LEFT JOIN si.guardant_Report_Definition DEF on RPT.AccessionID=DEF.AccessionID
LEFT JOIN si.ucl_HUGO_Biomarker HB On g.Gene_name=HB.Biomarker
LEFT JOIN si.ucl_RawResult uRR on g.Alt_Name=uRR.Biomarker and urr.ReferenceLab = 'Guardant' and g.type=urr.VariantType
LEFT JOIN si.ucl_ClinSig uCS on 'VUS'=uCS.ClinicalSignificance and uCS.RefLab='Guardant' and g.Alt_Trmt_Tier='3'
LEFT JOIN si.ucl_Variant uV on g.type=uV.VariantType and uV.RefLab ='Guardant'
LEFT JOIN si.ucl_Variant uVd on g.Molecular_Function = uVd.VariantDescription and uVd.RefLab='Guardant'



--Step 2: Biomarker Load
INSERT INTO SI.MDW_STD_Guardant
SELECT DISTINCT
'Guardant' AS ReferenceLab
,'' as ReferralLab
,RPT.Souce_File AS InputFile
,RPT.AccessionID AS AccessionNumber
,RPT.AccessionID AS AccessionNumber_TXO
,RPT.RPT_Status AS ReportType
,RPT.Accession_Date AS OrderDate
,RPT.Accession_Date AS OrderDate_txopm
,CASE WHEN RPT.Specimen = 'Blood' Then RPT.Collection_Date ELSE NULL END AS CollectionDate_normal
,CASE WHEN RPT.Specimen = 'Tissue' Then RPT.Collection_Date ELSE NULL END AS CollectionDate_tumor
,CASE WHEN RPT.Specimen = 'Blood' Then RPT.Receive_Date ELSE NULL END AS ReceiveDate_normal
,CASE WHEN RPT.Specimen = 'Tissue' Then RPT.Receive_Date ELSE NULL END AS ReceiveDate_tumor
,RPT.Report_Date AS ApproveDate
,RPT.Report_Date AS ReportDate
,RPT.Report_Date AS ApproveOrReportDate_txopm
,UPPER(RPT.Pat_LastName + ', '+ RPT.Pat_FirstName) AS PatientFullName_txopm
,NULL AS PatientFullName
,RPT.Pat_LastName AS PatientLastName
,RPT.Pat_FirstName AS PatientFirstName
,NULL AS PatientMiddleName
,RPT.Pat_MRN AS MRN
,RPT.Pat_DOB AS DOB
,RPT.Pat_Gender AS Gender
,NULL AS CancerType_txopm
,RPT.Disease_Name AS Diagnosis
,TMP.value AS DiagnosisCode_txopm
,Null AS Lineage
,NULL AS PrimaryTumorSite
,RPT.Test_Name AS PanelName
,RPT.Test_Name AS TestName
,TMP2.value AS Biomarker
,COALESCE(HB.Biomarker_HUGO_txopm, 'New Value') AS Biomarker_HUGO_txopm
,COALESCE(HB.BiomarkerType_txopm, 'New Value') AS BiomarkerType_txopm
,b.Value AS RawResult
,COALESCE(urr.RawResult_txopm, 'New Value') AS RawResult_txopm
,NULL AS RawResult_Viz_txopm
,NULL AS DNAAlteration
,NULL AS DNAAlteration_txopm
,CASE WHEN b.type = 'HRD' and b.Value ='Detected' then b.Description ELSE null END AS ProteinAlteration
,'' AS ProteinAlteration_3LC_txopm
,'' AS ProteinAlteration_1LC_txopm
,NULL AS VariantOrigin
,Case when Type in ('HRD','PGX') THEN b.Value END AS ClinicalSignificance
,NULL AS ClinicalTier
,NULL AS ClinicalTier_LOE
,Case when type in ('HRD','PGX') and b.value ='' and b.value is not null then COALESCE(uCS.ClinicalSignificance_txopm,'New Value') ELSE NULL END AS ClinicalSignificance_txopm
,NULL AS ClinicalTier_txopm
,b.Description AS Interpretation
,b.Type AS VariantType
,Case when b.type is not null and b.type <>'' then COALESCE(uV.VariantType_txopm, 'New Value') END AS VariantType_txopm
,b.Category AS VariantDescription
,Case when b.category is not null and b.category <>'' then COALESCE(uvd.VariantDescription_Txopm, 'New Value') else null end AS VariantDescription_txopm
,NULL AS ReadDepth
,NULL AS AlleleFrequency
,NULL AS StartPositon_txopm
,NULL AS StopPosition_txopm
,NULL AS ReferenceAllele
,NULL AS VariantAllele
,NULL AS Position
,NULL AS Exon
,Case when name like '%Tumor Fraction%' then b.value ELSE NULL END AS Tumor_Fraction
,CASE WHEN Type = 'TMB' then b.value else NULL END AS Change_Per_MB
,NULL AS Protein_Change
,NULL AS IHC_PositiveSCore
,NULL AS IHC_TumorPurportionScore
,NULL AS IHC_PercentImmuneCellStaining
,NULL AS IHC_PercentTumorCellStaining
,Case WHEN Name in ('CYP2D6','DPYD') and Description like '%Activity Score%' Then Right (Description,Charindex('Activity Score',Description)+1) else NULL END as Score
,NULL as Percentage_Genome_wide_LOG
,NULL AS AdditionalTestResult_1_Measure
,NULL AS AdditionalTestResult_1_Value
,NULL AS AdditionalTestResult_2_Measure
,NULL AS AdditionalTestResult_2_Value
,NULL AS AdditionalTestResult_3_Measure
,NULL AS AdditionalTestResult_3_Value
,Case When Type='Virus' Then 'Viral Status' ELSE NULL END AS AdditionalTestResult_4_Measure
,Case When Type='Virus' Then b.value ELSE NULL END AS AdditionalTestResult_4_Value
,NULL AS AdditionalTestResult_5_Measure
,NULL AS AdditionalTestResult_5_Value
,NULL AS AdditionalTestResult_6_Measure
,NULL AS AdditionalTestResult_6_Value
,NULL AS AdditionalTestResult_7_Measure
,NULL AS AdditionalTestResult_7_Value
,NULL AS Transcript_ID
,NULL AS Protein_ID
,NULL AS Chromosome
,NULL AS ReferenceGenome
,DEF.Method_Limits_Description AS Methodology
,NULL AS Technology
,NULL AS Technology_txopm
,NULL AS SpecimenSite_normal
,NULL AS SpecimenSite_normal_txopm
,NULL AS SpecimenSite_tumor
,NULL AS SpecimenSite_Tumor_Txopm
,NULL AS SpecimenType_normal
,NULL AS SpecimenType_normal_txopm
,NULL AS SpecimenType_tumor
,NULL AS SpecimenType_Tumor_Txopm
,NULL AS SpecimenID_normal
,NULL AS SpecimenID_tumor
,NULL AS orderingPhysician_MDWID
,RPT.Phys_NPI AS OrderingPhysicianNPI
,RPT.Phys_Last_Name + ', ' + RPT.Phys_First_Name AS OrderingPhysicianFullName_txopm
,NULL AS OrderingPhysicianFullName
,RPT.Phys_Last_Name AS OrderingPhysicianLastName
,RPT.Phys_First_Name AS OrderingPhysicianFirstName
,NULL AS OrderingPhysicianMiddleName
,NULL AS ReferringPhysician_MDWID
,NULL AS ReferringPhysicianNPI
,NULL AS ReferringPhysicianFullName_txopm
,NULL AS ReferringPhysicianFullName
,NULL AS ReferringPhysicianLastName
,NULL AS ReferringPhysicianFirstName
,NULL AS ReferringPhysicianMiddleName
,RPT.Client_Name AS LocationName
,NULL as Location_MDWID
,NULL as Location_Txopm
,'' AS LocationZip
,'' AS LocationIKM
,'' AS BenefitDrugs
,'' AS LackOfBenefitDrugs
,'' AS Notes_txopm
,'' AS MDW_PatID
,RPT.Pat_LastName+','+RPT.Phys_First_Name+CONVERT(VARCHAR(8),CAST(RPT.PAT_DOB as Date), 112) AS PatientKey
,NULL AS PatientKeywMiddlename
,RPT.ETL_ID AS LoadID
,RPT.ETL_Loaded_At_UTC AS Staging_load_date
,RPt.Souce_File AS Staging_file_name
From SI.Guardant_Report_Table RPT
LEFT JOIN #ICD_Split TMP on RPT.AccessionID=TMP.AccessionID and RPT.ICD1=TMP.ICD1
LEFT JOIN #Biomarker_Split TMP2 on RPT.AccessionID=TMP2.Accession_ID
INNER JOIN SI.guardant_Biomarkers B on RPT.AccessionID=B.Accession_ID
LEFT JOIN si.guardant_Report_Definition DEF on RPT.AccessionID=DEF.AccessionID
LEFT JOIN si.ucl_HUGO_Biomarker HB On TMP2.value=HB.Biomarker
LEFT JOIN si.ucl_RawResult uRR on tmp2.value=uRR.RawResult and urr.ReferenceLab = 'Guardant' and urr.VariantType=b.Type
LEFT JOIN si.ucl_ClinSig uCS on b.Value=uCS.ClinicalSignificance and uCS.RefLab='Guardant'
LEFT JOIN si.ucl_Variant uV on b.type=uV.VariantType and uV.RefLab ='Guardant'
LEFT JOIN si.ucl_Variant uVd on b.Category = uVd.VariantDescription and uVd.RefLab='Guardant'


--Step 3: MRD Load
INSERT INTO SI.MDW_STD_Guardant
SELECT
'Guardant' AS ReferenceLab
,'' as ReferralLab
,RPT.Souce_File AS InputFile
,RPT.AccessionID AS AccessionNumber
,RPT.AccessionID AS AccessionNumber_TXO
,RPT.RPT_Status AS ReportType
,RPT.Accession_Date AS OrderDate
,RPT.Accession_Date AS OrderDate_txopm
,CASE WHEN RPT.Specimen = 'Blood' Then RPT.Collection_Date ELSE NULL END AS CollectionDate_normal
,CASE WHEN RPT.Specimen = 'Tissue' Then RPT.Collection_Date ELSE NULL END AS CollectionDate_tumor
,CASE WHEN RPT.Specimen = 'Blood' Then RPT.Receive_Date ELSE NULL END AS ReceiveDate_normal
,CASE WHEN RPT.Specimen = 'Tissue' Then RPT.Receive_Date ELSE NULL END AS ReceiveDate_tumor
,RPT.Report_Date AS ApproveDate
,RPT.Report_Date AS ReportDate
,RPT.Report_Date AS ApproveOrReportDate_txopm
,UPPER(RPT.Pat_LastName + ', '+ RPT.Pat_FirstName) AS PatientFullName_txopm
,NULL AS PatientFullName
,RPT.Pat_LastName AS PatientLastName
,RPT.Pat_FirstName AS PatientFirstName
,NULL AS PatientMiddleName
,RPT.Pat_MRN AS MRN
,RPT.Pat_DOB AS DOB
,RPT.Pat_Gender AS Gender
,NULL AS CancerType_txopm
,RPT.Disease_Name AS Diagnosis
,TMP.Value AS DiagnosisCode_txopm
,Null AS Lineage
,NULL AS PrimaryTumorSite
,RPT.Test_Name AS PanelName
,RPT.Test_Name AS TestName
,'MRD' AS Biomarker
,Coalesce(HB.Biomarker_HUGO_txopm, 'New Value') AS Biomarker_HUGO_txopm
,Coalesce(HB.BiomarkerType_txopm, 'New Value') AS BiomarkerType_txopm
,RPT.Test_Result_Display_Value AS RawResult
,COALESCE(urr.RawResult_txopm, 'New Value') AS RawResult_txopm
,NULL AS RawResult_Viz_txopm
,NULL AS DNAAlteration
,NULL AS DNAAlteration_txopm
,NULL AS ProteinAlteration
,NULL AS ProteinAlteration_3LC_txopm
,NULL AS ProteinAlteration_1LC_txopm
,NULL AS VariantOrigin
,NULL AS ClinicalSignificance
,NULL AS ClinicalTier
,NULL AS ClinicalTier_LOE
,NULL AS ClinicalSignificance_txopm
,NULL AS ClinicalTier_txopm
,NULL AS Interpretation
,NULL AS VariantType
,NULL AS VariantType_txopm
,NULL AS VariantDescription
,NULL AS VariantDescription_txopm
,NULL AS ReadDepth
,NULL AS AlleleFrequency
,NULL AS StartPositon_txopm
,NULL AS StopPosition_txopm
,NULL AS ReferenceAllele
,NULL AS VariantAllele
,NULL AS Position
,NULL AS Exon
,NULL AS TMB_Tumor_Fraction
,NULL AS TMB_Change_Per_MB
,NULL AS MSI_Protein_Change
,NULL AS IHC_PositiveSCore
,NULL AS IHC_TumorPurportionScore
,NULL AS IHC_PercentImmuneCellStaining
,NULL AS IHC_PercentTumorCellStaining
,NULL as Score
,NULL as Percentage_Genome_wide_LOH
,NULL AS AdditionalTestResult_1_Measure
,NULL AS AdditionalTestResult_1_Value
,NULL AS AdditionalTestResult_2_Measure
,NULL AS AdditionalTestResult_2_Value
,NULL AS AdditionalTestResult_3_Measure
,NULL AS AdditionalTestResult_3_Value
,NULL AS AdditionalTestResult_4_Measure
,NULL AS AdditionalTestResult_4_Value
,NULL AS AdditionalTestResult_5_Measure
,NULL AS AdditionalTestResult_5_Value
,NULL AS AdditionalTestResult_6_Measure
,NULL AS AdditionalTestResult_6_Value
,NULL AS AdditionalTestResult_7_Measure
,NULL AS AdditionalTestResult_7_Value
,NULL AS Transcript_ID
,NULL AS Protein_ID
,NULL AS Chromosome
,NULL AS ReferenceGenome
,DEF.Method_Limits_Description AS Methodology
,NULL AS Technology
,NULL AS Technology_txopm
,NULL AS SpecimenSite_normal
,NULL AS SpecimenSice_Normal_Txopm
,NULL AS SpecimenSite_tumor
,NULL AS SpecimenSite_Tumor_Txopm
,NULL AS SpecimenType_normal
,NULL AS SpecimenType_normal_txopm
,NULL AS SpecimenType_tumor
,NULL AS SpecimenType_Tumor_Txopm
,NULL AS SpecimenID_normal
,NULL AS SpecimenID_tumor
,NULL AS orderingPhysician_MDWID
,RPT.Phys_NPI AS OrderingPhysicianNPI
,RPT.Phys_Last_Name + ', ' + RPT.Phys_First_Name AS OrderingPhysicianFullName_txopm
,NULL AS OrderingPhysicianFullName
,RPT.Phys_Last_Name AS OrderingPhysicianLastName
,RPT.Phys_First_Name AS OrderingPhysicianFirstName
,NULL AS OrderingPhysicianMiddleName
,NULL AS ReferringPhysician_MDWID
,NULL AS ReferringPhysicianNPI
,NULL AS ReferringPhysicianFullName_txopm
,NULL AS ReferringPhysicianFullName
,NULL AS ReferringPhysicianLastName
,NULL AS ReferringPhysicianFirstName
,NULL AS ReferringPhysicianMiddleName
,RPT.Client_Name AS LocationName
,NULL as Location_MDWID
,NULL as Location_Txopm
,NULL AS LocationZip
,NULL AS LocationIKM
,NULL AS BenefitDrugs
,NULL AS LackOfBenefitDrugs
,NULL AS Notes_txopm
,NULL AS MDW_PatID
,RPT.Pat_LastName+','+RPT.Phys_First_Name+CONVERT(VARCHAR(8),CAST(RPT.PAT_DOB as Date), 112) AS PatientKey
,NULL AS PatientKeywMiddlename
,RPT.ETL_ID AS LoadID
,RPT.ETL_Loaded_At_UTC AS Staging_load_date
,RPt.Souce_File AS Staging_file_name
From SI.Guardant_Report_Table RPT
Left Join #ICD_Split TMP on RPT.AccessionID=TMP.AccessionID and TMP.ICD1=RPT.ICD1
LEFT JOIN si.guardant_Report_Definition DEF on RPT.AccessionID=DEF.AccessionID
LEFT JOIN si.ucl_HUGO_Biomarker HB On 'MRD'=HB.Biomarker
LEFT JOIN si.ucl_RawResult uRR on RPT.Test_Result_Display_Value=uRR.RawResult and urr.ReferenceLab = 'Guardant'
WHERE RPT.Test_Result_name='ctDna'


END
