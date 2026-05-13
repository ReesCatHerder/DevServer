


CREATE proc [BR].[Promote_Prod_Tempus_Historical]
as

	
	

	
Drop table if exists #Biomarker_Results;

WITH CTE_Results AS
(
--select order_accessionId,[clinicalTrial_matches] as Biomarker,'ClinicalTrials' as Rawresult,NULL DNAAlteration,NULL ProteinAlteration,'ClinicalTrials' ClinicalSignificance,clinicalTrial_title Interpretation,NULL as VariantType,NULL VariantDescription,NULL as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,NULL Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_ClinicalTrials_Historical' TableName	
--from MDW.[BR].[Tempus_ClinicalTrials_Historical]
--where [clinicalTrial_matches] is not null and len([clinicalTrial_matches])>1
--Union all
select order_accessionId,COALESCE(NULLIF(gene3, ''),gene5) as Biomarker,'fusionVariants' as Rawresult,NULL DNAAlteration,NULL ProteinAlteration,'fusionVariants' ClinicalSignificance,geneDescription Interpretation,variant as VariantType,variantDescription VariantDescription,NULL as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,NULL Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_fusionVariants_Historical' TableName	
from MDW.[BR].[Tempus_fusionVariants_Historical]
where COALESCE(NULLIF(gene3, ''),gene5) is not null and len(COALESCE(NULLIF(gene3, ''),gene5))>1
--Union all
--select order_accessionId,[results_rnaFindings_gene] as Biomarker,[results_rnaFindings_mechanism] as Rawresult,NULL DNAAlteration,NULL ProteinAlteration,Null ClinicalSignificance,Null Interpretation,Null as VariantType,Null VariantDescription,NULL as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,NULL Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_RNA_Findings_Historical' TableName	
--from MDW.[BR].[Tempus_RNA_Findings_Historical]	
--where [results_rnaFindings_mechanism] is not null and len([results_rnaFindings_gene])>1
Union all
select order_accessionId,display as Biomarker,'Low coverage amplicon' as Rawresult,NULL DNAAlteration,NULL ProteinAlteration,'Low coverage amplicon' ClinicalSignificance,NULL Interpretation,NULL as VariantType,NULL VariantDescription,NULL as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,NULL Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_lowCoverageAmplicons_Historical' TableName	
from MDW.BR.Tempus_lowCoverageAmplicons_Historical	
where display is not null and len(display)>1
union all	
select order_accessionId,display as Biomarker,clinicalSignificance as Rawresult,hgvs_c as DNAAlteration,HGVS_p ProteinAlteration,clinicalsignificance as ClinicalSignificance,geneDescription as Interpretation,variantDescription as VariantType,variantDescription VariantDescription,allelicFraction as AlleleFrequency,alt ReferenceAllele,ref VariantAllele,transcript Transcript_ID,chromosome as Chromosome,NULL ReferenceGenome,'Tempus_inheritedVariantsOfUnknownSignificance_Historical' TableName	
from MDW.BR.Tempus_inheritedVariantsOfUnknownSignificance_Historical	
union all	
select order_accessionId,display as Biomarker,clinicalSignificance as Rawresult,hgvs_c as DNAAlteration,HGVS_p ProteinAlteration,clinicalsignificance as ClinicalSignificance,geneDescription Interpretation,variantDescription as VariantType,variantDescription VariantDescription,NULL as AlleleFrequency,alt ReferenceAllele,ref VariantAllele,transcript Transcript_ID,chromosome as Chromosome,NULL ReferenceGenome,'Tempus_inheritedRelevantVariants_Historical' TableName	
from MDW.BR.Tempus_inheritedRelevantVariants_Historical	
union all	
select order_accessionId,display as Biomarker,'somaticVariantsOfUnknownSignificance' as Rawresult,[HGVS.c] DNAAlteration,[hgvs.p] as ProteinAlteration,NULL ClinicalSignificance,geneDescription Interpretation,variantDescription as VariantType,variantDescription VariantDescription,allelicFraction as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,transcript Transcript_ID,NULL as Chromosome,ReferenceGenome ,'Tempus_somaticVariantsOfUnknownSignificance_Historical' TableName                               --- revisit	
from MDW.BR.Tempus_somaticVariantsOfUnknownSignificance_Historical
where display is not null and len(display)>1
union all	
select order_accessionId,display as Biomarker,clinicalSignificance as Rawresult,[hgvs.c] as DNAAlteration,[hgvs.p] as ProteinAlteration,clinicalsignificance ClinicalSignificance,geneDescription Interpretation,variantDescription as VariantType,variantDescription VariantDescription,allelicFraction as AlleleFrequency,alt ReferenceAllele,ref VariantAllele,transcript Transcript_ID,chromosome as Chromosome,NULL ReferenceGenome,'Tempus_inheritedIncidentalFindings_Historical' TableName	
from MDW.BR.Tempus_inheritedIncidentalFindings_Historical
where display is not null and len(display)>1
union all	
select order_accessionId,display as Biomarker,'somaticBiologicallyRelevantVariants' as Rawresult,hgvs_c as DNAAlteration,HGVS_p ProteinAlteration,NULL ClinicalSignificance,geneDescription Interpretation,variantDescription as VariantType,variantDescription VariantDescription,allelicFraction as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,transcript Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_somaticBiologicallyRelevantVariants_Historical' TableName                                           --- revisit	
from MDW.BR.Tempus_somaticBiologicallyRelevantVariants_Historical
where display is not null and len(display)>1
union all	
select order_accessionId,display as Biomarker,'somaticPotentiallyActionableCopyNumberVariants' as Rawresult,NULL DNAAlteration,NULL ProteinAlteration,NULL ClinicalSignificance,geneDescription Interpretation,variantDescription as VariantType,variantDescription VariantDescription,NULL as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,NULL Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_somaticPotentiallyActionableCopyNumberVariants_Historical' TableName                                            --- revisit	
from MDW.BR.Tempus_somaticPotentiallyActionableCopyNumberVariants_Historical
where display is not null and len(display)>1
union all	
select order_accessionId,display as Biomarker,'somaticPotentiallyActionableMutations' as Rawresult,hgvs_c as DNAAlteration,HGVS_p ProteinAlteration,NULL ClinicalSignificance,geneDescription Interpretation,variantDescription as VariantType,variantDescription VariantDescription,allelicFraction as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,transcript Transcript_ID,NULL as Chromosome,ReferenceGenome ,'Tempus_somaticPotentiallyActionableMutations_Historical' TableName                                           --- revisit	
from MDW.BR.Tempus_somaticPotentiallyActionableMutations_Historical	
where display is not null and len(display)>1
union all	
select order_accessionId,gene as Biomarker,'Negative' as Rawresult,NULL DNAAlteration,NULL ProteinAlteration,'Negative' ClinicalSignificance,NULL Interpretation,NULL as VariantType,NULL VariantDescription,NULL as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,NULL Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_pertinentNegativeGenes_Historical' TableName	
from MDW.BR.Tempus_pertinentNegativeGenes_Historical	
where gene is not null	and len(gene)>1
union all	
select order_accessionId,mmr_protein as Biomarker,mmr_result as Rawresult,NULL DNAAlteration,NULL ProteinAlteration,NULL ClinicalSignificance,mmr_interpretation Interpretation,NULL as VariantType,NULL VariantDescription,NULL as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,NULL Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_ihcFindings_Historical' TableName	
from MDW.BR.Tempus_ihcFindings_Historical	
union all	
select order_accessionId,antigen_name as Biomarker,interpretation as Rawresult,NULL DNAAlteration,NULL ProteinAlteration,NULL ClinicalSignificance,NULL Interpretation,NULL as VariantType,NULL VariantDescription,NULL as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,NULL Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_ihcFindings_Historical' TableName   --- revisit	
from MDW.BR.Tempus_ihcFindings_Historical	
union all	
select Tempus_Orders_Historical.order_accessionId,order_test_code as Biomarker,hrdResult as Rawresult,NULL DNAAlteration,NULL ProteinAlteration,NULL ClinicalSignificance,NULL Interpretation,NULL as VariantType,NULL VariantDescription,NULL as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,NULL Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_hrdFindings_historical' TableName	
from MDW.br.Tempus_Orders_Historical
inner join MDW.BR.Tempus_hrdFindings_historical
on Tempus_Orders_Historical.order_accessionId=Tempus_hrdFindings_historical.order_accessionId
 where order_test_code like '%HRD%'	
union all	
select order_accessionId,case when status is not null then 'MSI' end as Biomarker,status as Rawresult,hgvs_c as DNAAlteration,hgvs_p ProteinAlteration,NULL ClinicalSignificance,NULL Interpretation,NULL as VariantType,NULL VariantDescription,NULL as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,NULL Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_microsatelliteInstability_Historical' TableName	
from MDW.BR.Tempus_microsatelliteInstability_Historical	
where status is not null and len(status)>1	
union all
select Tempus_ihcFindings_Historical.order_accessionId,order_test_code as Biomarker,Tempus_ihcFindings_Historical.interpretation as Rawresult,NULL DNAAlteration,NULL ProteinAlteration,NULL ClinicalSignificance,NULL Interpretation,NULL as VariantType,NULL VariantDescription,NULL as AlleleFrequency,NULL ReferenceAllele,NULL VariantAllele,NULL Transcript_ID,NULL as Chromosome,NULL ReferenceGenome,'Tempus_ihcFindings_Historical' TableName
from MDW.br.Tempus_Orders_Historical inner join
MDW.br.Tempus_ihcFindings_Historical
on Tempus_Orders_Historical.order_accessionId=Tempus_ihcFindings_Historical.order_accessionId
where order_test_code like '%PD-L1%' --and len(Tempus_ihcFindings_Historical.interpretation)>1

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
    TableName into #Biomarker_Results
FROM CTE_Ranked
WHERE rn = 1

--CREATE CLUSTERED INDEX IX_BiomarkerResults_order_accessionId ON #Biomarker_Results(order_accessionId);	
	
Drop table if exists #Speciment_receiptDate
select distinct order_accessionId,max(CONVERT(VARCHAR(10), specimen_receiptDate, 101))specimen_receiptDate 
into #Speciment_receiptDate
from MDW.BR.Tempus_specimens_Historical
	  group by order_accessionId
	
	
DROP TABLE IF EXISTS #report_signoutDate;

WITH cte AS (
    SELECT 
        CAST(order_accessionId AS VARCHAR(50)) AS order_accessionId,
        report_workflow_reportStatus,
        MAX(report_signoutDate) AS report_signoutDate
    FROM MDW.BR.Tempus_Orders_Historical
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

	
-- Drop if exists, then create


--    DROP  INDEX if exists IX_BiomarkerResults_AccessionId ON #Biomarker_Results;

--CREATE CLUSTERED INDEX IX_BiomarkerResults_AccessionId 
--    ON #Biomarker_Results(order_accessionId);

---------------------------------------------------

   DROP  INDEX if exists IX_SpecimentReceipt_AccessionId ON #Speciment_receiptDate;

CREATE CLUSTERED INDEX IX_SpecimentReceipt_AccessionId 
    ON #Speciment_receiptDate(order_accessionId);

---------------------------------------------------


   DROP  INDEX if exists IX_ReportSignout_AccessionId ON #report_signoutDate;

CREATE CLUSTERED INDEX IX_ReportSignout_AccessionId 
    ON #report_signoutDate(order_accessionId);

---- Tempus Orders (main driver table)
--CREATE NONCLUSTERED INDEX IX_TempusOrders_AccessionId
--ON MDW.BR.Tempus_Orders_Historical(order_accessionId)
--INCLUDE (filename, report_workflow_reportStatus, patient_firstName, patient_lastName,
--         patient_emrId, patient_dateOfBirth, patient_sex, patient_diagnosis,
--         order_test_name, order_test_code, order_physician, order_institution,
--         schemaVersion, ingested_at, report_workflow_reportType);

---- Tempus Specimens (used for join + filtering tumor/normal dates/sites)
--CREATE NONCLUSTERED INDEX IX_TempusSpecimens_AccessionId
--ON MDW.BR.Tempus_specimens_Historical(order_accessionId)
--INCLUDE (specimen_receiptDate, specimen_collectionDate,
--         specimen_sampleCategory, specimen_sampleSite, specimen_institutionData_blockId);

---- Tempus IHC Findings
--CREATE NONCLUSTERED INDEX IX_TempusIHC_AccessionId
--ON MDW.BR.Tempus_ihcFindings_Historical(order_accessionId)
--INCLUDE (combinedPositiveScore, tumorProportionScore, percentImmuneCellStaining, percentTumorCellStaining);

---- Tempus HRD Findings
--CREATE NONCLUSTERED INDEX IX_TempusHRD_AccessionId
--ON MDW.BR.Tempus_hrdFindings_historical(order_accessionId)
--INCLUDE (hrdScore, percentageGenomeWideLoh);

---- HUGO Biomarker Master Lookup (joining on Biomarker only)
--CREATE NONCLUSTERED INDEX IX_HUGO_Biomarker
--ON MDW.dbo.HUGO_Biomarker_Masterlookup_Table(Biomarker)
--INCLUDE (Biomarker_HUGO_txopm, BiomarkerType_txopm);

--CREATE TABLE MDW.SI.MDW_Std_Tempus (
--    ID INT IDENTITY(1,1) PRIMARY KEY,
--	ReferenceLab varchar(100),
--    InputFile varchar(1000),
--    AccessionNumber varchar(100),
--    AccessionNumber_TXO varchar(100),
--    ReportType varchar(100),
--    OrderDate date,
--    OrderDate_txopm date,
--    CollectionDate_normal date,
--    CollectionDate_tumor date,
--    ReceiveDate_normal date,
--    ReceiveDate_tumor date,
--    ApproveDate date,
--    ReportDate date,
--    ApproveOrReportDate_txopm date,
--    PatientFullName_txopm varchar(800),
--    PatientFullName varchar(100),
--    PatientLastName varchar(150),
--    PatientFirstName varchar(100),
--    PatientMiddleName varchar(50),
--    MRN varchar(50),
--    DOB date,
--    Gender varchar(15),
--    CancerType_txopm varchar(50),
--    Diagnosis varchar(100),
--    DiagnosisCode_txopm varchar(300),
--    Lineage varchar(500),
--    PrimaryTumorSite varchar(100),
--    PanelName varchar(250),
--    TestName varchar(250),
--    Biomarker varchar(300),
--    Biomarker_HUGO_txopm varchar(100),
--    BiomarkerType_txopm varchar(20),
--    RawResult varchar(200),
--    RawResult_txopm varchar(75),
--    RawResult_Viz_txopm varchar(50),
--    DNAAlteration varchar(150),
--    DNAAlteration_txopm varchar(200),
--    ProteinAlteration varchar(100),
--    ProteinAlteration_3LC_txopm varchar(50),
--    ProteinAlteration_1LC_txopm varchar(50),
--    VariantOrigin varchar(200),
--    ClinicalSignificance varchar(500),
--    ClinicalTier varchar(150),
--    ClinicalTier_LOE varchar(300),
--    ClinicalSignificance_txopm varchar(150),
--    ClinicalTier_txopm varchar(300),
--    Interpretation varchar(MAX),
--    VariantType varchar(200),
--    VariantType_txopm varchar(80),
--    VariantDescription varchar(1000),
--    VariantDescription_txopm varchar(1000),
--    ReadDepth varchar(800),
--    AlleleFrequency varchar(300),
--    StartPositon_txopm varchar(500),
--    StopPosition_txopm varchar(500),
--    ReferenceAllele varchar(80),
--    VariantAllele varchar(80),
--    Position varchar(500),
--    Exon varchar(50),
--    TMB_Tumor_Fraction varchar(50),
--    TMB_Change_Per_MB varchar(50),
--    MSI_Protein_Change varchar(50),
--    IHC_PositiveSCore varchar(50),
--    IHC_TumorPurportionScore varchar(50),
--    IHC_PercentImmuneCellStaining varchar(50),
--    IHC_PercentTumorCellStaining varchar(50),
--    hrdScore varchar(50),
--    Percentage_Genome_wide_LOH varchar(50),
--    AdditionalTestResult_1_Measure varchar(500),
--    AdditionalTestResult_1_Value varchar(500),
--    AdditionalTestResult_2_Measure varchar(500),
--    AdditionalTestResult_2_Value varchar(500),
--    AdditionalTestResult_3_Measure varchar(500),
--    AdditionalTestResult_3_Value varchar(500),
--    AdditionalTestResult_4_Measure varchar(500),
--    AdditionalTestResult_4_Value varchar(500),
--    AdditionalTestResult_5_Measure varchar(500),
--    AdditionalTestResult_5_Value varchar(500),
--    AdditionalTestResult_6_Measure varchar(500),
--    AdditionalTestResult_6_Value varchar(500),
--    AdditionalTestResult_7_Measure varchar(500),
--    AdditionalTestResult_7_Value varchar(500),
--    Transcript_ID varchar(500),
--    Protein_ID varchar(150),
--    Chromosome varchar(150),
--    ReferenceGenome varchar(150),
--    Methodology varchar(300),
--    Technology varchar(300),
--    Technology_txopm varchar(300),
--    SpecimenSite_normal varchar(300),
--    SpecimenSite_tumor varchar(300),
--    SpecimenSite_Normal_Txopm varchar(300),
--    SpecimenSite_Tumor_Txopm varchar(300),
--    SpecimenType_normal varchar(300),
--    SpecimenType_tumor varchar(300),
--    SpecimenType_normal_txopm varchar(300),
--    SpecimenType_Tumor_Txopm varchar(300),
--    SpecimenID_normal varchar(300),
--    SpecimenID_tumor varchar(300),
--    orderingPhysician_MDWID int,
--    OrderingPhysicianNPI varchar(20),
--    OrderingPhysicianFullName_txopm varchar(500),
--    OrderingPhysicianFullName varchar(500),
--    OrderingPhysicianLastName varchar(300),
--    OrderingPhysicianFirstName varchar(150),
--    OrderingPhysicianMiddleName varchar(150),
--    ReferringPhysician_MDWID int,
--    ReferringPhysicianNPI varchar(20),
--    ReferringPhysicianFullName_txopm varchar(500),
--    ReferringPhysicianFullName varchar(500),
--    ReferringPhysicianLastName varchar(300),
--    ReferringPhysicianFirstName varchar(150),
--    ReferringPhysicianMiddleName varchar(150),
--    LocationName varchar(200),
--    LocationZip varchar(15),
--    LocationIKM numeric(5,0),
--    BenefitDrugs varchar(800),
--    LackOfBenefitDrugs varchar(800),
--    Notes_txopm varchar(MAX),
--    MDW_PatID numeric(18,0),
--    PatientKey varchar(2000),
--    PatientKeyMiddlename varchar(2000),
--    LoadID varchar(200),
--    Staging_load_date date,
--    Staging_file_name varchar(300)
--);


truncate table MDW.SI.MDW_Std_Tempus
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
cast(a.PatientFullName_txopm as varchar(800)) as PatientFullName_txopm,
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
	   ,Null[ReferralLab]
      ,teo.filename [InputFile]	
      ,teo.order_accessionId [AccessionNumber]	
      ,teo.order_tempusOrderId  [AccessionNumber_TXO]	
      ,teo.report_workflow_reportStatus [ReportType]	
      ,teso.specimen_receiptDate [OrderDate]	
      ,CONVERT(VARCHAR(10), teso.specimen_receiptDate, 101)[OrderDate_txopm]	
      ,case when specimen_sampleCategory='normal' then specimen_collectionDate else NULL end [CollectionDate_normal]	
      ,case when specimen_sampleCategory='tumor' then specimen_collectionDate else NULL end[CollectionDate_tumor]	
      ,case when specimen_sampleCategory='normal' then tes.specimen_receiptDate else NULL end[ReceiveDate_normal]	
      ,case when specimen_sampleCategory='tumor' then tes.specimen_receiptDate else NULL end[ReceiveDate_tumor]	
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
      ,case when specimen_sampleCategory='tumor' then specimen_sampleSite else NULL end [PrimaryTumorSite]	
      ,teo.order_test_name [PanelName]	
      ,teo.order_test_code [TestName]	
      ,br.[Biomarker]	
      ,hm.Biomarker_HUGO_txopm [Biomarker_HUGO_txopm]	
      ,hm.BiomarkerType_txopm [BiomarkerType_txopm]	
      ,COALESCE(br.[RawResult],teo.report_workflow_details)[RawResult]
	  ,Null [RawResult_txopm]
	  ,Null [RawResult_viz_txopm]
      --,urr.[RawResult_txopm]
      --,urr.[RawResult_viz_txopm]	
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
      ,NULL[TMB_Tumor_Fraction]	
      ,NULL[TMB_Change_Per_MB]	
      ,NULL[MSI_Protein_Change]                  ---Revisit	
      ,tei.combinedPositiveScore [IHC_PositiveScore]	
      ,tei.tumorProportionScore [IHC_TumorPurportionScore]	
      ,tei.percentImmuneCellStaining [IHC_PercentImmuneCellStaining]	
      ,tei.percentTumorCellStaining [IHC_PercentTumorCellStaining]	
      ,teh.hrdScore [hrdScore]	
      ,teh.percentageGenomeWideLoh [Percentage_Genome_wide_LOH]	
      ,br.[Transcript_ID]	
      ,NULL[Protein_ID]	
      ,br.[Chromosome]	
      ,br.[ReferenceGenome]	
      ,NULL[Methodology]	
      ,teo.report_workflow_reportType [Technology]	
      ,NULL[Technology_txopm]	
      ,case when specimen_sampleCategory<>'tumor' then specimen_sampleSite else Null end[SpecimenSite_normal]	
      ,case when specimen_sampleCategory='tumor' then specimen_sampleSite else Null end[SpecimenSite_tumor]
	  -- ,case when specimen_sampleCategory<>'tumor' then us.SpecimenSite_Txopm 
	  -- else Null end [SpecimenSite_normal_TXOPM]
	  --,case when specimen_sampleCategory='tumor' then usT.SpecimenSite_Txopm 
	  --else Null end [SpecimenSite_tumor_TXOPM]
	  ,Null SpecimenSite_normal_TXOPM
	  ,Null SpecimenSite_tumor_TXOPM
      ,case when specimen_sampleCategory<>'tumor' then specimen_institutionData_blockId else Null end[SpecimenType_normal]	
      ,case when specimen_sampleCategory='tumor' then specimen_institutionData_blockId else Null end[SpecimenType_tumor]
	  ,NULL SpecimenType_normal_txopm
      ,NULL SpecimenType_Tumor_Txopm
      ,case when specimen_sampleCategory<>'tumor' then specimen_sampleSite else NULL end[SpecimenID_normal]	
      ,case when specimen_sampleCategory='tumor' then specimen_sampleSite else NULL end[SpecimenID_tumor]
	  ,NUll orderingPhysician_MDWID
      ,NULL[OrderingPhysicianNPI]	
      ,NULL[OrderingPhysicianFullName_txopm]	
      ,teo.order_physician [OrderingPhysicianFullName]	
      ,SUBSTRING(teo.order_physician, CHARINDEX(' ', teo.order_physician) + 1, LEN(teo.order_physician)) [OrderingPhysicianLastName]	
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
	  ,lower(concat(teo.patient_lastName,',',teo.patient_firstName,'-',convert(varchar(8),cast(teo.patient_dateOfBirth as date),112)))[PatientKey]
      ,NULL[PatientKeyMiddlename]	
      ,teo.schemaVersion [LoadID]	
      ,teo.ingested_at [Staging_load_date]	
      ,teo.filename [Staging_file_name]	
      ,NULL[MDW_PatID]  
	  from MDW.BR.Tempus_Orders_Historical teo with (nolock)
	  left join #Biomarker_Results br with (nolock)
	  on teo.order_accessionId=br.order_accessionId
	  left join #Speciment_receiptDate teso with (nolock)
	  on teso.order_accessionId=teo.order_accessionId
	  left join MDW.BR.Tempus_specimens_Historical tes with (nolock)
	  on teo.order_accessionId=tes.order_accessionId
	  left join #report_signoutDate teoa with (nolock)
	  on teo.order_accessionId=teoa.order_accessionId
	  left join MDW.BR.Tempus_ihcFindings_Historical tei with (nolock)
	  on tei.order_accessionId=teo.order_accessionId
	  left join MDW.BR.Tempus_hrdFindings_historical teh with (nolock)
	  on teh.order_accessionId=teo.order_accessionId
	  left join MDW.SI.ucl_HUGO_Biomarker hm with (nolock)
	  on hm.Biomarker=br.Biomarker
	  --Left join si.ucl_ClinSig uCS on br.ClinicalSignificance=uCS.ClinicalSignificance and uCS.RefLab='Tempus'
	  ----left join si.ucl_Location uL with (nolock)on teo.order_institution=uL.LocationName and uL.RefLab='Tempus'
	  --left join si.ucl_RawResult urr with (nolock) on br.Rawresult=urr.RawResult and urr.RefLab='Tempus'
	  --left join si.ucl_Specimen uS with (nolock) on specimen_sampleSite = uS.SpecimenSite_Normal and uS.RefLab='Tempus'
	  --left join si.ucl_Specimen uSt with (nolock) on specimen_sampleSite = uST.SpecimenSite_tumor and usT.RefLab='Tempus'
	  --left join si.ucl_Variant uV on uV.VariantType =br.VariantType and uV.RefLab='Tempus'
	  --left join si.ucl_Variant uVD on uVD.VariantDescription=br.VariantDescription and UVD.RefLab='Tempus'
	  --left join si.ucl_Provider uPr with (nolock) on uPR.fullname=teo.order_physician and uPR.RefLab='Tempus'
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
cast(a.PatientFullName_txopm as varchar(800)),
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
