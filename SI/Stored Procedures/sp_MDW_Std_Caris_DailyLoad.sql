



-- =============================================
-- Author:		Srithaj
-- Create date: 3/16/2026
-- Description:	insert new lab results from [SI].[Caris_Results] and [SI].[Caris_ReportTable] to [MDW].[SI].[MDW_Std_Caris]
-- 				If its a duplicate record, remove that records from SI.MDW_Std_Caris to SI.MDW_Std_Caris_Deleted
--				before inserting the updated records to [MDW].[SI].[MDW_Std_Caris];				
-- =============================================
CREATE PROCEDURE [SI].[sp_MDW_Std_Caris_DailyLoad] 
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;
Declare @LastLoadDt Date;
set @LastLoadDt = (Select Max(try_cast([Staging_load_date] as date)) from [SI].[MDW_Std_CARIS])
if @LastLoadDt is null begin set @LastLoadDt = '2026-01-01' end;

-- check if the same Accession and Testcodes are already in the MDW_Std_Caris table and move those records to deleted table
	insert SI.MDW_Std_Caris_Deleted
	select T1.*, getDate() as Deleted_date
	from [SI].[MDW_Std_CARIS] T1,
	(select distinct HASHBYTES('SHA2_256',CONCAT(T1.AccessionID, T1.testCode, coalesce(T1.tumorSpecimenInformation_specimenAccessionID, 'null'))) as ID
	from [SI].[Caris_ReportTable] T1
	where try_cast([LoadDtm] as date) > @LastLoadDt
	) T2
	where T1.ID = T2.ID;

	delete T1
	from [SI].[MDW_Std_CARIS] T1,
	(select distinct HASHBYTES('SHA2_256',CONCAT(T1.AccessionID, T1.testCode, coalesce(T1.tumorSpecimenInformation_specimenAccessionID, 'null'))) as ID
	from [SI].[Caris_ReportTable] T1
	where try_cast([LoadDtm] as date) > @LastLoadDt
	) T2
	where T1.ID = T2.ID;

