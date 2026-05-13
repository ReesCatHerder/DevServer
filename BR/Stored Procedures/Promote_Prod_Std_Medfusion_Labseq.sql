

CREATE proc [BR].[Promote_Prod_Std_Medfusion_Labseq]
as



/*
Modified By: Rees
Modified Date: 10/9/2025
Modifications: Added UCLs for ClinSig, Location, Provider, RawResult, Specimen (type and desc), Variant (type and Desc)

Modifided By: Rees
Modified Date: 10/12/2025
Modifications: Standard Format, updated missing fields, pointed to silver table..

Modifided By: SOM
Modified Date: 10/15/2025
Modifications: OPtimized Query, Standard Format Implementation,Created Index on Joining Keys,Removed OrderingPhysician_MDWID Mapping to removed redundency.
*/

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

DECLARE @MaxStagingDate DATE = (
    SELECT MAX(CAST([Staging_load_date] AS date))
    FROM MDW.SI.MDW_Std_Medfusion_Labseq
);

--DROP TABLE IF EXISTS MDW.SI.MDW_Std_Medfusion_Labseq;

-- Create table with optimized query
insert into MDW.SI.MDW_Std_Medfusion_Labseq
SELECT distinct 
Cast(a.ReferenceLab as varchar(100)) as ReferenceLab,
Cast(NULL as varchar(100)) as ReferralLab,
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
cast(a.PatientFullName_txopm as varchar(800)) as PatientFullName_txopm,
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
Cast(a.RawResult_Viz_txopm as varchar(50)) as RawResult_Viz_txopm,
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
Cast(Null as varchar(50)) as hrdScore,
Cast(Null as varchar(50)) as Percentage_Genome_wide_LOH,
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
Cast(a.orderingPhysician_MDWID as varchar) as orderingPhysician_MDWID,
Cast(a.OrderingPhysicianNPI as varchar(20)) as OrderingPhysicianNPI,
Cast(a.OrderingPhysicianFullName_txopm as varchar(500)) as OrderingPhysicianFullName_txopm,
Cast(a.OrderingPhysicianFullName as varchar(500)) as OrderingPhysicianFullName,
Cast(a.OrderingPhysicianLastName as varchar(300)) as OrderingPhysicianLastName,
Cast(a.OrderingPhysicianFirstName as varchar(150)) as OrderingPhysicianFirstName,
Cast(a.OrderingPhysicianMiddleName as varchar(150)) as OrderingPhysicianMiddleName,
Cast(a.ReferringPhysician_MDWID as varchar) as ReferringPhysician_MDWID,
Cast(a.ReferringPhysicianNPI as varchar(20)) as ReferringPhysicianNPI,
Cast(a.ReferringPhysicianFullName_txopm as varchar(500)) as ReferringPhysicianFullName_txopm,
Cast(a.ReferringPhysicianFullName as varchar(500)) as ReferringPhysicianFullName,
Cast(a.ReferringPhysicianLastName as varchar(300)) as ReferringPhysicianLastName,
Cast(a.ReferringPhysicianFirstName as varchar(150)) as ReferringPhysicianFirstName,
Cast(a.ReferringPhysicianMiddleName as varchar(150)) as ReferringPhysicianMiddleName,
Cast(a.LocationName as varchar(200)) as LocationName,
Cast(a.LocationZip as varchar(15)) as LocationZip,
Cast(a.LocationIKM as varchar) as LocationIKM,
Cast(a.BenefitDrugs as varchar(800)) as BenefitDrugs,
Cast(a.LackOfBenefitDrugs as varchar(800)) as LackOfBenefitDrugs,
Cast(a.Notes_txopm as varchar(MAX)) as Notes_txopm,
Cast(a.MDW_PatID as varchar) as MDW_PatID,
Cast(a.PatientKey as varchar(2000)) as PatientKey,
Cast(a.PatientKeyMiddlename as varchar(2000)) as PatientKeyMiddlename,
Cast(a.LoadID as varchar(200)) as LoadID,
Cast(a.Staging_load_date as date) as Staging_load_date,
Cast(a.Staging_file_name as varchar(300)) as Staging_file_name 
FROM  MDW.SI.Medfusion_Labseq a WITH (NOLOCK) 
    where CAST(a.Staging_load_date AS date) > @MaxStagingDate
