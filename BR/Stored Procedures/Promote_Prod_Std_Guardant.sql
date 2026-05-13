
-- =============================================
-- Author:		Rees
-- Create date: 2/9/2026
-- Description: This stored procedure loads the data into the STD format for the MDW as of creation date.
		-- The mapping used is located here: W:\Precision Medicine BI\12_MDW Refresh\Data Dictionary
		-- This will have 4 paths: one for Biomarkers and one for Gene and one for MRD and one for PDL1  There are a few fields in the bronze table that will need to be split.  Step 0
		-- This load data is loaded incrementally as it is received, we use the latest date to give the most recent version, older versions will still be in the bronze layer.
-- =============================================
CREATE PROCEDURE [BR].[Promote_Prod_Std_Guardant]

AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

--Step 0 Need to split ICD and Biomarkers when PGX
/* for full refresh
Truncate Table si.mdw_std_guardant
Drop Table #ICD_Split
Drop Table #DEF
Drop Table #GB
Drop Table #Biomarker_Split
Drop Table #PDL
Declare @MaxDate Date = '1/1/1900'
*/
--Declare @MaxDate Date = '1/1/1900'
DECLARE @MaxDate Date = (SELECT MAX(CAST(Staging_Load_Date as DATE)) FROM si.MDW_Std_Guardant)

Select AccessionID, ICD1, Value --Multipl ICDs
INTO #ICD_Split
FROM si.Guardant_Report_Table 
	Cross apply string_split(icd1,';')
UNION
Select AccessionID, ICD1, Value
FROM si.Guardant_Report_Table
	Cross apply string_split(icd1,',')
WHERE icd1 like '%,%'
DELETE from #ICD_Split where Value like '%,%' --needed due to 2 types of icd delimiters.


Select  Accession_ID, name, b.value --For PGX Biomarkers
into #Biomarker_Split --PGX and NULLS
From si.guardant_Biomarkers
	Cross Apply string_split (Name,',') b 


Select Distinct AccessionID, Method_Limits_Description --Methodology
into #Def
From SI.guardant_Report_Definition --Saves a TON of time

Select Distinct Accession_ID, Name, Category, Description, Type, Value --Saves a TON of time
into #GB
FROM SI.guardant_Biomarkers

Select Distinct Accession_ID, PDL1_Value --Needed for PDL1
INTO #PDL
from SI.guardant_Biomarkers
where PDL1_Value is not null and PDL1_Value<> 'Cancelled' and PDL1_Value <> 'Not Ordered'


--Remove updated accessions
Delete a 
from SI.MDW_Std_Guardant a 
Inner join br.Guardant_Report_Table b on a.AccessionNumber=b.AccessionID and Cast(b.ETL_Loaded_At_UTC as date)>@MaxDate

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
,ICD.value AS DiagnosisCode_txopm
,Null AS Lineage
,NULL AS PrimaryTumorSite
,RPT.Test_Name AS PanelName
,RPT.Test_Name AS TestName
,G.Gene_name AS Biomarker
,Coalesce(HB.Biomarker_HUGO_txopm, 'New Value') AS Biomarker_HUGO_txopm
,COALESCE(HB.BiomarkerType_txopm, 'New Value') AS BiomarkerType_txopm
,Case when g.Detected is not null then G.Alt_Name+g.detected else g.alt_name end AS RawResult
,Coalesce(Urr.RawResult_Txopm, 'New Value') AS RawResult_txopm
,NULL AS RawResult_Viz_txopm
,g.snv_cnda AS DNAAlteration
,'No Table Defined' AS DNAAlteration_txopm
,G.Protein AS ProteinAlteration
,NULL AS ProteinAlteration_3LC_txopm
,NULL AS ProteinAlteration_1LC_txopm
,Coalesce(g.snv_somatic_call,g.indel_somatic_call) AS VariantOrigin
,CASE WHEN g.Alt_Trmt_Tier='3' then 'VUS' 
	  WHEN g.Alt_Trmt_VUS ='True' Then 'VUS'
	  ELSE NULL END AS ClinicalSignificance
,g.Alt_Trmt_Tier AS ClinicalTier
,NULL AS ClinicalTier_LOE
,ucs.ClinicalSignificance_txopm AS ClinicalSignificance_txopm
,NULL AS ClinicalTier_txopm
,g.Content AS Interpretation
,g.Type AS VariantType
,CASE When g.Alt_Trmt_Tier='3' THEN Coalesce(uV.Variant_Type_txopm, 'New Value') ELSE NULL END AS VariantType_txopm
,g.Molecular_Function AS VariantDescription
,NULL /*Case when g.Molecular_function <>'' and g.Molecular_Function is not null Then 
	 Coalesce(uVd.Variant_Description_Txopm, 'New Value') ELSE NULL END */AS VariantDescription_txopm
