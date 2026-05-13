
CREATE procedure [SI].[Promote_Neogenomics_Gold]  as
BEGIN

Delete from Combined_LabBiomarker_data where LabTestDataID like 'Neogenomics%'
Insert into Combined_LabBiomarker_data
	Select Distinct
	ReferenceLab + '-' + AccessionNumber + '-' + Coalesce(CONVERT(VARCHAR(10),Try_cast(approveorreportdate_txopm as date),112),'99999999') + '-'+ PatientKey as LabTestDataID,
	Biomarker,
	Biomarker_HUGO_txopm,
	RawResult,
	RawResult_txopm,
	RawResult_Viz_txopm,
	DNAAlteration,
	DNAAlteration_txopm,
	ProteinAlteration,
	ProteinAlteration_3LC_txopm,
	ProteinAlteration_1LC_txopm,
	ClinicalSignificance,
	ClinicalTier,
	ClinicalTier_LOE,
	ClinicalSignificance_txopm,
	ClinicalTier_txopm,
	Interpretation,
	VariantType,
	VariantType_txopm,
	VariantDescription,
	VariantDescription_txopm,
	ReadDepth,
	VariantAllele,
	StartPositon_txopm,
	StopPosition_txopm,
	ReferenceAllele,
	VariantAllele,
	Position,
	Exon,
	TMB_Tumor_Fraction,
	TMB_Change_Per_MB,
	MSI_Protein_Change,
	IHC_PositiveSCore,
	IHC_TumorPurportionScore,
	IHC_PercentImmuneCellStaining,
	IHC_PercentTumorCellStaining,
	AdditionalTestResult_1_Measure,
	AdditionalTestResult_1_Value,
	AdditionalTestResult_2_Measure,
	AdditionalTestResult_2_Value,
	AdditionalTestResult_3_Measure,
	AdditionalTestResult_3_Value,
	AdditionalTestResult_4_Measure,
	AdditionalTestResult_4_Value,
	AdditionalTestResult_5_Measure,
	AdditionalTestResult_5_Value,
	AdditionalTestResult_6_Measure,
	AdditionalTestResult_6_Value,
	AdditionalTestResult_7_Measure,
	AdditionalTestResult_7_Value,
	Chromosome,
	ReferenceGenome,
	VariantOrigin,
	Transcript_ID
	from si.MDW_Std_Neogenomics
	

Delete from Combined_LabTestLevel_data where LabTestDataID like 'Neogenomics%'
Insert into Combined_LabTestLevel_data
SELECT DISTINCT 
ReferenceLab + '-' + AccessionNumber_TXO + '-' + Coalesce(CONVERT(VARCHAR(10),try_cast(approveorreportdate_txopm as date),112),'99999999') + '-'+ PatientKey as LabTestDataID,
ReferenceLab,
InputFile,
AccessionNumber_Txo,
ReportType,
try_cast(OrderDate as datetime),
try_cast(OrderDate_Txopm as datetime),
try_cast(CollectionDate_Tumor as datetime),
try_cast(ReceiveDate_Tumor as datetime),
try_cast(ApproveDate as datetime),
try_cast(ReportDate as datetime),
try_cast(ApproveOrReportDate_txopm as datetime),
MDW_PatID,
PatientKey,
CancerType_txopm,
PanelName,
TestName,
Methodology,
Technology,
Technology_txopm,
SpecimenSite_Normal,
SpecimenSite_tumor,
SpecimenType_Normal,
SpecimenType_tumor,
SpecimenID_Normal,
SpecimenID_tumor,
OrderingPhysicianNPI,
ReferringPhysicianNPI,
LocationIKM,
BenefitDrugs,
LackOfBenefitDrugs,
Staging_File_name
from si.MDW_Std_Neogenomics


END



 

