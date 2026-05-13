

-- =============================================
-- Author:		Rees
-- Create date: 2/17/2026
-- Description:	Loads the data from the xml_schema database into the bronze layer of the MDW
-- =============================================
CREATE PROCEDURE [BR].[Driver_CarisLiquid_Bronze_Load_bkup]
	
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

Declare @MaxLoad Date = (Select Max(Cast(LoadDtm as Date)) from br.Caris_ReportTable)


INSERT INTO br.CarisLiquid_Report_Master

Select DISTINCT
RM.ReportMasterID
,RM.FileName
,RM.FilePath
,RM.FileHash
,RM.AccessionID
,RM.LoadDtm
,R.testDetails_labName
,R.testDetails_clia
,R.testDetails_cap
,R.testDetails_iso
,R.testDetails_labAddress
,R.testDetails_labCity
,R.testDetails_labState
,R.testDetails_labZip
,R.testDetails_labPhone
,R.testDetails_labFax
,R.testDetails_medicalDirector
,R.testDetails_testName
,R.testDetails_testCode
,R.testDetails_clientReqNumber
,R.testDetails_labSchemaVersion
,R.testDetails_labReportVersion
,R.testDetails_labReportID
,R.testDetails_reportType
,R.testDetails_orderedDate
,R.testDetails_receivedDate
,R.testDetails_importantNotes
,R.testDetails_approvalInformation_approvedBy
,R.testDetails_approvalInformation_approveDate
,R.patientInformation_fullName
,R.patientInformation_lastName
,R.patientInformation_firstName
,R.patientInformation_middleName
,R.patientInformation_dob
,R.patientInformation_gender
,R.patientInformation_mrn
,R.patientInformation_icd_code
,R.patientInformation_diagnosis
,R.patientInformation_primarySite
,R.patientInformation_lineage
,R.patientInformation_subLineage
,R.patientInformation_contactInformation_phone
,R.patientInformation_addressInformation_addressLine1
,R.patientInformation_addressInformation_city
,R.patientInformation_addressInformation_state
,R.patientInformation_addressInformation_zipcode
,R.patientInformation_addressInformation_country
,R.physicianInformation_npi
,R.physicianInformation_fullName
,R.physicianInformation_lastName
,R.physicianInformation_firstName
,R.physicianInformation_organization
,R.physicianInformation_sourceID
,R.physicianInformation_contactInformation_phone
,R.physicianInformation_contactInformation_fax
,R.physicianInformation_addressInformation_addressLine1
,R.physicianInformation_addressInformation_city
,R.physicianInformation_addressInformation_state
,R.physicianInformation_addressInformation_zipcode
,R.physicianInformation_addressInformation_country
,R.healthcareOrganization_name
,R.healthcareOrganization_sourceID
,R.healthcareOrganization_contactInformation_phone
,R.healthcareOrganization_contactInformation_fax
,R.healthcareOrganization_addressInformation_addressLine1
,R.healthcareOrganization_addressInformation_city
,R.healthcareOrganization_addressInformation_state
,R.healthcareOrganization_addressInformation_zipcode
,R.healthcareOrganization_addressInformation_country
,R.patientInformation_contactInformation_email
,R.pathologistInformation_organization
,R.pathologistInformation_contactInformation_phone
,R.pathologistInformation_contactInformation_fax
,R.pathologistInformation_addressInformation_addressLine1
,R.pathologistInformation_addressInformation_city
,R.pathologistInformation_addressInformation_state
,R.pathologistInformation_addressInformation_zipcode
,R.pathologistInformation_addressInformation_country
,R.therapies_therapyRecommendation_biomarker
,R.therapies_therapyRecommendation_method
,R.therapies_therapyRecommendation_analyte
,R.therapies_therapyRecommendation_result
,R.therapies_therapyRecommendation_therapyName
,R.therapies_therapyRecommendation_therapyAssociation
,R.therapies_therapyRecommendation_biomarkerLevel
,R.patientInformation_addressInformation_addressLine2
,R.tests_testName
,R.tests_testCode
,R.tests_platformTechnology
,R.tests_testMethodology
,R.tests_test_cancellation_reason
,R.tests_liquidBiopsySpecimenInformation_specimenID
,R.tests_liquidBiopsySpecimenInformation_specimenAccessionID
,R.tests_liquidBiopsySpecimenInformation_specimenType
,R.tests_liquidBiopsySpecimenInformation_specimenSite
,R.tests_liquidBiopsySpecimenInformation_specimenSiteType
,R.tests_liquidBiopsySpecimenInformation_specimenCollectionDate
,R.tests_liquidBiopsySpecimenInformation_specimenReceivedDate
,HCO.name
,HCO.sourceID
,HCO.contactInformation_phone
,HCO.contactInformation_fax
,HCO.addressInformation_addressLine1
,HCO.addressInformation_city
,HCO.addressInformation_state
,HCO.addressInformation_zipcode
,HCO.addressInformation_country
,PTH.organization
,PTH.contactInformation_phone
,PTH.contactInformation_fax
,PTH.addressInformation_addressLine1
,PTH.addressInformation_city
,PTH.addressInformation_state
,PTH.addressInformation_zipcode
,PTH.addressInformation_country
,PAT.fullName
,PAT.lastName
,PAT.firstName
,PAT.middleName
,PAT.dob
,PAT.gender
,PAT.mrn
,PAT.icd_code
,PAT.diagnosis
,PAT.primarySite
,PAT.lineage
,PAT.subLineage
,PAT.contactInformation_phone
,PAT.addressInformation_addressLine1
,PAT.addressInformation_city
,PAT.addressInformation_state
,PAT.addressInformation_zipcode
,PAT.addressInformation_country
,PAT.contactInformation_email
,PAT.addressInformation_addressLine2
,PHY.npi
,PHY.fullName
,PHY.lastName
,PHY.firstName
,PHY.organization
,PHY.sourceID
,PHY.contactInformation_phone
,PHY.contactInformation_fax
,PHY.addressInformation_addressLine1
,PHY.addressInformation_city
,PHY.addressInformation_state
,PHY.addressInformation_zipcode
,PHY.addressInformation_country
,LBS.specimenID
,LBS.specimenType
,LBS.specimenAccessionID
,LBS.specimenSite
,LBS.specimenCollectionDate
,LBS.specimenReceivedDate
,DET.labName
,DET.clia
,DET.cap
,DET.iso
,DET.labAddress
,DET.labCity
,DET.labState
,DET.labZip
,DET.labPhone
,DET.labFax
,DET.medicalDirector
,DET.testName
,DET.testCode
,DET.clientReqNumber
,DET.labSchemaVersion
,DET.labReportVersion
,DET.labReportID
,DET.reportType
,DET.orderedDate
,DET.receivedDate
,DET.importantNotes
,DET.approvalInformation_approvedBy
,DET.approvalInformation_approveDate
,TST.testName
,TST.testCode
,TST.platformTechnology
,TST.testMethodology
,TST.liquidBiopsySpecimenInformation_specimenID
,TST.liquidBiopsySpecimenInformation_specimenAccessionID
,TST.liquidBiopsySpecimenInformation_specimenType
,TST.liquidBiopsySpecimenInformation_specimenSite
,TST.liquidBiopsySpecimenInformation_specimenSiteType
,TST.liquidBiopsySpecimenInformation_specimenCollectionDate
,TST.liquidBiopsySpecimenInformation_specimenReceivedDate
,TST.test_cancellation_reason
FROM MDW_XML_Staging.CarisLiquid.ReportMaster RM
INNER JOIN MDW_XML_Staging.CarisLiquid.Root R on RM.FileHash=R.FileHash and R.AccessionID=RM.AccessionID
LEFT JOIN MDW_XML_Staging.CarisLiquid.root_healthcareOrganization HCO on R.FileHash=HCO.FileHash and HCO.ParentRowID=R.RowID and HCO.AccessionID=R.AccessionID
LEFT JOIN MDW_XML_Staging.CarisLiquid.root_pathologistInformation PTH on R.FileHash=PTH.FileHash and PTH.ParentRowID=R.RowID and PTH.AccessionID=R.AccessionID
LEFT JOIN MDW_XML_Staging.CarisLiquid.root_patientInformation PAT on R.FileHash=PTH.FileHash and PAT.ParentRowID=R.RowID and PAT.AccessionID=R.AccessionID
LEFT JOIN MDW_XML_Staging.CarisLiquid.root_physicianInformation PHY on R.FileHash=PTH.FileHash and PHY.ParentRowID=R.RowID and PHY.AccessionID=R.AccessionID
LEFT JOIN MDW_XML_Staging.CarisLiquid.root_tests TST on R.FileHash=TST.FileHash and R.AccessionID=TST.AccessionID and R.RowID=TST.ParentRowID
LEFT JOIN MDW_XML_Staging.CarisLiquid.root_testDetails DET on r.FileHash=DET.FileHash and R.AccessionID=DET.AccessionID and R.RowID=DET.ParentRowID
LEFT JOIN MDW_XML_Staging.CarisLiquid.root_specimenInformation SI on R.FileHash=SI.FileHash and R.RowID=SI.ParentRowID
LEFT JOIN MDW_XML_Staging.CarisLiquid.root_specimenInformation_liquidBiopsySpecimenInformation LBS on R.FileHash=LBS.FileHash and R.AccessionID=LBS.AccessionID and LBS.ParentRowID=SI.RowID
Where Cast(RM.LoadDtm as Date)>@MaxLoad