,g.snv_Nucleotide_mutation AS ReadDepth
,g.snv_Nucleotide_mutation AS AlleleFrequency
,NULL AS StartPosition_txopm
,NULL AS StopPosition_txopm
,NULL AS ReferenceAllele
,NULL AS VariantAllele
,g.snv_position AS Position
,g.snv_exon AS Exon
,NULL AS Tumor_Fraction
,NULL AS Change_Per_MB
,NULL AS Protein_Change
,NULL AS IHC_PositiveSCore
,NULL AS IHC_TumorProportionScore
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
,'NGS' AS Technology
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
,RPT.Pat_LastName+','+RPT.Pat_FirstName+CONVERT(VARCHAR(8),CAST(RPT.PAT_DOB as Date), 112) AS PatientKey
,NULL AS PatientKeywMiddlename
,RPT.ETL_ID AS LoadID
,RPT.ETL_Loaded_At_UTC AS Staging_load_date
,RPT.Souce_file AS Staging_file_name
From SI.Guardant_Report_Table RPT
INNER JOIN SI.guardant_Gene G on RPT.AccessionID=G.AccessionID
LEFT JOIN #ICD_Split ICD on RPT.AccessionID=ICD.AccessionID and RPT.ICD1=ICD.ICD1
LEFT JOIN #Def DEF on RPT.AccessionID=DEF.AccessionID
LEFT JOIN si.ucl_HUGO_Biomarker HB On g.Gene_name=HB.Biomarker
LEFT JOIN si.ucl_RawResult uRR on g.Gene_name=uRR.Biomarker and urr.ReferenceLab = 'Guardant' and 
	(Case when g.detected is not null then g.Alt_Name+g.Detected else g.Alt_Name end)=urr.RawResult
LEFT JOIN si.ucl_ClinSig uCS on 'VUS'=uCS.ClinicalSignificance and uCS.RefLab='Guardant' and (g.Alt_Trmt_Tier='3' or g.Alt_Trmt_VUS='True')
LEFT JOIN si.ucl_Variant uV on g.type=uV.VariantType and uV.ReferenceLab ='Guardant'
WHERE g.alt_name is not null and CAST(RPT.ETL_Loaded_At_UTC as Date)>@MaxDate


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
,ICD.value AS DiagnosisCode_txopm
,Null AS Lineage
,NULL AS PrimaryTumorSite
,RPT.Test_Name AS PanelName
,RPT.Test_Name AS TestName
,BIO.value AS Biomarker
,COALESCE(HB.Biomarker_HUGO_txopm, 'New Value') AS Biomarker_HUGO_txopm
,COALESCE(HB.BiomarkerType_txopm, 'New Value') AS BiomarkerType_txopm
,Coalesce(b.value,b2.category,NULL)AS RawResult
,COALESCE(urr.RawResult_txopm,urr2.RawResult_txopm, 'New Value') AS RawResult_txopm
,NULL AS RawResult_Viz_txopm
,NULL AS DNAAlteration
,NULL AS DNAAlteration_txopm
,CASE WHEN b.type = 'HRD' and b.Value ='Detected' then b.Description ELSE null END AS ProteinAlteration
,'' AS ProteinAlteration_3LC_txopm
,'' AS ProteinAlteration_1LC_txopm
,NULL AS VariantOrigin
,Case when b.Type in ('HRD','PGX') THEN b.Type END AS ClinicalSignificance
,NULL AS ClinicalTier
,NULL AS ClinicalTier_LOE
,Case when b.type in ('HRD','PGX') and b.value <>'' and b.value is not null then COALESCE(uCS.ClinicalSignificance_txopm,'New Value') ELSE NULL END AS ClinicalSignificance_txopm
,NULL AS ClinicalTier_txopm
,b.Description AS Interpretation
,b.Type AS VariantType
,Case when b.type is not null and b.type <>'' then COALESCE(uV.Variant_Type_txopm, 'New Value') END AS VariantType_txopm
,Case when b.type ='PGX' and b.Category is not null and b.Value is not null then b.Value+'-'+b.Category
	  when b.type ='PGX' then Coalesce(b.Category, b.Value)
	  when b.type <> 'PGX' and b.Category is not null then b.Category
	  Else NULL END AS VariantDescription
