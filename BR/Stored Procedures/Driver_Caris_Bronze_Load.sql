

-- =============================================
-- Author:		Rees
-- Create date: 2/17/2026
-- Description:	Loads the data from the xml_schema database into the bronze layer of the MDW
-- Modified: 3/14/2025 - Srithaj
--			: added LoadDtm column to all tables
--			: added TestCode, rt.tumorSpecimenInformation_specimenAccessionID to Caris_Results table and updated the join conditions
-- =============================================
CREATE PROCEDURE [BR].[Driver_Caris_Bronze_Load]
	
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

Declare @MaxLoad Date = (Select Max(Cast(LoadDtm as Date)) from br.Caris_ReportTable)

INSERT INTO BR.Caris_ReportTable

Select Distinct 
RM.ReportMasterID,
RM.FileName,
RM.FilePath,
RM.FileHash,
RM.AccessionID,
--RM.LoadDtm,
try_Cast(RM.LoadDtm as Date) LoadDtm,
R.testDetails_labName,
R.testDetails_clia,
R.TestDetails_cap,
R.TestDetails_iso,
R.testDetails_labAddress,
R.TestDetails_labCity,
R.testDetails_labState,
R.TestDetails_labZip,
R.TestDetails_labPhone,
R.TestDetails_labfax,
R.testDetails_medicalDirector,
R.testDetails_testName,
R.testDetails_testCode,
R.testDetails_clientReqNumber,
R.testDetails_labSchemaVersion,
R.testDetails_labReportVersion,
R.testDetails_labReportID,
R.testDetails_reportType,
R.testDetails_orderedDate,
R.testDetails_receivedDate,
R.testDetails_importantNotes,
R.testDetails_approvalInformation_approvedBy,
R.testDetails_approvalInformation_approveDate,
R.patientInformation_fullName,
R.patientInformation_lastName,
R.patientInformation_firstName,
R.patientInformation_middleName,
R.patientInformation_dob,
R.patientInformation_gender,
R.patientInformation_mrn,
R.patientInformation_icd_code,
R.patientInformation_diagnosis,
R.patientInformation_primarySite,
R.patientInformation_lineage,
R.patientInformation_subLineage,
R.patientInformation_contactInformation_phone,
R.patientInformation_addressInformation_addressLine1,
R.patientInformation_addressInformation_city,
R.patientInformation_addressInformation_state,
R.patientInformation_addressInformation_zipcode,
R.patientInformation_addressInformation_country,
R.physicianInformation_npi,
R.physicianInformation_fullName,
r.physicianInformation_lastName,
r.physicianInformation_firstName,
r.physicianInformation_organization,
r.physicianInformation_sourceID,
r.physicianInformation_contactInformation_phone,
r.physicianInformation_contactInformation_fax,
r.physicianInformation_addressInformation_addressLine1,
r.physicianInformation_addressInformation_city,
r.physicianInformation_addressInformation_state,
r.physicianInformation_addressInformation_zipcode,
r.physicianInformation_addressInformation_country,
r.healthcareOrganization_name,
r.healthcareOrganization_sourceID,
r.healthcareOrganization_contactInformation_phone,
r.healthcareOrganization_contactInformation_fax,
r.healthcareOrganization_addressInformation_addressLine1,
r.healthcareOrganization_addressInformation_city,
r.healthcareOrganization_addressInformation_state,
r.healthcareOrganization_addressInformation_zipcode,
r.healthcareOrganization_addressInformation_country,
r.pathologistInformation_organization,
r.pathologistInformation_contactInformation_phone,
r.pathologistInformation_contactInformation_fax,
r.pathologistInformation_addressInformation_addressLine1,
r.pathologistInformation_addressInformation_city,
r.pathologistInformation_addressInformation_state,
r.pathologistInformation_addressInformation_zipcode,
r.pathologistInformation_addressInformation_country,
r.therapies_therapyRecommendation_biomarker,
r.therapies_therapyRecommendation_method,
r.therapies_therapyRecommendation_analyte,
r.therapies_therapyRecommendation_result,
r.therapies_therapyRecommendation_therapyName,
r.therapies_therapyRecommendation_therapyAssociation,
r.therapies_therapyRecommendation_biomarkerLevel,
r.patientInformation_addressInformation_addressLine2,
r.tests_testName,
r.tests_testCode,
r.tests_platformTechnology,
r.tests_testMethodology,
r.tests_test_cancellation_reason,
r.tests_liquidBiopsySpecimenInformation_specimenID,
r.tests_liquidBiopsySpecimenInformation_SpecimenAccessionID,
r.tests_liquidBiopsySpecimenInformation_SpecimenType,
r.tests_liquidBiopsySpecimenInformation_SpecimenSite,
r.tests_liquidBiopsySpecimenInformation_SpecimenSiteType,
r.tests_liquidBiopsySpecimenInformation_SpecimenCollectionDate,
r.tests_liquidBiopsySpecimenInformation_SpecimenReceivedDate,
r.patientInformation_contactInformation_email,
r.patientInformation_pathologicDiagnosis,
r.specimenInformation_tumorSpecimenInformation_specimenID,
r.specimenInformation_tumorSpecimenInformation_specimenType,
r.specimenInformation_tumorSpecimenInformation_specimenAccessionID,
r.specimenInformation_tumorSpecimenInformation_specimenSite,
r.specimenInformation_tumorSpecimenInformation_specimenSiteType,
r.specimenInformation_tumorSpecimenInformation_patientAgeatCollection,
r.specimenInformation_tumorSpecimenInformation_specimenCollectionDate,
r.specimenInformation_tumorSpecimenInformation_specimenReceivedDate,
r.therapies_therapyRecommendation_testType,
r.tests_tumorSpecimenInformation_specimenID,
r.tests_tumorSpecimenInformation_specimenAccessionID,
r.tests_tumorSpecimenInformation_specimenType,
r.tests_tumorSpecimenInformation_specimenSite,
r.tests_tumorSpecimenInformation_specimenSiteType,
r.tests_tumorSpecimenInformation_specimenCollectionDate,
r.tests_tumorSpecimenInformation_specimenReceivedDate,
r.tests_testResults_histopathology_resultCount,
r.tests_testResults_histopathology_heSurfaceArea,
r.tests_testResults_histopathology_hePercentTumorNuclei,
r.tests_testResults_histopathology_hePercentNonCarcinomaNuclei,
r.tests_testResults_histopathology_hePercentNecrosis,
r.testDetails_amendmentInformation_amendmentType,
r.testDetails_amendmentInformation_amendmentComments,
r.testDetails_amendmentInformation_amendedLabReportID,
r.testDetails_amendmentInformation_amendedBy,
r.testDetails_amendmentInformation_amendedDate,
rCO.Name,
rCO.sourceID,
rCO.contactInformation_phone,
rCO.contactInformation_fax,
rCO.addressInformation_addressLine1,
rCO.addressInformation_city,
rCO.addressInformation_state,
rCO.addressInformation_zipcode,
rCO.addressInformation_country,
rP.organization,
rP.contactInformation_phone,
rP.contactInformation_fax,
rP.addressInformation_addressLine1,
rP.addressInformation_city,
rP.addressInformation_state,
rP.addressInformation_zipcode,
rP.addressInformation_country,
rEPT.fullName,
rEPT.lastName,
rEPT.firstName,
rEPT.middleName,
rEPT.dob,
rEPT.gender,
rEPT.mrn,
rEPT.icd_code,
rEPT.diagnosis,
rEPT.primarySite,
rEPT.lineage,
rEPT.subLineage,
rEPT.contactInformation_phone,
rEPT.addressInformation_addressLine1,
rEPT.addressInformation_city,
rEPT.addressInformation_state,
rEPT.addressInformation_zipcode,
rEPT.addressInformation_country,
rEPT.addressInformation_addressLine2,
rEPT.contactInformation_email,
rEPT.pathologicDiagnosis,
rSER.npi,
rSER.fullName,
rSER.lastName,
rSER.firstName,
rSER.organization,
rSER.sourceID,
rSER.contactInformation_phone,
rSER.contactInformation_fax,
rSER.addressInformation_addressLine1,
rSER.addressInformation_city,
rSER.addressInformation_state,
rSER.addressInformation_zipcode,
rSER.addressInformation_country,
rT.testName,
rT.TestCode,
rt.platformTechnology,
rt.testMethodology,
rt.liquidBiopsySpecimenInformation_specimenID,
rt.liquidBiopsySpecimenInformation_specimenAccessionID,
rt.liquidBiopsySpecimenInformation_specimenType,
rt.liquidBiopsySpecimenInformation_specimenSite,
rt.liquidBiopsySpecimenInformation_specimenSiteType,
rt.liquidBiopsySpecimenInformation_specimenCollectionDate,
rt.liquidBiopsySpecimenInformation_specimenReceivedDate,
rt.test_cancellation_reason,
rt.tumorSpecimenInformation_specimenID,
rt.tumorSpecimenInformation_specimenAccessionID,
rt.tumorSpecimenInformation_specimenType,
rt.tumorSpecimenInformation_specimenSite,
rt.tumorSpecimenInformation_specimenCollectionDate,
rt.tumorSpecimenInformation_specimenReceivedDate,
rt.tumorSpecimenInformation_specimenSiteType,
rt.testResults_expressionAlteration_resultCount,
rt.testResults_expressionAlteration_expressionType,
rt.testResults_expressionAlteration_biomarkerName,
rt.testResults_expressionAlteration_result,
rt.testResults_expressionAlteration_result_group,
rt.testResults_expressionAlteration_gene,
rt.testResults_expressionAlteration_intensity,
rt.testResults_expressionAlteration_stainPercent,
rt.testResults_expressionAlteration_threshold,
rt.testResults_expressionAlteration_isExpressed,
rt.testResults_expressionAlteration_genomicSource,
rt.testResults_expressionAlteration_equivocal,
rt.testResults_histopathology_resultCount,
rt.testResults_histopathology_hePercentTumorNuclei,
rt.testResults_histopathology_hePercentNonCarcinomaNuclei,
rt.testResults_histopathology_hePercentNecrosis,
rt.testResults_histopathology_heSurfaceArea,
rt.testResults_expressionAlteration_tpScore,
rt.testResults_expressionAlteration_score,
rt.testResults_expressionAlteration_tcResult,
rt.testResults_expressionAlteration_tcIntensity,
rt.testResults_expressionAlteration_tcStainPercent,
rt.testResults_expressionAlteration_tcThreshold,
rt.testResults_expressionAlteration_icResult,
rt.testResults_expressionAlteration_icStainPercent,
rt.testResults_expressionAlteration_icThreshold,
DET.labName,
DET.clia,
DET.cap,
DET.iso,
DET.labAddress,
DET.labCity,
DET.labState,
DET.labZip,
DET.labPhone,
DET.labFax,
DET.medicalDirector,
DET.testName,
DET.testCode,
DET.clientReqNumber,
DET.labSchemaVersion,
DET.labReportVersion,
DET.labReportID,
DET.reportType,
DET.orderedDate,
DET.receivedDate,
DET.importantNotes,
DET.approvalInformation_approvedBy,
DET.approvalInformation_approveDate,
DET.amendmentInformation_amendmentType,
DET.amendmentInformation_amendmentComments,
DET.amendmentInformation_amendedLabReportID,
DET.amendmentInformation_amendedBy,
DET.amendmentInformation_amendedDate
FROM MDW_XML_Staging.Caris.ReportMaster RM
INNER JOIN MDW_XML_Staging.Caris.Root R on RM.AccessionID=R.AccessionID and R.FileHash=RM.FileHash
LEFT OUTER JOIN MDW_XML_Staging.Caris.root_healthcareOrganization rCO on RCO.FileHash=R.FileHash and RCO.AccessionID=R.AccessionID and rCO.name <>'' and rCO.name is not null
LEFT OUTER JOIN MDW_XML_Staging.Caris.root_pathologistInformation rP on R.FileHash=rP.FileHash and R.AccessionID=rP.AccessionID and rP.organization is not null and rP.organization<>''
LEFT OUTER JOIN MDW_XML_Staging.Caris.root_patientInformation rEPT on r.FileHash=rEPT.FileHash and r.AccessionID=rEPT.AccessionID and rEPT.lastName is not null and rEPT.lastName <> ''
LEFT OUTER JOIN MDW_XML_Staging.Caris.root_physicianInformation rSER on r.FileHash=rSER.FileHash and rSER.AccessionID=r.AccessionID and rSER.lastName is not null and rSER.lastName <> ''
LEFT OUTER JOIN MDW_XML_Staging.Caris.root_tests rT on r.FileHash=rT.FileHash and r.AccessionID=rT.AccessionID and rT.testName is not null and rT.TestName <> ''
LEFT OUTER JOIN MDW_XML_Staging.Caris.root_testDetails DET on r.FileHash=DET.FileHash and r.AccessionID=DET.AccessionID and DET.labName is not null and DET.labName <> ''
WHERE CAST(RM.LoadDtm as Date)>@MaxLoad