-- insert new records
insert into [SI].[MDW_Std_Caris]
select 
HASHBYTES('SHA2_256',CONCAT(T1.AccessionID, T1.testCode, coalesce(T1.tumorSpecimenInformation_specimenAccessionID, 'null'))) as ID,
T1.labName as ReferenceLab,
cast(null as varchar(500)) as ReferralLab,
T1.[FileName] as InputFile,
T1.AccessionID as AccessionNumber,
T1.testDetails_clientReqNumber as OrderID,
T1.reportType as ReportType,
T1.orderedDate as OrderDate,
T1.orderedDate as OrderDate_txopm,
cast(null as datetime) as CollectionDate_normal,
T1.tumorSpecimenInformation_specimenCollectionDate as CollectionDate_tumor,
cast(null as datetime) as ReceiveDate_normal,
T1.specimenInformation_tumorSpecimenInformation_specimenReceivedDate as ReceiveDate_tumor,
coalesce(T1.amendmentInformation_amendedDate, T1.approvalInformation_approveDate) as ApproveDate,
coalesce(T1.amendmentInformation_amendedDate, T1.approvalInformation_approveDate) as ReportDate,
cast(null as datetime) as ApproveOrReportDate_txopm,
cast(null as varchar(500)) as PatientFullName_txopm,
T1.patientInformation_fullName as PatientFullName,
T1.patientInformation_lastName as PatientLastName,
T1.patientInformation_firstName as PatientFirstName,
T1.patientInformation_middleName as PatientMiddleName,
T1.patientInformation_mrn as MRN,
T1.patientInformation_dob as DOB,
T1.patientInformation_gender as Gender,
cast(null as varchar(500)) as CancerType_txopm,
T1.patientInformation_diagnosis as Diagnosis,
cast(null as varchar(256)) as DiagnosisCode,
T1.lineage as Lineage,
T1.primarySite as PrimaryTumorSite,
coalesce(T2.tumorMutationBurden_labSpecific_NGSPanelName + '-' + T2.tumorMutationBurden_labSpecific_NGSPanelVersion,
T2.microsatelliteInstability_labSpecific_NGSPanelName  + '-' +  T2.microsatelliteInstability_labSpecific_NGSPanelVersion,
T2.genomicLevelHeterozygosity_labSpecific_NGSPanelName  + '-' +  T2.genomicLevelHeterozygosity_labSpecific_NGSPanelVersion,
T2.genomicAlteration_labSpecific_NGSPanelName  + '-' +  T2.genomicAlteration_labSpecific_NGSPanelVersion,
T2.copyNumberAlteration_labSpecific_NGSPanelName + '-' +  T2.copyNumberAlteration_labSpecific_NGSPanelVersion,
T2.translocation_labSpecific_NGSPanelName  + '-' +  T2.translocation_labSpecific_NGSPanelVersion,
T2.genomicScarScore_labSpecific_NGSPanelName  + '-' +  T2.genomicScarScore_labSpecific_NGSPanelVersion--,
---T2.expressionAlteration_labSpecific_NGSPanelName + '-' +  T2.expressionAlteration_labSpecific_NGSPanelVersion,
--T2.pharmacogenomicsAlteration_labSpecific_NGSPanelName  + '-' +  T2.pharmacogenomicsAlteration_labSpecific_NGSPanelVersion
) as PanelName,
T1.testDetails_testName as TestName,
coalesce(T2.tumorMutationBurden_biomarkerName,
T2.microsatelliteInstability_biomarkerName,
T2.pharmacogenomicsAlteration_biomarkerName,
T2.genomicAlteration_biomarkerName,
T2.copyNumberAlteration_biomarkerName,
T2.expressionAlteration_biomarkerName,
T2.genomicLevelHeterozygosity_biomarkerName,
T2.translocation_biomarkerName,
T2.genomicScarScore_biomarkerName) as Biomarker,
cast(null as varchar(256)) as Biomarker_HUGO_txopm,
cast(null as varchar(256)) as BiomarkerType_txopm,
coalesce(case when T2.genomicAlteration_result = 'Other' then genomicAlteration_result_group else genomicAlteration_result end, 
case when T2.pharmacogenomicsAlteration_result = 'Other' then pharmacogenomicsAlteration_result_group else pharmacogenomicsAlteration_result end, 
case when T2.copyNumberAlteration_result = 'Other' then copyNumberAlteration_result_group else copyNumberAlteration_result end, 
case when T2.expressionAlteration_result = 'Other' then expressionAlteration_result_group else expressionAlteration_result end, 
case when T2.genomicLevelHeterozygosity_result = 'Other' then genomicLevelHeterozygosity_result_group else genomicLevelHeterozygosity_result end, 
case when T2.genomicScarScore_result = 'Other' then genomicScarScore_result_group else genomicScarScore_result end, 
--case when T2.pathogenResult_result = 'Other' then pathogenResult_result_group else pathogenResult_result end
T2.pathogenResult_result,
-- added as per AnnMarier Findings
T2.tumorMutationBurden_mutationBurdenCall, 
T2.microsatelliteInstability_msiCall
)	as RawResult,
cast(null as varchar(256)) as RawResult_txopm,
coalesce(T2.genomicAlteration_hgvsCodingChange, T2.pharmacogenomicsAlteration_hgvsCodingChange) as DNAAlteration,
cast(null as varchar(2000)) as DNAAlteration_txopm,
coalesce(T2.genomicAlteration_hgvsProteinChange, T2.pharmacogenomicsAlteration_hgvsProteinChange) as ProteinAlteration,
cast(null as varchar(50)) as ProteinAlteration_3LC_txopm,
cast(null as varchar(50)) as ProteinAlteration_1LC_txopm,
coalesce(T2.genomicAlteration_variantSource,
T2.pharmacogenomicsAlteration_genomicSource,
T2.microsatelliteInstability_genomicSource,
T2.tumorMutationBurden_genomicSource,
T2.genomicLevelHeterozygosity_genomicSource,
T2.genomicScarScore_genomicSource,
T2.translocation_genomicSource,
T2.expressionAlteration_genomicSource) as VariantOrigin,
coalesce(T2.genomicAlteration_result, 
copyNumberAlteration_result_group, 
T2.microsatelliteInstability_result_group,
T2.expressionAlteration_result_group,
T2.tumorMutationBurden_result_group,
T2.genomicLevelHeterozygosity_result_group,
T2.translocation_result_group) as ClinicalSignificance,
cast(null as varchar(2000)) as ClinicalTier,
cast(null as varchar(2000)) as ClinicalTier_LOE,
cast(null as varchar(500)) as ClinicalSignificance_txopm,
cast(null as varchar(500)) as ClinicalTier_txopm,
coalesce(T2.genomicAlteration_interpretation,
T2.pharmacogenomicsAlteration_therapyRecommendation_therapyAssociation,
T2.genomicLevelHeterozygosity_interpretation,
T2.translocation_interpretation,
T2.expressionAlteration_result_group,
T2.tumorMutationBurden_interpretation,
T2.microsatelliteInstability_interpretation) as Interpretation,
T2.genomicAlteration_molecularConsequence as VariantType,
cast(null as varchar(500)) as VariantType_txopm,
T2.pharmacogenomicsAlteration_zygosity + ' -' + T2.pharmacogenomicsAlteration_cpicDefinedPhenotype as VariantDescription,
cast(null as varchar(2000)) as VariantDescription_txopm,
T2.genomicAlteration_readInformation_readDepth as ReadDepth,
T2.genomicAlteration_alleleFrequencyInformation_alleleFrequency as AlleleFrequency,
T2.genomicAlteration_alterationDetails_transcriptAlterationDetails_transcriptStartPosition as StartPositon,
T2.genomicAlteration_alterationDetails_transcriptAlterationDetails_transcriptStopPosition as StopPosition,
genomicAlteration_alterationDetails_transcriptAlterationDetails_referenceNucleotide as ReferenceAllele,
genomicAlteration_alterationDetails_transcriptAlterationDetails_observedNucleotide as VariantAllele,
coalesce(T2.pharmacogenomicsAlteration_chromosomalPosition, T2.translocation_genomicBreakpoint) as Position,
coalesce(T2.genomicAlteration_exon, 
T2.translocation_exon1 + '-' + T2.translocation_exon2) as Exon,
T2.tumorMutationBurden_labSpecific_tumorFraction as Tumor_Fraction,
T2.tumorMutationBurden_labSpecific_tumorFraction as Change_Per_MB,
T2.tumorMutationBurden_mutationBurdenScore as Protein_Change,
T2.expressionAlteration_intensity as IHC_PositiveSCore,
case when coalesce(T2.tumorMutationBurden_biomarkerName,
T2.microsatelliteInstability_biomarkerName,
T2.pharmacogenomicsAlteration_biomarkerName,
T2.genomicAlteration_biomarkerName,
T2.copyNumberAlteration_biomarkerName,
T2.expressionAlteration_biomarkerName,
T2.genomicLevelHeterozygosity_biomarkerName,
T2.translocation_biomarkerName,
T2.genomicScarScore_biomarkerName) like '%PD-L1 (22c3)%' then
T2.expressionAlteration_intensity else null end as IHC_Score,
cast(null as varchar(500)) as IHC_PercentImmuneCellStaining,
T2.expressionAlteration_stainPercent as IHC_Percent_Staining,
cast(null as varchar(500)) as Score,
T2.genomicLevelHeterozygosity_LOHpercentage as Percentage_Genome_wide_LOH,
cast(null as varchar(500)) as AdditionalTestResult_1_Measure,
cast(null as varchar(5000)) as AdditionalTestResult_1_Value,
cast(null as varchar(500)) as AdditionalTestResult_2_Measure,
cast(null as varchar(5000)) as AdditionalTestResult_2_Value,
cast(null as varchar(500)) as AdditionalTestResult_3_Measure,
cast(null as varchar(5000)) as AdditionalTestResult_3_Value,
cast(null as varchar(500)) as AdditionalTestResult_4_Measure,
cast(null as varchar(5000)) as AdditionalTestResult_4_Value,
cast(null as varchar(500)) as AdditionalTestResult_5_Measure,
cast(null as varchar(5000)) as AdditionalTestResult_5_Value,
cast(null as varchar(500)) as AdditionalTestResult_6_Measure,
cast(null as varchar(5000)) as AdditionalTestResult_6_Value,
cast(null as varchar(500)) as AdditionalTestResult_7_Measure,
cast(null as varchar(5000)) as AdditionalTestResult_7_Value,
coalesce (genomicAlteration_alterationDetails_transcriptAlterationDetails_transcriptID,
pharmacogenomicsAlteration_transcriptID,
(translocation_transcriptID1 + '-' + translocation_transcriptID2)) as Transcript_ID,
cast(null as varchar(500)) as Protein_ID,
coalesce(T2.genomicAlteration_chromosome, T2.pharmacogenomicsAlteration_chromosome) as Chromosome,
coalesce(pharmacogenomicsAlteration_genomeBuild,
genomicAlteration_genomeBuild,
copyNumberAlteration_genomeBuild,
translocation_genomeBuild) as ReferenceGenome,
case when T2.genomicAlteration_alterationDetails_transcriptAlterationDetails_transcriptIDSource is null then T1.tests_testMethodology 
else T2.genomicAlteration_alterationDetails_transcriptAlterationDetails_transcriptIDSource end as Methodology,
T1.platformTechnology as Technology,
cast(null as varchar(500)) as Technology_txopm,
coalesce(tests_liquidBiopsySpecimenInformation_specimenSite,
specimenInformation_tumorSpecimenInformation_specimenSite,
tests_tumorSpecimenInformation_specimenSite,
liquidBiopsySpecimenInformation_specimenSite,
tumorSpecimenInformation_specimenSite) as SpecimenSite_normal,
coalesce(tests_liquidBiopsySpecimenInformation_specimenSiteType,
specimenInformation_tumorSpecimenInformation_specimenSiteType,
tests_tumorSpecimenInformation_specimenSiteType,
liquidBiopsySpecimenInformation_specimenSiteType,
tumorSpecimenInformation_specimenSiteType) as SpecimenSite_tumor,
tests_liquidBiopsySpecimenInformation_specimenSiteType as SpecimenType_normal,
cast(null as varchar(500)) as SpecimenType_normal_txopm,
coalesce(specimenInformation_tumorSpecimenInformation_specimenSiteType,
tests_tumorSpecimenInformation_specimenSiteType,
liquidBiopsySpecimenInformation_specimenSiteType,
tumorSpecimenInformation_specimenSiteType) as SpecimenType_tumor,
cast(null as varchar(500)) as SpecimenType_tumor_txopm,
coalesce(tests_liquidBiopsySpecimenInformation_specimenID,
liquidBiopsySpecimenInformation_specimenID) as SpecimenID_normal,
coalesce(specimenInformation_tumorSpecimenInformation_specimenID,
tests_tumorSpecimenInformation_specimenID,
tumorSpecimenInformation_specimenID) as SpecimenID_tumor,
cast(null as int) as orderingPhysician_MDWID,
T1.physicianInformation_npi as OrderingPhysicianNPI,
cast(null as varchar(500)) as OrderingPhysicianFullName_txopm,
T1.physicianInformation_fullName as OrderingPhysicianFullName,
T1.physicianInformation_lastName as OrderingPhysicianLastName,
T1.physicianInformation_firstName as OrderingPhysicianFirstName,
cast(null as varchar(256)) as OrderingPhysicianMiddleName,
cast(null as int) as ReferringPhysician_MDWID,
T1.npi as ReferringPhysicianNPI,
cast(null as varchar(500)) as ReferringPhysicianFullName_txopm,
T1.Phys_fullName as ReferringPhysicianFullName,
T1.Phys_lastName as ReferringPhysicianLastName,
T1.Phys_firstName as ReferringPhysicianFirstName,
cast(null as varchar(256)) as ReferringPhysicianMiddleName,
T1.[Name] as LocationName,
cast(null as varchar(15)) as LocationZip,
cast(null as varchar(500)) as LocationRegion,
coalesce(T1.testDetails_importantNotes,
T1.importantNotes,
T1.testDetails_amendmentInformation_amendmentComments,
T1.amendmentInformation_amendmentComments) as Notes,
cast(null as numeric (18,0)) as MDW_PatID,
cast(null as varchar(2000)) as PatientKey,
cast(null as varchar(2000)) as PatientKeyMiddlename,
cast(null as varchar(256)) as LoadID,
getdate() as Staging_load_date
from MDW.SI.Caris_ReportTable T1,
MDW.SI.Caris_Results T2
where T1.AccessionID = T2.AccessionID
and T1.TestCode = T2.TestCode
and (T1.tumorSpecimenInformation_specimenAccessionID is null 
		OR T1.tumorSpecimenInformation_specimenAccessionID = T2.tumorSpecimenInformation_specimenAccessionID)
and try_cast(T1.[LoadDtm] as date) > @LastLoadDt;

END