,NULL /*Case when b.category is not null and b.category <>'' then COALESCE(uvd.Variant_Description_Txopm, 'New Value') else null end */AS VariantDescription_txopm
,NULL AS ReadDepth
,NULL AS AlleleFrequency
,NULL AS StartPosition_txopm
,NULL AS StopPosition_txopm
,NULL AS ReferenceAllele
,NULL AS VariantAllele
,NULL AS Position
,NULL AS Exon
,Case when b.name like '%Tumor Fraction%' then b.value ELSE NULL END AS Tumor_Fraction
,CASE WHEN b.Type = 'TMB' then b.value else NULL END AS Change_Per_MB
,NULL AS Protein_Change
,NULL AS IHC_PositiveSCore
,NULL AS IHC_TumorProportionScore
,NULL AS IHC_PercentImmuneCellStaining
,NULL AS IHC_PercentTumorCellStaining
,Case WHEN b.Name in ('CYP2D6','DPYD') and b.Description like '%Activity Score%' Then Right (b.Description,LEN(b.Description)-Charindex('Activity Score',b.Description)+1) else NULL END as Score
,NULL as Percentage_Genome_wide_LOG
,NULL AS AdditionalTestResult_1_Measure
,NULL AS AdditionalTestResult_1_Value
,NULL AS AdditionalTestResult_2_Measure
,NULL AS AdditionalTestResult_2_Value
,NULL AS AdditionalTestResult_3_Measure
,NULL AS AdditionalTestResult_3_Value
,Case When b.Type='Virus' Then 'Viral Status' ELSE NULL END AS AdditionalTestResult_4_Measure
,Case When b.Type='Virus' Then b.value ELSE NULL END AS AdditionalTestResult_4_Value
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
,NULL AS LocationZip
,NULL AS LocationIKM
,NULL AS BenefitDrugs
,NULL AS LackOfBenefitDrugs
,NULL AS Notes_txopm
,NULL AS MDW_PatID
,RPT.Pat_LastName+','+RPT.Pat_FirstName+CONVERT(VARCHAR(8),CAST(RPT.PAT_DOB as Date), 112) AS PatientKey
,NULL AS PatientKeywMiddlename
,RPT.ETL_ID AS LoadID
,RPT.ETL_Loaded_At_UTC AS Staging_load_date
,RPT.Souce_file AS Staging_file_name
From SI.Guardant_Report_Table RPT --18556
INNER JOIN #ICD_Split ICD on RPT.AccessionID=ICD.AccessionID and RPT.ICD1=ICD.ICD1 --22864
INNER JOIN #Biomarker_Split BIO on RPT.AccessionID=BIO.Accession_ID --54854
LEFT JOIN #GB B on RPT.AccessionID=B.Accession_ID and BIO.value=b.Name--45483/45645
LEFT JOIN #GB B2 on RPT.AccessionID=B2.accession_ID and BIO.Name=b2.Name and b2.Value is null
INNER JOIN #DEF DEF on RPT.AccessionID=DEF.AccessionID --45329
LEFT JOIN si.ucl_HUGO_Biomarker HB On BIO.value=HB.Biomarker --45329
LEFT JOIN si.ucl_RawResult uRR on b.value=uRR.RawResult and urr.ReferenceLab = 'Guardant' and BIO.value=urr.Biomarker
LEFT JOIN si.ucl_RawResult uRR2 on b2.Category=uRR2.RawResult and uRR2.ReferenceLab = 'Guardant' and BIO.value=uRR2.Biomarker--45329
LEFT JOIN si.ucl_ClinSig uCS on b.Value=uCS.ClinicalSignificance and uCS.RefLab='Guardant'--45329
LEFT JOIN si.ucl_Variant uV on b.type=uV.VariantType and uV.ReferenceLab ='Guardant'
where (b.value <> '-' or b.value is null) and cast(rpt.etl_Loaded_at_utc as date) >@MaxDate