INSERT INTO BR.CarisLiquid_Results
Select DISTINCT 
RM.AccessionID
,tumorMutationBurden_resultCount
,tumorMutationBurden_biomarkerName
,tumorMutationBurden_result_group
,tumorMutationBurden_mutationBurdenCall
,tumorMutationBurden_mutationBurdenScore
,tumorMutationBurden_mutationBurdenUnit
,tumorMutationBurden_interpretation
,tumorMutationBurden_labSpecific_tumorFraction
,microsatelliteInstability_resultCount
,microsatelliteInstability_biomarkerName
,microsatelliteInstability_msiCall
,microsatelliteInstability_result_group
,microsatelliteInstability_interpretation
,pharmacogenomicsAlteration_resultCount
,pharmacogenomicsAlteration_biomarkerName
,pharmacogenomicsAlteration_result
,pharmacogenomicsAlteration_result_group
,pharmacogenomicsAlteration_gene
,pharmacogenomicsAlteration_chromosomalPosition
,pharmacogenomicsAlteration_totalActivityScore
,pharmacogenomicsAlteration_dpydphenotype
,pharmacogenomicsAlteration_genomeBuild
,pharmacogenomicsAlteration_genomicSource
,genomicAlteration_resultCount
,genomicAlteration_biomarkerName
,genomicAlteration_result_group
,genomicAlteration_gene
,genomicAlteration_genomeBuild
,genomicAlteration_genomicSource
,genomicAlteration_mhClass
,genomicAlteration_genotype
,genomicAlteration_result
,genomicAlteration_hgvsCodingChange
,genomicAlteration_hgvsProteinChange
,genomicAlteration_chromosome
,genomicAlteration_exon
,genomicAlteration_alterationDetails_transcriptAlterationDetails_referenceNucleotide
,genomicAlteration_alterationDetails_transcriptAlterationDetails_observedNucleotide
,genomicAlteration_alterationDetails_transcriptAlterationDetails_transcriptStartPosition
,genomicAlteration_alterationDetails_transcriptAlterationDetails_transcriptStopPosition
,genomicAlteration_alterationDetails_transcriptAlterationDetails_transcriptID
,genomicAlteration_alterationDetails_transcriptAlterationDetails_transcriptIDSource
,genomicAlteration_variantSource
,genomicAlteration_buffyCoatFrequency
,genomicAlteration_plasmaVariantFrequency
,genomicAlteration_alleleFrequencyInformation_alleleFrequency
,genomicAlteration_readInformation_readDepth
,pharmacogenomicsAlteration_interpretation
,genomicAlteration_therapyRecommendation_therapyName
,genomicAlteration_therapyRecommendation_therapyAssociation
,genomicAlteration_therapyRecommendation_biomarkerLevel
,copyNumberAlteration_resultCount
,copyNumberAlteration_biomarkerName
,copyNumberAlteration_gene
,copyNumberAlteration_result
,copyNumberAlteration_result_group
,copyNumberAlteration_chromosome
,copyNumberAlteration_genomicCoordinates
,copyNumberAlteration_genomeBuild
,copyNumberAlteration_copyNumberType
,copyNumberAlteration_copyNumber
,pharmacogenomicsAlteration_hgvsCodingChange
,pharmacogenomicsAlteration_hgvsProteinChange
,pharmacogenomicsAlteration_chromosome
,pharmacogenomicsAlteration_legacyName
,pharmacogenomicsAlteration_rsID
,pharmacogenomicsAlteration_zygosity
,pharmacogenomicsAlteration_transcriptID
,pharmacogenomicsAlteration_cpicDefinedPhenotype
,pharmacogenomicsAlteration_variantActivityScore
,pharmacogenomicsAlteration_therapyRecommendation_therapyName
,pharmacogenomicsAlteration_therapyRecommendation_therapyAssociation
,microsatelliteInstability_therapyRecommendation_therapyName
,microsatelliteInstability_therapyRecommendation_therapyAssociation
,microsatelliteInstability_therapyRecommendation_biomarkerLevel
,therapyName
,therapyAssociation
,biomarkerLevel
From MDW_XML_Staging.CarisLiquid.ReportMaster RM 
INNER JOIN MDW_XML_Staging.CarisLiquid.root_tests_testResults TR on RM.FileHash=TR.FileHash and RM.AccessionID=TR.AccessionID
LEFT JOIN MDW_XML_Staging.CarisLiquid.testResults_genomicAlteration_therapyRecommendation GA on TR.AccessionID=GA.AccessionID and TR.RowID=GA.ParentRowID and TR.FileHash=GA.FileHash
Where Cast(RM.LoadDtm as Date)>@MaxLoad