INSERT INTO br.Caris_Results

Select DISTINCT
-- Modified 3/14/2025 - Srithaj
--TR.AccessionID,
RM.AccessionID, rT.TestCode, rt.tumorSpecimenInformation_specimenAccessionID
	,try_Cast(RM.LoadDtm as Date) LoadDtm
	,[tumorMutationBurden_resultCount]
      ,[tumorMutationBurden_biomarkerName]
      ,[tumorMutationBurden_result_group]
      ,[tumorMutationBurden_mutationBurdenCall]
      ,[tumorMutationBurden_mutationBurdenScore]
      ,[tumorMutationBurden_mutationBurdenUnit]
      ,[tumorMutationBurden_interpretation]
      ,[tumorMutationBurden_labSpecific_tumorFraction]
      ,[microsatelliteInstability_resultCount]
      ,[microsatelliteInstability_biomarkerName]
      ,[microsatelliteInstability_msiCall]
      ,[microsatelliteInstability_result_group]
      ,[microsatelliteInstability_interpretation]
      ,[pharmacogenomicsAlteration_resultCount]
      ,[pharmacogenomicsAlteration_biomarkerName]
      ,[pharmacogenomicsAlteration_result]
      ,[pharmacogenomicsAlteration_result_group]
      ,[pharmacogenomicsAlteration_gene]
      ,[pharmacogenomicsAlteration_chromosomalPosition]
      ,[pharmacogenomicsAlteration_totalActivityScore]
      ,[pharmacogenomicsAlteration_dpydphenotype]
      ,[pharmacogenomicsAlteration_genomeBuild]
      ,[pharmacogenomicsAlteration_genomicSource]
      ,[genomicAlteration_resultCount]
      ,[genomicAlteration_biomarkerName]
      ,[genomicAlteration_result_group]
      ,[genomicAlteration_gene]
      ,[genomicAlteration_genomeBuild]
      ,[genomicAlteration_genomicSource]
      ,[genomicAlteration_mhClass]
      ,[genomicAlteration_genotype]
      ,[genomicAlteration_result]
      ,[genomicAlteration_hgvsCodingChange]
      ,[genomicAlteration_hgvsProteinChange]
      ,[genomicAlteration_chromosome]
      ,[genomicAlteration_exon]
      ,[genomicAlteration_alterationDetails_transcriptAlterationDetails_referenceNucleotide]
      ,[genomicAlteration_alterationDetails_transcriptAlterationDetails_observedNucleotide]
      ,[genomicAlteration_alterationDetails_transcriptAlterationDetails_transcriptStartPosition]
      ,[genomicAlteration_alterationDetails_transcriptAlterationDetails_transcriptStopPosition]
      ,[genomicAlteration_alterationDetails_transcriptAlterationDetails_transcriptID]
      ,[genomicAlteration_alterationDetails_transcriptAlterationDetails_transcriptIDSource]
      ,[genomicAlteration_variantSource]
      ,[genomicAlteration_buffyCoatFrequency]
      ,[genomicAlteration_plasmaVariantFrequency]
      ,[genomicAlteration_alleleFrequencyInformation_alleleFrequency]
      ,[genomicAlteration_readInformation_readDepth]
      ,[pharmacogenomicsAlteration_interpretation]
      ,[genomicAlteration_therapyRecommendation_therapyName]
      ,[genomicAlteration_therapyRecommendation_therapyAssociation]
      ,[genomicAlteration_therapyRecommendation_biomarkerLevel]
      ,[copyNumberAlteration_resultCount]
      ,[copyNumberAlteration_biomarkerName]
      ,[copyNumberAlteration_gene]
      ,[copyNumberAlteration_result]
      ,[copyNumberAlteration_result_group]
      ,[copyNumberAlteration_chromosome]
      ,[copyNumberAlteration_genomicCoordinates]
      ,[copyNumberAlteration_genomeBuild]
      ,[copyNumberAlteration_copyNumberType]
      ,[copyNumberAlteration_copyNumber]
      ,[pharmacogenomicsAlteration_hgvsCodingChange]
      ,[pharmacogenomicsAlteration_hgvsProteinChange]
      ,[pharmacogenomicsAlteration_chromosome]
      ,[pharmacogenomicsAlteration_legacyName]
      ,[pharmacogenomicsAlteration_rsID]
      ,[pharmacogenomicsAlteration_zygosity]
      ,[pharmacogenomicsAlteration_transcriptID]
      ,[pharmacogenomicsAlteration_cpicDefinedPhenotype]
      ,[pharmacogenomicsAlteration_variantActivityScore]
      ,[pharmacogenomicsAlteration_therapyRecommendation_therapyName]
      ,[pharmacogenomicsAlteration_therapyRecommendation_therapyAssociation]
      ,[expressionAlteration_resultCount]
      ,[expressionAlteration_expressionType]
      ,[expressionAlteration_biomarkerName]
      ,[expressionAlteration_result]
      ,[expressionAlteration_result_group]
      ,[expressionAlteration_gene]
      ,[expressionAlteration_intensity]
      ,[expressionAlteration_stainPercent]
      ,[expressionAlteration_threshold]
      ,[expressionAlteration_isExpressed]
      ,[expressionAlteration_genomicSource]
      ,[expressionAlteration_equivocal]
      ,[histopathology_resultCount]
      ,[histopathology_hePercentTumorNuclei]
      ,[histopathology_hePercentNonCarcinomaNuclei]
      ,[histopathology_hePercentNecrosis]
      ,[genomicAlteration_wildtypeBiomarker]
      ,[genomicAlteration_interpretation]
      ,[genomicAlteration_dbVarID]
      ,[genomicAlteration_molecularConsequence]
      ,[tumorMutationBurden_genomicSource]
      ,[tumorMutationBurden_therapyRecommendation_therapyName]
      ,[tumorMutationBurden_therapyRecommendation_therapyAssociation]
      ,[tumorMutationBurden_therapyRecommendation_biomarkerLevel]
      ,[tumorMutationBurden_labSpecific_analysisConfigurationName]
      ,[tumorMutationBurden_labSpecific_analysisConfigurationVersion]
      ,[tumorMutationBurden_labSpecific_analysisPipelineName]
      ,[tumorMutationBurden_labSpecific_analysisPipelineVersion]
      ,[tumorMutationBurden_labSpecific_NGSPanelName]
      ,[tumorMutationBurden_labSpecific_NGSPanelVersion]
      ,[microsatelliteInstability_genomicSource]
      ,[microsatelliteInstability_labSpecific_analysisConfigurationName]
      ,[microsatelliteInstability_labSpecific_analysisConfigurationVersion]
      ,[microsatelliteInstability_labSpecific_analysisPipelineName]
      ,[microsatelliteInstability_labSpecific_analysisPipelineVersion]
      ,[microsatelliteInstability_labSpecific_NGSPanelName]
      ,[microsatelliteInstability_labSpecific_NGSPanelVersion]
      ,[genomicLevelHeterozygosity_resultCount]
      ,[genomicLevelHeterozygosity_biomarkerName]
      ,[genomicLevelHeterozygosity_result]
      ,[genomicLevelHeterozygosity_LOHpercentage]
      ,[genomicLevelHeterozygosity_result_group]
      ,[genomicLevelHeterozygosity_genomicSource]
      ,[genomicLevelHeterozygosity_interpretation]
      ,[genomicLevelHeterozygosity_labSpecific_analysisConfigurationName]
      ,[genomicLevelHeterozygosity_labSpecific_analysisConfigurationVersion]
      ,[genomicLevelHeterozygosity_labSpecific_analysisPipelineName]
      ,[genomicLevelHeterozygosity_labSpecific_analysisPipelineVersion]
      ,[genomicLevelHeterozygosity_labSpecific_NGSPanelName]
      ,[genomicLevelHeterozygosity_labSpecific_NGSPanelVersion]
      ,[genomicAlteration_labSpecific_analysisConfigurationName]
      ,[genomicAlteration_labSpecific_analysisConfigurationVersion]
      ,[genomicAlteration_labSpecific_analysisPipelineName]
      ,[genomicAlteration_labSpecific_analysisPipelineVersion]
      ,[genomicAlteration_labSpecific_NGSPanelName]
      ,[genomicAlteration_labSpecific_NGSPanelVersion]
      ,[copyNumberAlteration_labSpecific_analysisConfigurationName]
      ,[copyNumberAlteration_labSpecific_analysisConfigurationVersion]
      ,[copyNumberAlteration_labSpecific_analysisPipelineName]
      ,[copyNumberAlteration_labSpecific_analysisPipelineVersion]
      ,[copyNumberAlteration_labSpecific_NGSPanelName]
      ,[copyNumberAlteration_labSpecific_NGSPanelVersion]
      ,[translocation_resultCount]
      ,[translocation_gene]
      ,[translocation_biomarkerName]
      ,[translocation_result]
      ,[translocation_result_group]
      ,[translocation_labSpecific_analysisConfigurationName]
      ,[translocation_labSpecific_analysisConfigurationVersion]
      ,[translocation_labSpecific_analysisPipelineName]
      ,[translocation_labSpecific_analysisPipelineVersion]
      ,[translocation_labSpecific_NGSPanelName]
      ,[translocation_labSpecific_NGSPanelVersion]
      ,[translocation_genomicSource]
      ,[translocation_genomeBuild]
      ,[translocation_fusionISOForm]
      ,[translocation_gene1]
      ,[translocation_exon1]
      ,[translocation_transcriptID1]
      ,[translocation_gene2]
      ,[translocation_exon2]
      ,[translocation_transcriptID2]
      ,[translocation_genomicBreakpoint]
      ,[expressionAlteration_tpScore]
      ,[expressionAlteration_score]
      ,[histopathology_heSurfaceArea]
      ,[wtsExpression_gene]
      ,[wtsExpression_tpmPercentile]
      ,[eKarotypeGraph]
      ,[copyNumberAlteration_genomicSource]
      ,[translocation_interpretation]
      ,[translocation_therapyRecommendation_therapyName]
      ,[translocation_therapyRecommendation_therapyAssociation]
      ,[translocation_therapyRecommendation_biomarkerLevel]
      ,[expressionAlteration_cpScore]
      ,[expressionAlteration_tcResult]
      ,[expressionAlteration_tcIntensity]
      ,[expressionAlteration_tcStainPercent]
      ,[expressionAlteration_tcThreshold]
      ,[expressionAlteration_icResult]
      ,[expressionAlteration_icStainPercent]
      ,[expressionAlteration_icThreshold]
      ,[genomicScarScore_resultCount]
      ,[genomicScarScore_biomarkerName]
      ,[genomicScarScore_result]
      ,[genomicScarScore_score]
      ,[genomicScarScore_result_group]
      ,[genomicScarScore_genomicSource]
      ,[genomicScarScore_labSpecific_analysisConfigurationName]
      ,[genomicScarScore_labSpecific_analysisConfigurationVersion]
      ,[genomicScarScore_labSpecific_analysisPipelineName]
      ,[genomicScarScore_labSpecific_analysisPipelineVersion]
      ,[genomicScarScore_labSpecific_NGSPanelName]
      ,[genomicScarScore_labSpecific_NGSPanelVersion]
      ,[microsatelliteInstability_therapyRecommendation_therapyName]
      ,[microsatelliteInstability_therapyRecommendation_therapyAssociation]
      ,[microsatelliteInstability_therapyRecommendation_biomarkerLevel]
      ,[expressionAlteration_therapyRecommendation_therapyName]
      ,[expressionAlteration_therapyRecommendation_therapyAssociation]
      ,[expressionAlteration_therapyRecommendation_biomarkerLevel]
      ,[pathogenResult_pathogen]
      ,[pathogenResult_reads]
      ,[pathogenResult_result]
      ,[pathogenResult_threshold]
      ,[eGPSImagePath]
      ,[copyNumberAlteration_copyNumberControl]
      ,[copyNumberAlteration_copyNumberCounted]
      ,[copyNumberAlteration_copyNumberRatio]
      ,[copyNumberAlteration_threshold]
      ,[copyNumberAlteration_therapyRecommendation_therapyName]
      ,[copyNumberAlteration_therapyRecommendation_therapyAssociation]
      ,[copyNumberAlteration_therapyRecommendation_biomarkerLevel]