--Step 3: MRD Load
INSERT INTO SI.MDW_STD_Guardant
SELECT DISTINCT
'Guardant' AS ReferenceLab
,'' as ReferralLab
,RPT.Souce_file AS InputFile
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
,ICD.Value AS DiagnosisCode_txopm
,Null AS Lineage
,NULL AS PrimaryTumorSite
,RPT.Test_Name AS PanelName
,RPT.Test_Name AS TestName
,'MRD' AS Biomarker
,Coalesce(HB.Biomarker_HUGO_txopm, 'New Value') AS Biomarker_HUGO_txopm
,Coalesce(HB.BiomarkerType_txopm, 'New Value') AS BiomarkerType_txopm
,RPT.Test_Result_Display_Value  AS RawResult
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
,NULL AS StartPosition_txopm
,NULL AS StopPosition_txopm
,NULL AS ReferenceAllele
,NULL AS VariantAllele
,NULL AS Position
,NULL AS Exon
,RPT.Test_Result_Value AS TMB_Tumor_Fraction
,NULL AS TMB_Change_Per_MB
,NULL AS MSI_Protein_Change
,NULL AS IHC_PositiveSCore
,NULL AS IHC_TumorProportionScore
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
,NULL AS SpecimenSite_Normal_txopm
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
,RPT.Pat_LastName+','+RPT.Pat_FirstName+CONVERT(VARCHAR(8),CAST(RPT.PAT_DOB as Date), 112) AS PatientKey
,NULL AS PatientKeywMiddlename
,RPT.ETL_ID AS LoadID
,RPT.ETL_Loaded_At_UTC AS Staging_load_date
,RPT.Souce_file AS Staging_file_name
From SI.Guardant_Report_Table RPT
Left Join #ICD_Split ICD on RPT.AccessionID=ICD.AccessionID and ICD.ICD1=RPT.ICD1
LEFT JOIN #DEF DEF on RPT.AccessionID=DEF.AccessionID
LEFT JOIN si.ucl_HUGO_Biomarker HB On 'MRD'=HB.Biomarker
LEFT JOIN si.ucl_RawResult uRR on RPT.Test_Result_Display_Value=uRR.RawResult and urr.ReferenceLab = 'Guardant'
WHERE RPT.Test_Result_name='ctDna'and CAST(RPT.ETL_Loaded_At_UTC as Date)>@MaxDate

--Step 4 PDL-1 data
INSERT INTO SI.MDW_STD_Guardant
SELECT Distinct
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
,ICD.Value AS DiagnosisCode_txopm
,Null AS Lineage
,NULL AS PrimaryTumorSite
,RPT.Test_Name AS PanelName
,RPT.Test_Name AS TestName
,'PDL1 (22c3)' AS Biomarker
,Coalesce(HB.Biomarker_HUGO_txopm, 'New Value') AS Biomarker_HUGO_txopm
,Coalesce(HB.BiomarkerType_txopm, 'New Value') AS BiomarkerType_txopm
,P.PDL1_Value AS RawResult
,COALESCE(urr.RawResult_txopm, 'New Value') AS RawResult_txopm
,NULL AS RawResult_Viz_txopm
,NULL AS DNAAlteration
,NULL AS DNAAlteration_txopm
,NULL AS ProteinAlteration
,NULL AS ProteinAlteration_3LC_txopm
,NULL AS ProteinAlteration_1LC_txopm
,'Somatic' AS VariantOrigin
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
,NULL AS StartPosition_txopm
,NULL AS StopPosition_txopm
,NULL AS ReferenceAllele
,NULL AS VariantAllele
,NULL AS Position
,NULL AS Exon
,NULL AS TMB_Tumor_Fraction
,NULL AS TMB_Change_Per_MB
,NULL AS MSI_Protein_Change
,case when p.PDL1_Value not like '%' then p.PDL1_Value else NULL END AS IHC_PositiveSCore
,case when p.PDL1_Value like '%' then p.PDL1_Value ELSE NULL END AS IHC_TumorProportionScore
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
,'IHC' AS Technology
,NULL AS Technology_txopm
,NULL AS SpecimenSite_normal
,NULL AS SpecimenSite_Normal_txopm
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
,RPT.Pat_LastName+','+RPT.Pat_FirstName+CONVERT(VARCHAR(8),CAST(RPT.PAT_DOB as Date), 112) AS PatientKey
,NULL AS PatientKeywMiddlename
,RPT.ETL_ID AS LoadID
,RPT.ETL_Loaded_At_UTC AS Staging_load_date
,RPt.Souce_File AS Staging_file_name
From SI.Guardant_Report_Table RPT
inner join #PDL P on RPT.AccessionID = P.Accession_ID
Left Join #ICD_Split ICD on RPT.AccessionID=ICD.AccessionID and ICD.ICD1=RPT.ICD1
LEFT JOIN #DEF DEF on RPT.AccessionID=DEF.AccessionID
LEFT JOIN si.ucl_HUGO_Biomarker HB On 'PDL1 (c223)'=HB.Biomarker
LEFT JOIN si.ucl_RawResult uRR on p.PDL1_Value=uRR.RawResult and urr.ReferenceLab = 'Guardant'
WHERE CAST(RPT.ETL_Loaded_At_UTC as Date)>@MaxDate

