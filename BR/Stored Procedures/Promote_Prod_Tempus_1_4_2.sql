


CREATE proc [BR].[Promote_Prod_Tempus_1_4_2]
as

	
	


Drop table if exists #Biomarker_Results;

WITH CTE_Results AS	
(
select order_accessionId,'TMB' as Biomarker,cast(tumorMutationalBurden as varchar) as Rawresult,NULL DNAAlteration,NULL ProteinAlteration,NULL ClinicalSignificance,NULL Interpretation,NULL as VariantType,NULL VariantDescription,NULL as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,NULL Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_ihcFindings_1_4_2' TableName   --- revisit	
,tumorMutationBurdenPercentile [TMB_Tumor_Fraction],tumorMutationalBurden [TMB_Change_Per_MB]	
from MDW.BR.Tempus_tumorMutationalBurden_1_4_2
where tumorMutationalBurden is not null
union all
--select order_accessionId,[clinicalTrials_matches] as Biomarker,'ClinicalTrials' as Rawresult,NULL DNAAlteration,NULL ProteinAlteration,'ClinicalTrials' ClinicalSignificance,[clinicalTrials_title] Interpretation,NULL as VariantType,NULL VariantDescription,NULL as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,NULL Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_ClinicalTrials_1_4_2' TableName	
--,Null [TMB_Tumor_Fraction],Null [TMB_Change_Per_MB] 
--from MDW.[BR].[Tempus_ClinicalTrials_1_4_2] 
--where [clinicalTrials_matches] is not null and len([clinicalTrials_matches])>1
--Union all
select order_accessionId,COALESCE(NULLIF(gene3, ''),gene5) as Biomarker,'fusionVariants' as Rawresult,NULL DNAAlteration,NULL ProteinAlteration,'fusionVariants' ClinicalSignificance,geneDescription Interpretation,therapy_variant as VariantType,variantDescription VariantDescription,NULL as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,NULL Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_fusionVariants_1_4_2' TableName	
,Null [TMB_Tumor_Fraction],Null [TMB_Change_Per_MB] 
from MDW.[BR].[Tempus_fusionVariants_1_4_2]	
where COALESCE(NULLIF(gene3, ''),gene5) is not null and len(COALESCE(NULLIF(gene3, ''),gene5))>1
Union all
select order_accessionId,display as Biomarker,'Low coverage amplicon' as Rawresult,NULL DNAAlteration,NULL ProteinAlteration,'Low coverage amplicon' ClinicalSignificance,NULL Interpretation,NULL as VariantType,NULL VariantDescription,NULL as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,NULL Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_lowCoverageAmplicons_1_4_2' TableName	
,Null [TMB_Tumor_Fraction],Null [TMB_Change_Per_MB] 
from MDW.BR.Tempus_lowCoverageAmplicons_1_4_2	
where display is not null and len(display)>1
union all	
select order_accessionId,display as Biomarker,clinicalSignificance as Rawresult,hgvs_c as DNAAlteration,HGVS_p ProteinAlteration,clinicalsignificance as ClinicalSignificance,geneDescription as Interpretation,variantDescription as VariantType,variantDescription VariantDescription,NULL as AlleleFrequency,alt ReferenceAllele,ref VariantAllele,transcript Transcript_ID,chromosome as Chromosome,NULL ReferenceGenome,'Tempus_inheritedVariantsOfUnknownSignificance_1_4_2' TableName	
,Null [TMB_Tumor_Fraction],Null [TMB_Change_Per_MB] 
from MDW.BR.Tempus_inheritedVariantsOfUnknownSignificance_1_4_2	
union all	
select order_accessionId,display as Biomarker,clinicalSignificance as Rawresult,hgvs_c as DNAAlteration,HGVS_p ProteinAlteration,clinicalsignificance as ClinicalSignificance,geneDescription Interpretation,variantDescription as VariantType,variantDescription VariantDescription,NULL as AlleleFrequency,alt ReferenceAllele,ref VariantAllele,transcript Transcript_ID,chromosome as Chromosome,NULL ReferenceGenome,'Tempus_inheritedRelevantVariants_1_4_2' TableName	
,Null [TMB_Tumor_Fraction],Null [TMB_Change_Per_MB] 
from MDW.BR.Tempus_inheritedRelevantVariants_1_4_2	
union all	
select order_accessionId,display as Biomarker,'somaticVariantsOfUnknownSignificance' as Rawresult,HGVS_c DNAAlteration,[hgvs_p] as ProteinAlteration,NULL ClinicalSignificance,geneDescription Interpretation,variantDescription as VariantType,variantDescription VariantDescription,allelicFraction as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,transcript Transcript_ID,NULL as Chromosome,NULL ReferenceGenome ,'Tempus_somaticVariantsOfUnknownSignificance_1_4_2' TableName                               --- revisit	
,Null [TMB_Tumor_Fraction],Null [TMB_Change_Per_MB] 
from MDW.BR.Tempus_somaticVariantsOfUnknownSignificance_1_4_2
where display is not null and len(display)>1
union all	
select order_accessionId,display as Biomarker,clinicalSignificance as Rawresult,[hgvs_c] as DNAAlteration,[HGVS_p] as ProteinAlteration,clinicalsignificance ClinicalSignificance,geneDescription Interpretation,variantDescription as VariantType,variantDescription VariantDescription,NULL as AlleleFrequency,alt ReferenceAllele,ref VariantAllele,transcript Transcript_ID,chromosome as Chromosome,NULL ReferenceGenome,'Tempus_inheritedIncidentalFindings_1_4_2' TableName	
,Null [TMB_Tumor_Fraction],Null [TMB_Change_Per_MB] 
from MDW.BR.Tempus_inheritedIncidentalFindings_1_4_2	
union all	
select order_accessionId,display as Biomarker,'somaticBiologicallyRelevantVariants' as Rawresult,hgvs_c as DNAAlteration,HGVS_p ProteinAlteration,NULL ClinicalSignificance,geneDescription Interpretation,variantDescription as VariantType,variantDescription VariantDescription,allelicFraction as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,transcript Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_somaticBiologicallyRelevantVariants_1_4_2' TableName                                           --- revisit	
,Null [TMB_Tumor_Fraction],Null [TMB_Change_Per_MB] 
from MDW.BR.Tempus_somaticBiologicallyRelevantVariants_1_4_2
where display is not null and len(display)>1
union all	
select order_accessionId,display as Biomarker,'somaticPotentiallyActionableCopyNumberVariants' as Rawresult,NULL DNAAlteration,NULL ProteinAlteration,NULL ClinicalSignificance,geneDescription Interpretation,variantDescription as VariantType,variantDescription VariantDescription,NULL as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,NULL Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_somaticPotentiallyActionableCopyNumberVariants_1_4_2' TableName                                            --- revisit	
,Null [TMB_Tumor_Fraction],Null [TMB_Change_Per_MB] 
from MDW.BR.Tempus_somaticPotentiallyActionableCopyNumberVariants_1_4_2	
where display is not null and len(display)>1
union all	
select order_accessionId,display as Biomarker,'somaticPotentiallyActionableMutations' as Rawresult,hgvs_c as DNAAlteration,HGVS_p ProteinAlteration,NULL ClinicalSignificance,geneDescription Interpretation,variantDescription as VariantType,variantDescription VariantDescription,allelicFraction as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,transcript Transcript_ID,NULL as Chromosome,ReferenceGenome ,'Tempus_somaticPotentiallyActionableMutations_1_4_2' TableName                                           --- revisit	
,Null [TMB_Tumor_Fraction],Null [TMB_Change_Per_MB] 
from MDW.BR.Tempus_somaticPotentiallyActionableMutations_1_4_2	
where display is not null and len(display)>1
union all	
select order_accessionId,gene as Biomarker,'Negative' as Rawresult,NULL DNAAlteration,NULL ProteinAlteration,'Negative' ClinicalSignificance,NULL Interpretation,NULL as VariantType,NULL VariantDescription,NULL as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,NULL Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_pertinentNegativeGenes_1_4_2' TableName	
,Null [TMB_Tumor_Fraction],Null [TMB_Change_Per_MB] 
from MDW.BR.Tempus_pertinentNegativeGenes_1_4_2	
where gene is not null and len(gene)>1	
union all	
select order_accessionId,ihc_mmr_protein as Biomarker,ihc_mmr_result as Rawresult,NULL DNAAlteration,NULL ProteinAlteration,NULL ClinicalSignificance,ihc_mmr_interpretation Interpretation,NULL as VariantType,NULL VariantDescription,NULL as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,NULL Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_ihcFindings_1_4_2' TableName	
,Null [TMB_Tumor_Fraction],Null [TMB_Change_Per_MB] 
from MDW.BR.Tempus_ihcFindings_1_4_2	
union all	
select order_accessionId,ihc_antigen_name as Biomarker,ihc_interpretation_interpretation as Rawresult,NULL DNAAlteration,NULL ProteinAlteration,NULL ClinicalSignificance,NULL Interpretation,NULL as VariantType,NULL VariantDescription,NULL as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,NULL Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_ihcFindings_1_4_2' TableName   --- revisit	
,Null [TMB_Tumor_Fraction],Null [TMB_Change_Per_MB] 
from MDW.BR.Tempus_ihcFindings_1_4_2	
union all	
select Tempus_Orders_1_4_2.order_accessionId,order_test_code as Biomarker,hrdFindings_hrdResult as Rawresult,NULL DNAAlteration,NULL ProteinAlteration,NULL ClinicalSignificance,NULL Interpretation,NULL as VariantType,NULL VariantDescription,NULL as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,NULL Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_hrdFindings_1_4_2' TableName	
,Null [TMB_Tumor_Fraction],Null [TMB_Change_Per_MB] 
from MDW.br.Tempus_Orders_1_4_2
inner join MDW.BR.Tempus_hrdFindings_1_4_2
on Tempus_Orders_1_4_2.order_accessionId=Tempus_hrdFindings_1_4_2.order_accessionId
 where order_test_code like '%HRD%'
union all	
select order_accessionId,case when microsatelliteInstability_status is not null then 'MSI' end as Biomarker,microsatelliteInstability_status as Rawresult,NULL as DNAAlteration,NULL ProteinAlteration,NULL ClinicalSignificance,NULL Interpretation,NULL as VariantType,NULL VariantDescription,NULL as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,NULL Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_microsatelliteInstability_1_4_2' TableName	
,Null [TMB_Tumor_Fraction],Null [TMB_Change_Per_MB] 
from MDW.BR.Tempus_microsatelliteInstability_1_4_2	
where microsatelliteInstability_status is not null 	and  len(microsatelliteInstability_status)>1
union all
select Tempus_ihcFindings_1_4_2.order_accessionId,order_test_code as Biomarker,Tempus_ihcFindings_1_4_2.ihc_interpretation_interpretation as Rawresult,NULL DNAAlteration,NULL ProteinAlteration,NULL ClinicalSignificance,NULL Interpretation,NULL as VariantType,NULL VariantDescription,NULL as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,NULL Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_ihcFindings_1_4_2' TableName
,Null [TMB_Tumor_Fraction],Null [TMB_Change_Per_MB] 
from MDW.br.Tempus_Orders_1_4_2
inner join
MDW.br.Tempus_ihcFindings_1_4_2
on Tempus_Orders_1_4_2.order_accessionId=MDW.br.Tempus_ihcFindings_1_4_2.order_accessionId
where order_test_code like '%PD-L1%' and len(Tempus_ihcFindings_1_4_2.ihc_antigen_name)>1
),
CTE_Ranked AS (
    SELECT *,
        -- Assign row number: prioritize non-NULL Rawresult (0) over NULL Rawresult (1)
        ROW_NUMBER() OVER (
            PARTITION BY order_accessionId, Biomarker, DNAAlteration, ProteinAlteration,ClinicalSignificance,VariantType,VariantDescription
            ORDER BY CASE WHEN Rawresult IS NULL THEN 1 ELSE 0 END
        ) AS rn
    FROM CTE_Results
    WHERE (Biomarker IS NOT NULL and LEN(Biomarker) > 1)
)
SELECT DISTINCT 
    order_accessionId,
    Biomarker,
    Rawresult,
    DNAAlteration,
    ProteinAlteration,
    ClinicalSignificance,
    Interpretation,
    VariantType,
    VariantDescription,
    AlleleFrequency,
    ReferenceAllele,
    VariantAllele,
    Transcript_ID,
    Chromosome,
    ReferenceGenome,
    TableName,
	TMB_Tumor_Fraction,
	TMB_Change_Per_MB
   into #Biomarker_Results