FROM 
MDW_XML_Staging.Caris.ReportMaster RM 
-- Commented 1 line and added 3 lines 3/14/2025 - Srithaj
--INNER JOIN MDW_XML_Staging.Caris.root_tests_testResults TR on RM.FileHash=TR.FileHash and RM.AccessionID=TR.AccessionID
INNER JOIN MDW_XML_Staging.Caris.Root R on RM.AccessionID=R.AccessionID and R.FileHash=RM.FileHash
left outer join MDW_XML_Staging.[Caris].[root_tests] rT on r.FileHash=rT.FileHash and r.AccessionID=rT.AccessionID and R.[RowID] = rT.[ParentRowID]
left outer join MDW_XML_Staging.Caris.root_tests_testResults TR on RM.FileHash=TR.FileHash and RM.AccessionID=TR.AccessionID and rT.[RowID] = TR.[ParentRowID]
WHERE CAST(RM.LoadDtm as Date)>@MaxLoad

Insert into br.Caris_Specimen

Select 
RM.AccessionID,
try_Cast(RM.LoadDtm as Date) LoadDtm,
rS.tumorSpecimenInformation_specimenID,
rS.tumorSpecimenInformation_specimenType,
rs.tumorSpecimenInformation_specimenAccessionID,
rs.tumorSpecimenInformation_specimenSite,
rs.tumorSpecimenInformation_specimenSiteType,
rs.tumorSpecimenInformation_patientAgeatCollection,
rs.tumorSpecimenInformation_specimenCollectionDate,
rs.tumorSpecimenInformation_specimenReceivedDate,
lb.specimenID,
lb.specimenType,
lb.specimenAccessionID,
lb.specimenSite,
lb.specimenCollectionDate,
lb.specimenReceivedDate,
t.specimenID,
t.specimenType,
t.specimenAccessionID,
t.specimenSite,
t.specimenSiteType,
t.patientAgeatCollection,
t.specimenCollectionDate,
t.specimenReceivedDate
FROM MDW_XML_Staging.Caris.ReportMaster RM
INNER JOIN MDW_XML_Staging.Caris.root_specimenInformation rS on RM.FileHash=rS.FileHash and RM.AccessionID=rS.AccessionID
left join MDW_xml_staging.Caris.root_specimenInformation_liquidBiopsySpecimenInformation LB on rS.AccessionID=LB.AccessionID
left join MDW_XML_Staging.Caris.root_specimenInformation_tumorSpecimenInformation T on rS.AccessionID=T.AccessionID
WHERE CAST(RM.LoadDtm as Date)>@MaxLoad