--No Result Accessions to be added
INSERT INTO SI.MDW_STD_Guardant
SELECT DISTINCT 
'Guardant' AS ReferenceLab
,'' as ReferralLab
,RPT.Souce_File AS InputFile
,RPT.AccessionID AS AccessionNumber
,RPT.AccessionID AS AccessionNumber_TXO
,RPT.RPT_Status + ' (No Results)' AS ReportType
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
,ICD.Value AS DiagnosisCode_txopm
,Null AS Lineage
,NULL AS PrimaryTumorSite
,RPT.Test_Name AS PanelName
,RPT.Test_Name AS TestName
,NULL AS Biomarker
,NULL AS Biomarker_HUGO_txopm
,NULL AS BiomarkerType_txopm
,NULL AS RawResult
,NULL AS RawResult_txopm
,NULL AS RawResult_Viz_txopm
,NULL AS DNAAlteration
,NULL AS DNAAlteration_txopm
,NULL AS ProteinAlteration
,NULL AS ProteinAlteration_3LC_txopm
,NULL AS ProteinAlteration_1LC_txopm
,'Somatic' AS VariantOrigin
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
,NULL AS StartPosition_txopm
,NULL AS StopPosition_txopm
,NULL AS ReferenceAllele
,NULL AS VariantAllele
,NULL AS Position
,NULL AS Exon
,NULL AS TMB_Tumor_Fraction
,NULL AS TMB_Change_Per_MB
,NULL AS MSI_Protein_Change
,NULL AS IHC_PositiveSCore
,NULL AS IHC_TumorProportionScore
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
,'NGS' AS Technology
,NULL AS Technology_txopm
,NULL AS SpecimenSite_normal
,NULL AS SpecimenSite_Normal_txopm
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
,RPT.Pat_LastName+','+RPT.Pat_FirstName+CONVERT(VARCHAR(8),CAST(RPT.PAT_DOB as Date), 112) AS PatientKey
,NULL AS PatientKeywMiddlename
,RPT.ETL_ID AS LoadID
,RPT.ETL_Loaded_At_UTC AS Staging_load_date
,RPt.Souce_File AS Staging_file_name
From SI.Guardant_Report_Table RPT
Left Join #ICD_Split ICD on RPT.AccessionID=ICD.AccessionID and ICD.ICD1=RPT.ICD1
LEFT JOIN #DEF DEF on RPT.AccessionID=DEF.AccessionID
WHERE CAST(RPT.ETL_Loaded_At_UTC as Date)>@MaxDate and RPT.AccessionID not in (select distinct AccessionNumber from si.MDW_Std_Guardant)






--Trap New Values Section
INSERT INTO br.UCL_MappingsNeeded SELECT DISTINCT 'RawResults', 'Guardant', rawresult, cast(getdate() as Date), NULL, NULL,NULL
FROM si.MDW_Std_Guardant WHERE rawresult_txopm = 'New Value' and rawresult not in (Select Distinct NewValue from br.UCL_MappingsNeeded where UCL_Table = 'RawResults' and Reflab='Guardant')

INSERT INTO br.UCL_MappingsNeeded SELECT DISTINCT 'HUGO', 'Guardant', Biomarker, cast(getdate() as Date), NULL, NULL,NULL
FROM si.MDW_Std_Guardant WHERE BIOMARKER_HUGO_Txopm = 'New Value' and Biomarker not in (Select Distinct NewValue from br.UCL_MappingsNeeded where UCL_Table = 'HUGO' and Reflab='Guardant')

INSERT INTO br.UCL_MappingsNeeded SELECT DISTINCT 'ClinSig', 'Guardant', ClinicalSignificance, cast(getdate() as Date), NULL, NULL,NULL
FROM si.MDW_Std_Guardant WHERE ClinicalSignificance_Txopm = 'New Value' and ClinicalSignificance not in (Select Distinct NewValue from br.UCL_MappingsNeeded where UCL_Table = 'ClinSig' and Reflab='Guardant')

INSERT INTO br.UCL_MappingsNeeded SELECT DISTINCT 'VarType', 'Guardant', VariantType, cast(getdate() as Date), NULL, NULL,NULL
FROM si.MDW_Std_Guardant WHERE VariantType_Txopm = 'New Value' and VariantType not in (Select Distinct NewValue from br.UCL_MappingsNeeded where UCL_Table = 'VarType' and Reflab='Guardant')

INSERT INTO br.UCL_MappingsNeeded SELECT DISTINCT 'VarDesc', 'Guardant', VariantDescription, cast(getdate() as Date), NULL, NULL,NULL
FROM si.MDW_Std_Guardant WHERE VariantDescription_Txopm = 'New Value' and VariantDescription not in (Select Distinct NewValue from br.UCL_MappingsNeeded where UCL_Table = 'VarDesc' and Reflab='Guardant')



END
