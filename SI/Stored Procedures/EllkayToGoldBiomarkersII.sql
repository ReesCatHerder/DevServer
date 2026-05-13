
Create procedure [SI].[EllkayToGoldBiomarkersII]  as
Delete from MDW_Resultant_BiomarkersII where LabTestDataID like 'Ellkay%'
Insert into MDW_Resultant_BiomarkersII
	Select Distinct
	ReferenceLab + '-' + Coalesce(PanelName, TestName,Biomarker) + '-' + Coalesce(CONVERT(VARCHAR(10),cast(approveorreportdate_txopm as date),112),'99999999') + '-'+ PatientKey as LabTestDataID,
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
	Interpretation,
	Chromosome,
	ReferenceGenome,
	SpecimenSite_normal,
	SpecimenSite_tumor,
	SpecimenType_normal,
	SpecimenType_tumor,
	SpecimenID_normal,
	SpecimenID_tumor,
	VariantOrigin,
	VariantType,
	VariantType_txopm,
	VariantDescription,
	VariantDescription_txopm,
	ReadDepth,
	AlleleFrequency,
	StartPositon_txopm,
	StopPosition_txopm,
	ReferenceAllele,
	VariantAllele,
	Position,
	Transcript_ID,
	Exon,
	Transcript_ID,
	BenefitDrugs,
	LackOfBenefitDrugs,
	Notes_txopm
	from si.MDW_std_Ellkay
	where not (biomarker is null and PanelName is null and TestName is null)



 