FROM CTE_Ranked
WHERE rn = 1

--CREATE CLUSTERED INDEX IX_BiomarkerResults_order_accessionId ON #Biomarker_Results(order_accessionId);	
	
Drop table if exists #Speciment_receiptDate
select distinct order_accessionId,max(specimens_receiptDate)specimen_receiptDate 
into #Speciment_receiptDate
from MDW.BR.Tempus_Specimens_1_4_2
	  group by order_accessionId
	
	
DROP TABLE IF EXISTS #report_signoutDate;

WITH cte AS (
    SELECT 
        CAST(order_accessionId AS VARCHAR(50)) AS order_accessionId,
        report_workflow_reportStatus,
        MAX(report_signoutDate) AS report_signoutDate
    FROM MDW.BR.Tempus_Orders_1_4_2
    WHERE report_signoutDate IS NOT NULL
    GROUP BY order_accessionId, report_workflow_reportStatus
),
cte_ranked AS (
    SELECT 
        order_accessionId,
        report_workflow_reportStatus,
        report_signoutDate,
        ROW_NUMBER() OVER (
            PARTITION BY order_accessionId
            ORDER BY 
                CASE 
                    WHEN LOWER(report_workflow_reportStatus) LIKE '%amend%' THEN 1
                    ELSE 2  -- all other statuses treated equally
                END,
                report_signoutDate DESC
        ) AS rn
    FROM cte
)
SELECT 
    order_accessionId,
    report_workflow_reportStatus,
    report_signoutDate