INSERT INTO br.CarisLiquid_Therapies
SELECT DISTINCT
RM.AccessionID
,RT.therapyRecommendation_biomarker
,RT.therapyRecommendation_method
,RT.therapyRecommendation_analyte
,RT.therapyRecommendation_result
,RT.therapyRecommendation_therapyName
,RT.therapyRecommendation_therapyAssociation
,RT.therapyRecommendation_biomarkerLevel
,REC.biomarker
,REC.method
,REC.analyte
,REC.result
,REC.therapyName
,REC.therapyAssociation
,REC.biomarkerLevel
From MDW_XML_Staging.CarisLiquid.ReportMaster RM
INNER JOIN MDW_XML_Staging.CarisLiquid.Root R on RM.AccessionID=R.AccessionID and RM.FileHash=R.FileHash
INNER JOIN MDW_XML_Staging.CarisLiquid.root_therapies RT on R.AccessionID=RT.AccessionID and R.FileHash=RT.FileHash and R.RowID=RT.ParentRowID
LEFT JOIN MDW_XML_Staging.CarisLiquid.root_therapies_therapyRecommendation REC on RT.AccessionID=REC.AccessionID and RT.FileHash=REC.FileHash and RT.RowID=REC.ParentRowID
Where Cast(RM.LoadDtm as Date)>@MaxLoad  

END