Insert into br.Caris_Therapy

Select
RM.AccessionID,
try_Cast(RM.LoadDtm as Date) LoadDtm,
T.therapyRecommendation_biomarker,
t.therapyRecommendation_method,
t.therapyRecommendation_analyte,
t.therapyRecommendation_result,
T.therapyRecommendation_therapyName,
T.therapyRecommendation_therapyAssociation,
T.therapyRecommendation_biomarkerLevel,
T.therapyRecommendation_testType,
REC.biomarker,
REC.method,
REC.analyte,
REC.result,
REC.therapyName,
REC.therapyAssociation,
REC.biomarkerLevel,
REc.testType
FROM MDW_XML_Staging.Caris.ReportMaster RM
INNER JOIN MDW_XML_Staging.Caris.root_therapies T on RM.AccessionID=T.AccessionID and RM.FileHash=T.FileHash
LEFT JOIN MDW_XML_Staging.Caris.root_therapies_therapyRecommendation Rec on T.AccessionID=Rec.AccessionID and T.FileHash=Rec.FileHash
WHERE CAST(RM.LoadDtm as Date)>@MaxLoad

INSERT INTO BR.Caris_Result_Recs

Select DISTINCT
RM.AccessionID,
try_Cast(RM.LoadDtm as Date) LoadDtm,
CN.therapyName,
CN.therapyAssociation,
CN.biomarkerLevel,
ATR.therapyName,
ATR.therapyAssociation,
ATR.biomarkerLevel,
GA.therapyName,
GA.therapyAssociation,
GA.biomarkerLevel,
MSI.therapyName,
MSI.therapyAssociation,
MSI.biomarkerLevel,
TRA.therapyName,
TRA.therapyAssociation,
TRA.biomarkerLevel,
TMB.therapyName,
TMB.therapyAssociation,
TMB.biomarkerLevel
FROM MDW_XML_Staging.Caris.ReportMaster RM
INNER JOIN MDW_XML_Staging.Caris.root_tests_testResults TR on RM.FileHash=TR.FileHash and RM.AccessionID=TR.AccessionID
--LEFT JOIN MDW_XML_Staging.Caris.testResults_expressionAlteration_gene AG on tr.AccessionID=AG.AccessionID and ag.ParentRowID=TR.RowID and TR.expressionAlteration_resultCount is not null
LEFT JOIN MDW_XML_Staging.Caris.testResults_copyNumberAlteration_therapyRecommendation CN on TR.AccessionID=CN.AccessionID and TR.copyNumberAlteration_resultCount is not null
Left join MDW_XML_Staging.Caris.testResults_expressionAlteration_therapyRecommendation ATR on TR.AccessionID=ATR.AccessionID and ATR.ParentRowID=TR.RowID
left join MDW_XML_Staging.Caris.testResults_genomicAlteration_therapyRecommendation GA on TR.AccessionID=GA.AccessionID and GA.ParentRowID=TR.RowID and tr.genomicAlteration_resultCount is not null
left join MDW_XML_Staging.Caris.testResults_microsatelliteInstability_therapyRecommendation MSI on TR.AccessionID=MSI.AccessionID and TR.RowID=MSI.ParentRowID and tr.microsatelliteInstability_resultCount IS NOT NULL
left join MDW_XML_Staging.Caris.testResults_translocation_therapyRecommendation TRA on TR.AccessionID=TRA.AccessionID and TR.RowID=TRA.ParentRowID and tr.translocation_resultCount IS NOT NULL
left join MDW_XML_Staging.Caris.testResults_tumorMutationBurden_therapyRecommendation TMB ON TR.AccessionID=TMB.AccessionID and TR.RowID=TMB.ParentRowID and tr.tumorMutationBurden_resultCount IS NOT NULL
WHERE CAST(RM.LoadDtm as Date)>@MaxLoad

  
END