INTO #report_signoutDate
FROM cte_ranked
WHERE rn = 1;

	
	
insert into MDW.SI.MDW_Std_Tempus
select distinct 
Cast(a.ReferenceLab as varchar(100)) as ReferenceLab,
Cast(a.ReferralLab as varchar(100)) as ReferralLab,
Cast(a.InputFile as varchar(1000)) as InputFile,
Cast(a.AccessionNumber as varchar(100)) as AccessionNumber,
Cast(a.AccessionNumber_TXO as varchar(100)) as AccessionNumber_TXO,
Cast(a.ReportType as varchar(100)) as ReportType,
try_cast(a.OrderDate as date) as OrderDate,
try_cast(a.OrderDate_txopm as date) as OrderDate_txopm,
max(try_cast(a.CollectionDate_normal as date)) as CollectionDate_normal,
max(try_cast(a.CollectionDate_tumor as date)) as CollectionDate_tumor,
max(try_cast(a.ReceiveDate_normal as date)) as ReceiveDate_normal,
max(try_cast(a.ReceiveDate_tumor as date)) as ReceiveDate_tumor,
max(try_cast(a.ApproveDate as date)) as ApproveDate,
max(try_cast(a.ReportDate as date)) as ReportDate,
max(try_cast(a.ApproveOrReportDate_txopm as date)) as ApproveOrReportDate_txopm,
Cast(a.PatientFullName_txopm as varchar(800)) as PatientFullName_txopm,
Cast(a.PatientFullName as varchar(100)) as PatientFullName,
Cast(a.PatientLastName as varchar(150)) as PatientLastName,
Cast(a.PatientFirstName as varchar(100)) as PatientFirstName,
Cast(a.PatientMiddleName as varchar(50)) as PatientMiddleName,
Cast(a.MRN as varchar(50)) as MRN,
try_cast(a.DOB as date) as DOB,
Cast(a.Gender as varchar(15)) as Gender,
Cast(a.CancerType_txopm as varchar(50)) as CancerType_txopm,
Max(Cast(a.Diagnosis as varchar(100))) as Diagnosis,
Max(Cast(a.DiagnosisCode_txopm as varchar(300))) as DiagnosisCode_txopm,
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
Cast(a.hrdScore as varchar(50)) as hrdScore,
Cast(a.Percentage_Genome_wide_LOH as varchar(50)) as Percentage_Genome_wide_LOH,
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
Max(Cast(a.SpecimenSite_normal as varchar(300))) as SpecimenSite_normal,
Max(Cast(a.SpecimenSite_tumor as varchar(300))) as SpecimenSite_tumor,
Max(Cast(a.SpecimenSite_Normal_Txopm as varchar(300))) as SpecimenSite_Normal_Txopm,
Max(Cast(a.SpecimenSite_Tumor_Txopm as varchar(300))) as SpecimenSite_Tumor_Txopm,
Max(Cast(a.SpecimenType_normal as varchar(300))) as SpecimenType_normal,
Max(Cast(a.SpecimenType_tumor as varchar(300))) as SpecimenType_tumor,
Max(Cast(a.SpecimenType_normal_txopm as varchar(300))) as SpecimenType_normal_txopm,
Max(Cast(a.SpecimenType_Tumor_Txopm as varchar(300))) as SpecimenType_Tumor_Txopm,
Max(Cast(a.SpecimenID_normal as varchar(300))) as SpecimenID_normal,
Max(Cast(a.SpecimenID_tumor as varchar(300))) as SpecimenID_tumor,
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
Cast(a.LocationIKM as numeric(5, 0)) as LocationIKM,
Cast(a.BenefitDrugs as varchar(800)) as BenefitDrugs,
Cast(a.LackOfBenefitDrugs as varchar(800)) as LackOfBenefitDrugs,
Cast(a.Notes_txopm as varchar(MAX)) as Notes_txopm,
Cast(a.MDW_PatID as numeric(18, 0)) as MDW_PatID,
Cast(a.PatientKey as varchar(2000)) as PatientKey,
Cast(a.PatientKeyMiddlename as varchar(2000)) as PatientKeyMiddlename,
Cast(a.LoadID as varchar(200)) as LoadID,
Cast(a.Staging_load_date as date) as Staging_load_date,
Cast(a.Staging_file_name as varchar(300)) as Staging_file_name
from
(Select distinct 	
       'Tempus'[ReferenceLab]	
	   ,Null ReferralLab
      ,teo.filename [InputFile]	
      ,teo.order_accessionId [AccessionNumber]	
      ,teo.order_tempusOrderId  [AccessionNumber_TXO]	
      ,teo.report_workflow_reportStatus [ReportType]	
      ,teso.specimen_receiptDate [OrderDate]	
      ,CONVERT(VARCHAR(10), teso.specimen_receiptDate, 101)[OrderDate_txopm]	
      ,case when specimens_sampleCategory='normal' then specimens_collectionDate else NULL end [CollectionDate_normal]	
      ,case when specimens_sampleCategory='tumor' then specimens_collectionDate else NULL end[CollectionDate_tumor]	
      ,case when specimens_sampleCategory='normal' then tes.specimens_receiptDate else NULL end[ReceiveDate_normal]	
      ,case when specimens_sampleCategory='tumor' then tes.specimens_receiptDate else NULL end[ReceiveDate_tumor]	
      ,case when teoa.report_workflow_reportStatus='amendment' then teoa.report_signoutDate else teoa.report_signoutDate end[ApproveDate]	
      ,case when teoa.report_workflow_reportStatus='amendment' then teoa.report_signoutDate else teoa.report_signoutDate end[ReportDate]	
      ,case when teoa.report_workflow_reportStatus='amendment' then teoa.report_signoutDate else teoa.report_signoutDate end[ApproveOrReportDate_txopm]	
      ,upper(concat(teo.patient_firstName,teo.patient_lastName))[PatientFullName_txopm]	
      ,concat(teo.patient_firstName,teo.patient_lastName) [PatientFullName]	
      ,teo.patient_lastName [PatientLastName]	
      ,teo.patient_firstName [PatientFirstName]	
      ,NULL[PatientMiddleName]	
      ,teo.patient_emrId [MRN]	
      ,teo.patient_dateOfBirth [DOB]	
      ,teo.patient_sex [Gender]	
      ,NULL[CancerType_txopm]	
      ,teo.patient_diagnosis [Diagnosis]	
      ,NULL[DiagnosisCode_txopm]	
      ,teo.patient_diagnosis[Lineage]	
      ,case when specimens_sampleCategory='tumor' then specimens_sampleSite else NULL end [PrimaryTumorSite]	
      ,teo.order_test_name [PanelName]	
      ,teo.order_test_code [TestName]	
      ,br.[Biomarker]	
      ,hm.Biomarker_HUGO_txopm [Biomarker_HUGO_txopm]	
      ,hm.BiomarkerType_txopm [BiomarkerType_txopm]	
      ,COALESCE(br.[RawResult],teo.report_workflow_details)[RawResult]
      --,urr.[RawResult_txopm]
      --,urr.[RawResult_viz_txopm]
	  ,Null [RawResult_txopm]
      ,Null [RawResult_viz_txopm]
      ,br.[DNAAlteration]	
      ,NULL[DNAAlteration_txopm]	
      ,br.[ProteinAlteration]	
      ,NULL[ProteinAlteration_3LC_txopm]	
      ,NULL[ProteinAlteration_1LC_txopm]	
      ,Case when br.TableName like '%inherited%' then 'Potentially Germline' else 'Somatic' end  [VariantOrigin]                               	
      ,br.[ClinicalSignificance]	
      ,NULL[ClinicalTier]	
      ,NULL[ClinicalTier_LOE]	
      --,ucs.[ClinicalSignificance_txopm]
	  ,Null [ClinicalSignificance_txopm]	
      ,NULL[ClinicalTier_txopm]	
      ,NULL[AdditionalTestResult_1_Measure]	
      ,NULL[AdditionalTestResult_1_Value]	
      ,NULL[AdditionalTestResult_2_Measure]	
      ,NULL[AdditionalTestResult_2_Value]	
      ,NULL[AdditionalTestResult_3_Measure]	
      ,NULL[AdditionalTestResult_3_Value]	
      ,NULL[AdditionalTestResult_4_Measure]	
      ,NULL[AdditionalTestResult_4_Value]	
      ,NULL[AdditionalTestResult_5_Measure]	
      ,NULL[AdditionalTestResult_5_Value]	
      ,NULL[AdditionalTestResult_6_Measure]	
      ,NULL[AdditionalTestResult_6_Value]	
      ,NULL[AdditionalTestResult_7_Measure]	
      ,NULL[AdditionalTestResult_7_Value]	
      ,br.[Interpretation]	
      ,br.[VariantType]	
      --,UV.[VariantType_txopm]	
	  ,Null [VariantType_txopm]
      ,br.[VariantDescription]	
      --,uvd.[VariantDescription_Txopm]
	  ,Null [VariantDescription_Txopm]
      ,NULL[ReadDepth]	
      ,br.[AlleleFrequency]	
      ,NULL[StartPositon_txopm]	
      ,NULL[StopPosition_txopm]	
      ,br.[ReferenceAllele]	
      ,br.[VariantAllele]	
      ,NULL[Position]	
      ,NULL[Exon]	
      ,br.[TMB_Tumor_Fraction]	
      ,br.[TMB_Change_Per_MB]	
      ,NULL[MSI_Protein_Change]                  ---Revisit	
      ,tei.ihc_interpretation_combinedPositiveScore [IHC_PositiveScore]	
      ,tei.ihc_interpretation_tumorProportionScore [IHC_TumorPurportionScore]	
      ,tei.ihc_interpretation_percentImmuneCellStaining [IHC_PercentImmuneCellStaining]	
      ,tei.ihc_interpretation_percentTumorCellStaining [IHC_PercentTumorCellStaining]	
      ,teh.rnaExpression_hrdScore [hrdScore]	
      ,teh.loh_percentageGenomeWideLoh [Percentage_Genome_wide_LOH]	
      ,br.[Transcript_ID]	
      ,NULL[Protein_ID]	
      ,br.[Chromosome]	
      ,br.[ReferenceGenome]	
      ,NULL[Methodology]	
      ,teo.report_workflow_reportType [Technology]	
      ,NULL[Technology_txopm]	
      ,case when specimens_sampleCategory<>'tumor' then specimens_sampleSite else NULL end[SpecimenSite_normal]	
      ,case when specimens_sampleCategory='tumor' then specimens_sampleSite else NULL end[SpecimenSite_tumor]
	  --,case when specimens_sampleCategory<>'tumor' then us.SpecimenSite_Txopm else NULL end [SpecimenSite_normal_TXOPM]
	  --,case when specimens_sampleCategory='tumor' then usT.SpecimenSite_Txopm else NULL end [SpecimenSite_tumor_TXOPM]
	  ,Null [SpecimenSite_normal_TXOPM]
	  ,Null [SpecimenSite_tumor_TXOPM]
      ,case when specimens_sampleCategory<>'tumor' then specimens_institutionData_blockId else NULL end[SpecimenType_normal]	
      ,case when specimens_sampleCategory='tumor' then specimens_institutionData_blockId else NULL end[SpecimenType_tumor]
	  ,NULL SpecimenType_normal_txopm
      ,NULL SpecimenType_Tumor_Txopm
      ,case when specimens_sampleCategory<>'tumor' then specimens_sampleSite else NULL end[SpecimenID_normal]	
      ,case when specimens_sampleCategory='tumor' then specimens_sampleSite else NULL end[SpecimenID_tumor]
	  ,NUll orderingPhysician_MDWID
      ,NULL[OrderingPhysicianNPI]	
      ,NULL[OrderingPhysicianFullName_txopm]	
      ,teo.order_physician [OrderingPhysicianFullName]	
      ,SUBSTRING(teo.order_physician, CHARINDEX(' ', teo.order_physician) + 1, LEN(teo.order_physician))[OrderingPhysicianLastName]	
      ,LEFT(teo.order_physician, CHARINDEX(' ', teo.order_physician) - 1)[OrderingPhysicianFirstName]	
      ,NULL[OrderingPhysicianMiddleName]
	  ,NUll ReferringPhysician_MDWID
      ,NULL[ReferringPhysicianNPI]	
      ,NULL[ReferringPhysicianFullName_txopm]	
      ,NULL[ReferringPhysicianFullName]	
      ,NULL[ReferringPhysicianLastName]	
      ,NULL[ReferringPhysicianFirstName]	
      ,NULL[ReferringPhysicianMiddleName]	
      ,teo.order_institution [LocationName]	
      ,NULL[LocationZip]	
      ,NULL[LocationIKM]	
      ,NULL[BenefitDrugs]	
      ,NULL[LackOfBenefitDrugs]	
      ,NULL[Notes_txopm]	
      --,concat(concat(teo.patient_firstName,teo.patient_lastName),cast(teo.patient_dateOfBirth as date),112)[PatientKey]
	  ,lower(concat(teo.patient_lastName,',',teo.patient_firstName,'-',convert(varchar(8),cast(teo.patient_dateOfBirth as date),112)))[PatientKey]
      ,NULL[PatientKeyMiddlename]	
      ,teo.metadata_schemaVersion [LoadID]	
      ,teo.ingested_at [Staging_load_date]	
      ,teo.filename [Staging_file_name]	
      ,NULL[MDW_PatID] 	
	  from MDW.BR.Tempus_Orders_1_4_2 teo
	  left join #Biomarker_Results br
	  on teo.order_accessionId=br.order_accessionId
	  left join #Speciment_receiptDate teso
	  on teso.order_accessionId=teo.order_accessionId
	  left join MDW.BR.Tempus_Specimens_1_4_2 tes
	  on teo.order_accessionId=tes.order_accessionId
	  left join #report_signoutDate teoa
	  on teo.order_accessionId=teoa.order_accessionId
	  left join MDW.BR.Tempus_ihcFindings_1_4_2 tei
	  on tei.order_accessionId=teo.order_accessionId
	  left join MDW.BR.Tempus_hrdFindings_1_4_2 teh
	  on teh.order_accessionId=teo.order_accessionId
	   left join MDW.SI.ucl_HUGO_Biomarker hm
	   on hm.Biomarker=br.Biomarker
	  -- left join MDW.BR.Tempus_tumorMutationalBurden_1_4_2 tmb with (nolock)
	  --on tmb.order_accessionId=teo.order_accessionId
	  --Left join si.ucl_ClinSig uCS on br.ClinicalSignificance=uCS.ClinicalSignificance and uCS.RefLab='Tempus'
	  ----left join si.ucl_Location uL on teo.order_institution=uL.LocationName and uL.RefLab='Tempus'
	  --left join si.ucl_RawResult urr on br.Rawresult=urr.RawResult and urr.RefLab='Tempus'
	  --left join si.ucl_Specimen uS on specimens_sampleSite = uS.SpecimenSite_Normal and uS.RefLab='Tempus'
	  --left join si.ucl_Specimen uSt on specimens_sampleSite = uST.SpecimenSite_tumor and usT.RefLab='Tempus'
	  --left join si.ucl_Variant uV on uV.VariantType =br.VariantType and uV.RefLab='Tempus'
	  --left join si.ucl_Variant uVD on uVD.VariantDescription=br.VariantDescription and UVD.RefLab='Tempus'
	  --left join si.ucl_Provider uPr on uPR.fullname=teo.order_physician and uPR.RefLab='Tempus'
	  )a
	   group by
	  Cast(a.ReferenceLab as varchar(100)),
Cast(a.ReferralLab as varchar(100)),
Cast(a.InputFile as varchar(1000)),
Cast(a.AccessionNumber as varchar(100)),
Cast(a.AccessionNumber_TXO as varchar(100)),
Cast(a.ReportType as varchar(100)),
try_cast(a.OrderDate as date),
try_cast(a.OrderDate_txopm as date),
Cast(a.PatientFullName_txopm as varchar(800)),
Cast(a.PatientFullName as varchar(100)),
Cast(a.PatientLastName as varchar(150)),
Cast(a.PatientFirstName as varchar(100)),
Cast(a.PatientMiddleName as varchar(50)),
Cast(a.MRN as varchar(50)),
try_cast(a.DOB as date),
Cast(a.Gender as varchar(15)),
Cast(a.CancerType_txopm as varchar(50)),
Cast(a.Lineage as varchar(500)),
Cast(a.PrimaryTumorSite as varchar(100)),
Cast(a.PanelName as varchar(250)),
Cast(a.TestName as varchar(250)),
Cast(a.Biomarker as varchar(300)),
Cast(a.Biomarker_HUGO_txopm as varchar(100)),
Cast(a.BiomarkerType_txopm as varchar(20)),
Cast(a.RawResult as varchar(200)),
Cast(a.RawResult_txopm as varchar(75)),
Cast(a.RawResult_Viz_txopm as varchar(50)),
Cast(a.DNAAlteration as varchar(150)),
Cast(a.DNAAlteration_txopm as varchar(200)),
Cast(a.ProteinAlteration as varchar(100)),
Cast(a.ProteinAlteration_3LC_txopm as varchar(50)),
Cast(a.ProteinAlteration_1LC_txopm as varchar(50)),
Cast(a.VariantOrigin as varchar(200)),
Cast(a.ClinicalSignificance as varchar(500)),
Cast(a.ClinicalTier as varchar(150)),
Cast(a.ClinicalTier_LOE as varchar(300)),
Cast(a.ClinicalSignificance_txopm as varchar(150)),
Cast(a.ClinicalTier_txopm as varchar(300)),
Cast(a.Interpretation as varchar(MAX)),
Cast(a.VariantType as varchar(200)),
Cast(a.VariantType_txopm as varchar(80)),
Cast(a.VariantDescription as varchar(1000)),
Cast(a.VariantDescription_txopm as varchar(1000)),
Cast(a.ReadDepth as varchar(800)),
Cast(a.AlleleFrequency as varchar(300)),
Cast(a.StartPositon_txopm as varchar(500)),
Cast(a.StopPosition_txopm as varchar(500)),
Cast(a.ReferenceAllele as varchar(80)),
Cast(a.VariantAllele as varchar(80)),
Cast(a.Position as varchar(500)),
Cast(a.Exon as varchar(50)),
Cast(a.TMB_Tumor_Fraction as varchar(50)),
Cast(a.TMB_Change_Per_MB as varchar(50)),
Cast(a.MSI_Protein_Change as varchar(50)),
Cast(a.IHC_PositiveSCore as varchar(50)),
Cast(a.IHC_TumorPurportionScore as varchar(50)),
Cast(a.IHC_PercentImmuneCellStaining as varchar(50)),
Cast(a.IHC_PercentTumorCellStaining as varchar(50)),
Cast(a.hrdScore as varchar(50)),
Cast(a.Percentage_Genome_wide_LOH as varchar(50)),
Cast(a.AdditionalTestResult_1_Measure as varchar(500)),
Cast(a.AdditionalTestResult_1_Value as varchar(500)),
Cast(a.AdditionalTestResult_2_Measure as varchar(500)),
Cast(a.AdditionalTestResult_2_Value as varchar(500)),
Cast(a.AdditionalTestResult_3_Measure as varchar(500)),
Cast(a.AdditionalTestResult_3_Value as varchar(500)),
Cast(a.AdditionalTestResult_4_Measure as varchar(500)),
Cast(a.AdditionalTestResult_4_Value as varchar(500)),
Cast(a.AdditionalTestResult_5_Measure as varchar(500)),
Cast(a.AdditionalTestResult_5_Value as varchar(500)),
Cast(a.AdditionalTestResult_6_Measure as varchar(500)),
Cast(a.AdditionalTestResult_6_Value as varchar(500)),
Cast(a.AdditionalTestResult_7_Measure as varchar(500)),
Cast(a.AdditionalTestResult_7_Value as varchar(500)),
Cast(a.Transcript_ID as varchar(500)),
Cast(a.Protein_ID as varchar(150)),
Cast(a.Chromosome as varchar(150)),
Cast(a.ReferenceGenome as varchar(150)),
Cast(a.Methodology as varchar(300)),
Cast(a.Technology as varchar(300)),
Cast(a.Technology_txopm as varchar(300)),
Cast(a.orderingPhysician_MDWID as int),
Cast(a.OrderingPhysicianNPI as varchar(20)),
Cast(a.OrderingPhysicianFullName_txopm as varchar(500)),
Cast(a.OrderingPhysicianFullName as varchar(500)),
Cast(a.OrderingPhysicianLastName as varchar(300)),
Cast(a.OrderingPhysicianFirstName as varchar(150)),
Cast(a.OrderingPhysicianMiddleName as varchar(150)),
Cast(a.ReferringPhysician_MDWID as int),
Cast(a.ReferringPhysicianNPI as varchar(20)),
Cast(a.ReferringPhysicianFullName_txopm as varchar(500)),
Cast(a.ReferringPhysicianFullName as varchar(500)),
Cast(a.ReferringPhysicianLastName as varchar(300)),
Cast(a.ReferringPhysicianFirstName as varchar(150)),
Cast(a.ReferringPhysicianMiddleName as varchar(150)),
Cast(a.LocationName as varchar(200)),
Cast(a.LocationZip as varchar(15)),
Cast(a.LocationIKM as numeric(5, 0)),
Cast(a.BenefitDrugs as varchar(800)),
Cast(a.LackOfBenefitDrugs as varchar(800)),
Cast(a.Notes_txopm as varchar(MAX)),
Cast(a.MDW_PatID as numeric(18, 0)),
Cast(a.PatientKey as varchar(2000)),
Cast(a.PatientKeyMiddlename as varchar(2000)),
Cast(a.LoadID as varchar(200)),
Cast(a.Staging_load_date as date),
Cast(a.Staging_file_name as varchar(300))
