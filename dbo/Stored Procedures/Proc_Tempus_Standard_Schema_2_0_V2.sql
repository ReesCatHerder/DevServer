/****** Script for SelectTopNRows command from SSMS  ******/
CREATE proc [dbo].[Proc_Tempus_Standard_Schema_2_0_V2] as


/* Purpose: insert data from MDW Trmpus BR
Cadance: Only data related to Netnew Json Documents will be processed
Source : MDW.br.Tempus_**********_2_0 tables
Target : Reflab_staging.dbo.Tempus */

drop table if exists ZZ_Tempus_InputFile_drop
select distinct cast(InputFile as varchar(500)) InputFile
into ZZ_Tempus_InputFile_drop
from Reflab_Staging.dbo.Tempus
where 1=2 -- for processing all records
create clustered index ZZ_Tempus_InputFile_drop on ZZ_Tempus_InputFile_drop(InputFile)
DROP TABLE IF EXISTS ZZ_Tempus_Biomarker_drop;

SELECT a.*
INTO ZZ_Tempus_Biomarker_drop
FROM (
    SELECT DISTINCT 
        tsb.Filename,
        cast(tsb.order_accessionId as varchar(300)) order_accessionId,
        tsb.gene,
        tsb.geneDescription,
        tsb.HGVS_p,
        tsb.HGVS_c,
        tsb.transcript,
        tsb.variantDescription,
        tsb.variantType,
        tsb.allelicFraction,
        '' AS therapy,
        '' AS tissue,
        '' AS referenceGenome,
        'likely pathogenic' AS ClinicalSignificance,
        'detected' AS RawResult
    FROM MDW.br.Tempus_somaticBiologicallyRelevantVariants_2_0 tsb
	left join ZZ_Tempus_InputFile_drop b on b.InputFile=tsb.Filename
    WHERE ISNULL(tsb.gene, '') <> '' and b.InputFile  is null

    UNION ALL

    SELECT DISTINCT 
        tla.Filename,
        cast(tla.order_accessionId as varchar(300)) order_accessionId,
        tla.display AS gene,
        '' AS geneDescription,
        '' AS HGVS_p,
        '' AS HGVS_c,
        '' AS transcript,
        '' AS variantDescription,
        '' AS variantType,
        '' AS allelicFraction,
        '' AS therapy,
        '' AS tissue,
        '' AS referenceGenome,
        '' AS ClinicalSignificance,
        'detected' AS RawResult
    FROM MDW.br.Tempus_lowCoverageAmplicons_2_0 tla
	left join ZZ_Tempus_InputFile_drop b on b.InputFile=tla.Filename
    WHERE ISNULL(tla.display, '') <> '' and b.InputFile  is null

    UNION ALL

    SELECT DISTINCT 
        tpn.Filename,
        cast(tpn.order_accessionId as varchar(300)) order_accessionId,
        tpn.gene,
        '' AS geneDescription,
        '' AS HGVS_p,
        '' AS HGVS_c,
        '' AS transcript,
        '' AS variantDescription,
        '' AS variantType,
        '' AS allelicFraction,
        '' AS therapy,
        '' AS tissue,
        '' AS referenceGenome,
        '' AS ClinicalSignificance,
        'Negative' AS RawResult
    FROM MDW.br.Tempus_pertinentNegativeGenes_2_0 tpn
	left join ZZ_Tempus_InputFile_drop b on b.InputFile=tpn.Filename
    WHERE ISNULL(tpn.gene, '') <> '' and  b.InputFile  is null

    UNION ALL

    SELECT DISTINCT 
        tsp.Filename,
        cast(tsp.order_accessionId as varchar(300)) order_accessionId,
        tsp.gene,
        tsp.geneDescription,
        '' AS HGVS_p,
        '' AS HGVS_c,
        '' AS transcript,
        tsp.variantDescription,
        tsp.variantType,
        '' AS allelicFraction,
        tsp.therapy,
        tsp.tissue,
        '' AS referenceGenome,
        'pathogenic' AS ClinicalSignificance,
        'detected' AS RawResult
    FROM MDW.br.Tempus_somaticPotentiallyActionableCopyNumberVariants_2_0 tsp
	left join ZZ_Tempus_InputFile_drop b on b.InputFile=tsp.Filename
    WHERE ISNULL(tsp.gene, '') <> '' and b.InputFile  is null

    UNION ALL

    SELECT DISTINCT 
        tspa.Filename,
        cast(tspa.order_accessionId as varchar(300)) order_accessionId,
        tspa.gene,
        tspa.geneDescription,
        tspa.HGVS_p,
        tspa.HGVS_c,
        tspa.transcript,
        tspa.variantDescription,
        '' AS variantType,
        tspa.allelicFraction,
        '' AS therapy,
        '' AS tissue,
        tspa.referenceGenome,
        'pathogenic' AS ClinicalSignificance,
        'detected' AS RawResult
    FROM MDW.br.Tempus_somaticPotentiallyActionableMutations_2_0 tspa
	left join ZZ_Tempus_InputFile_drop b on b.InputFile=tspa.Filename
    WHERE ISNULL(tspa.gene, '') <> '' and  b.InputFile  is null

    UNION ALL

    SELECT DISTINCT 
        tsv.Filename,
        cast(tsv.order_accessionId as varchar(300)) order_accessionId,
        tsv.gene,
        tsv.geneDescription,
        tsv.[HGVS.P] AS HGVS_p,
        tsv.[HGVS.c] AS HGVS_c,
        tsv.transcript,
        tsv.variantDescription,
        tsv.variantType,
        tsv.allelicFraction,
        '' AS therapy,
        '' AS tissue,
        '' AS referenceGenome,
        'variant of uncertain significance' AS ClinicalSignificance,
        'detected' AS RawResult
    FROM MDW.br.Tempus_somaticVariantsOfUnknownSignificance_2_0 tsv
	left join ZZ_Tempus_InputFile_drop b on b.InputFile=tsv.Filename
    WHERE ISNULL(tsv.gene, '') <> '' and b.InputFile  is null

    UNION ALL

    SELECT DISTINCT 
        fv.Filename,
        cast(fv.order_accessionId as varchar(300)) order_accessionId,
        fv.gene3 AS gene,
        fv.geneDescription,
        '' AS HGVS_p,
        '' AS HGVS_c,
        '' AS transcript,
        fv.variantDescription,
        '' AS variantType,
        '' AS allelicFraction,
        '' AS therapy,
        '' AS tissue,
        '' AS referenceGenome,
        'pathogenic' AS ClinicalSignificance,
        'detected' AS RawResult
    FROM MDW.br.Tempus_fusionVariants_2_0 fv
	left join ZZ_Tempus_InputFile_drop b on b.InputFile=fv.Filename
    WHERE ISNULL(fv.gene3, '') <> ''and  b.InputFile  is null

    UNION ALL

    SELECT DISTINCT 
        ir.Filename,
        cast(ir.order_accessionId as varchar(300)) order_accessionId,
        ir.gene,
        ir.geneDescription,
        ir.HGVS_p,
        ir.HGVS_c,
        ir.transcript,
        ir.variantDescription,
        '' AS variantType,
        '' AS allelicFraction,
        '' AS therapy,
        '' AS tissue,
        '' AS referenceGenome,
        '' AS ClinicalSignificance,
        'detected' AS RawResult
    FROM MDW.br.Tempus_inheritedRelevantVariants_2_0 ir
	left join ZZ_Tempus_InputFile_drop b on b.InputFile=ir.Filename
    WHERE ISNULL(ir.gene, '') <> '' and b.InputFile  is null

    UNION ALL

    SELECT DISTINCT 
        ii.Filename,
        cast(ii.order_accessionId as varchar(300)) order_accessionId,
        ii.gene,
        ii.geneDescription,
        ii.HGVS_p,
        ii.HGVS_c,
        ii.transcript,
        ii.variantDescription,
        '' AS variantType,
        '' AS allelicFraction,
        '' AS therapy,
        '' AS tissue,
        '' AS referenceGenome,
        '' AS ClinicalSignificance,
        'detected' AS RawResult
    FROM MDW.br.Tempus_inheritedIncidentalFindings_2_0 ii
	left join ZZ_Tempus_InputFile_drop b on b.InputFile=ii.Filename
    WHERE ISNULL(ii.gene, '') <> '' and  b.InputFile  is null

    UNION ALL

    SELECT DISTINCT 
        a.Filename,
        cast(a.order_accessionId as varchar(300)) order_accessionId,
        'HRD' AS gene,
        'HRD' AS geneDescription,
        '' AS HGVS_p,
        '' AS HGVS_c,
        '' AS transcript,
        '' AS variantDescription,
        '' AS variantType,
        '' AS allelicFraction,
        '' AS therapy,
        '' AS tissue,
        '' AS referenceGenome,
        '' AS ClinicalSignificance,
        hrdResult AS RawResult
    FROM MDW.br.Tempus_hrdFindings_2_0 a
	left join ZZ_Tempus_InputFile_drop b on b.InputFile=a.Filename
    WHERE ISNULL(hrdResult, '') <> ''and  b.InputFile  is null

    UNION ALL

    SELECT DISTINCT 
        a.Filename,
        cast(a.order_accessionId as varchar(300)) order_accessionId,
        antigen_name AS gene,
        '' AS geneDescription,
        '' AS HGVS_p,
        '' AS HGVS_c,
        '' AS transcript,
        antigen_pdl1clone AS variantDescription,
        '' AS variantType,
        '' AS allelicFraction,
        '' AS therapy,
        '' AS tissue,
        '' AS referenceGenome,
        '' AS ClinicalSignificance,
        interpretation AS RawResult
    FROM MDW.br.Tempus_ihcFindings_2_0 a
	left join ZZ_Tempus_InputFile_drop b on b.InputFile=a.Filename
    WHERE ISNULL(antigen_name, '') <> '' and  b.InputFile  is null

    UNION ALL

    SELECT DISTINCT 
        a.Filename,
        cast(a.order_accessionId as varchar(300)) order_accessionId,
        mmr_protein AS gene,
        '' AS geneDescription,
        '' AS HGVS_p,
        '' AS HGVS_c,
        '' AS transcript,
        '' AS variantDescription,
        '' AS variantType,
        '' AS allelicFraction,
        '' AS therapy,
        '' AS tissue,
        '' AS referenceGenome,
        '' AS ClinicalSignificance,
        mmr_interpretation AS RawResult
    FROM MDW.br.Tempus_ihcFindings_2_0 a
	left join ZZ_Tempus_InputFile_drop b on b.InputFile=a.Filename
    WHERE ISNULL(mmr_protein, '') <> '' and  b.InputFile  is null
) a

create clustered index ZZ_Tempus_Biomarker_drop on ZZ_Tempus_Biomarker_drop(order_accessionId)
--select * from ZZ_Tempus_Biomarker_drop

drop table if exists ZZ_Tempus_Order_drop

SELECT DISTINCT 
    'Tempus' AS [ReferenceLab],
    trd.filename AS [InputFile],
    cast(trd.[order_tempusOrderId] as varchar(300))  [AccessionNumber],
    trd.[order_accessionId] AS [AccessionNumber_TXO],
    trd.[report_workflow_reportStatus] AS [ReportType],
    try_cast(ts.[specimen_receiptDate] as datetime) AS [OrderDate],
    FORMAT(
        CAST(CONVERT(DATE, REPLACE(TRY_CAST(ts.[specimen_receiptDate] AS DATE), ',', '/')) AS DATE),
        'd', 'en-us'
    ) AS [OrderDate_txopm],
	ts.specimen_sampleSite [SpecimenSite_tumor],
	tn.specimen_sampleSite [SpecimenSite_Normal],
     try_cast(tn.[specimen_collectionDate]  as datetime) AS [CollectionDate_normal],
    try_cast(ts.[specimen_collectionDate] as datetime) AS [CollectionDate_tumor],
    try_cast(tn.[specimen_receiptDate] as datetime) AS [ReceiveDate_normal],
    try_cast(ts.[specimen_receiptDate] as datetime) AS [ReceiveDate_tumor],
    try_cast(trd.[report_signoutDate] as datetime) AS [ApproveDate],
    try_cast(trd.[report_signoutDate] as datetime) AS [ReportDate],
    try_cast(trd.[report_signoutDate]   as datetime)  AS [ApproveOrReportDate_txopm],
    '' AS [PatientFullName_txopm],
    CONCAT(trd.[patient_lastName], trd.[patient_firstName]) AS [PatientFullName],
    trd.[patient_lastName] AS [PatientLastName],
    trd.[patient_firstName] AS [PatientFirstName],
    '' AS [PatientMiddleName],
    trd.[patient_emrId] AS [MRN],
    trd.[patient_dateOfBirth] AS [DOB],
    trd.[patient_sex] AS [Gender],
    trd.[patient_diagnosis] AS [Diagnosis],
    trd.[order_test_description] AS [PanelName],
    cast(trd.[order_test_code]  as varchar(300))AS [TestName],
    trd.[report_workflow_details],
    trd.[order_physician] AS [OrderingPhysicianFullName],
    LTRIM(RIGHT(trd.[order_physician], LEN(trd.[order_physician]) - CHARINDEX(' ', trd.[order_physician] + ' '))) AS [OrderingPhysicianLastName],
    LEFT(trd.[order_physician], CHARINDEX(' ', trd.[order_physician] + ' ') - 1) AS [OrderingPhysicianFirstName],
    trd.order_institution AS [LocationName],
    trd.lab_zip AS [LocationZip],
    trd.[report_notes] AS [Notes_txopm],
    trd.filename AS [Staging_file_name]
	,isnull(ts.[specimen_contentsReceivedLabel],ts.[specimen_sampleCategory]) [SpecimenType_tumor]
	,isnull(tn.[specimen_contentsReceivedLabel],tn.[specimen_sampleCategory]) [SpecimenType_Normal]
	,trd.ingested_at
	into ZZ_Tempus_Order_drop
 FROM 
    MDW.br.[Tempus_Orders_2_0] trd
left join ZZ_Tempus_InputFile_drop b on b.InputFile=trd.Filename
LEFT JOIN 
    MDW.br.[Tempus_specimens_2_0] ts 
    ON trd.order_accessionId = ts.order_accessionId 
    AND ts.specimen_sampleCategory IN ('cfDNA specimen', 'heme', 'tumor')
LEFT JOIN 
    MDW.br.[Tempus_specimens_2_0] tn 
    ON trd.order_accessionId = tn.order_accessionId 
    AND tn.specimen_sampleCategory IN ('normal')
where b.InputFile  is null;
	create Clustered index ZZ_Tempus_Order_drop on ZZ_Tempus_Order_drop(testname)

	drop table if exists ZZ_Tempus_Panel_drop
	select distinct cast(PanelName as varchar(300)) PanelName
	,cast(GeneName as varchar(300)) GeneName into ZZ_Tempus_Panel_drop 
	from 
	[Tempus_VCF].[dbo].[Gene_List]
	union 
	select Distinct cast(b.TestName as varchar(300)), cast(gene as varchar(300)) from ZZ_Tempus_Biomarker_drop a 
	inner join ZZ_Tempus_Order_drop b on a.Filename=b.InputFile
	order by 2

	create clustered index ZZ_Tempus_Panel_drop on ZZ_Tempus_Panel_drop(PanelName)

	--select TestName from #master_data

Drop table if exists ZZ_Tempus_Structure_drop 
	select Distinct A.*,b.GeneName into ZZ_Tempus_Structure_drop
	from .ZZ_Tempus_Order_drop a 
	left join ZZ_Tempus_Panel_drop B on a.TestName=b.PanelName
	--where ReportType<>'biomarker_absent'

create clustered index ZZ_Tempus_Structure_drop on ZZ_Tempus_Structure_drop(GeneName,[AccessionNumber])


insert into Reflab_Staging.dbo.Tempus
SELECT distinct 'Tempus' [ReferenceLab]
      ,trd.[InputFile]
      ,trd. [AccessionNumber]
      ,trd. [AccessionNumber_TXO]
      ,trd. [ReportType]
      ,convert(varchar,try_cast(trd. [OrderDate] as date),101) as [OrderDate]
      ,FORMAT(cast(convert(date,replace(try_cast(trd. [OrderDate] as date),',','/')) as date), 'd', 'en-us') as  [OrderDate_txopm]
      ,''[CollectionDate_normal]
      ,convert(varchar,try_cast(trd. [CollectionDate_tumor] as date),101) as [CollectionDate_tumor]
      ,''[ReceiveDate_normal]
      ,convert(varchar,try_cast(trd. [ReceiveDate_tumor] as date),101) as [ReceiveDate_tumor]
      ,convert(varchar,try_cast(trd.[ApproveDate] as date),101) as [ApproveDate]
      ,convert(varchar,try_cast(trd.[ReportDate] as date),101) as [ReportDate]
      ,convert(varchar,try_cast(trd.[ApproveOrReportDate_txopm] as date),101) as [ApproveOrReportDate_txopm]
      ,''[PatientFullName_txopm]
      , [PatientFullName]
      ,trd. [PatientLastName]
      ,trd.[PatientFirstName]
      ,''[PatientMiddleName]
      ,trd. [MRN]
      ,convert(varchar, cast(trd. [DOB] as date), 101) as [DOB]
      ,trd. [Gender]
      ,''[CancerType_txopm]
      ,trd. [Diagnosis]
      ,''[DiagnosisCode_txopm]
      ,b.tissue [Lineage]
      ,''[PrimaryTumorSite]
      ,trd.[PanelName]
      ,trd.[TestName]
      ,trd.GeneName [Biomarker]
      ,hb.Biomarker_HUGO_txopm [Biomarker_HUGO_txopm]
      ,hb.BiomarkerType_txopm [BiomarkerType_txopm]
      ,coalesce(b.RawResult,b.variantDescription,Null) [RawResult]
      ,''[RawResult_txopm]
      ,''[RawResult_Viz_txopm]
      ,b.[HGVS_c] [DNAAlteration]
      ,''[DNAAlteration_txopm]
      ,b.[HGVS_p] [ProteinAlteration]
      ,''[ProteinAlteration_3LC_txopm]
      ,''[ProteinAlteration_1LC_txopm]
      ,''[VariantOrigin]
      ,b.ClinicalSignificance [ClinicalSignificance]
      ,''[ClinicalTier]
      ,''[ClinicalTier_LOE]
      ,''[ClinicalSignificance_txopm]
      ,''[ClinicalTier_txopm]
      ,''[AdditionalTestResult_1_Measure]
      ,''[AdditionalTestResult_1_Value]
      ,''[AdditionalTestResult_2_Measure]
      ,''[AdditionalTestResult_2_Value]
      ,''[AdditionalTestResult_3_Measure]
      ,''[AdditionalTestResult_3_Value]
      ,''[AdditionalTestResult_4_Measure]
      ,''[AdditionalTestResult_4_Value]
      ,''[AdditionalTestResult_5_Measure]
      ,''[AdditionalTestResult_5_Value]
      ,''[AdditionalTestResult_6_Measure]
      ,''[AdditionalTestResult_6_Value]
      ,''[AdditionalTestResult_7_Measure]
      ,''[AdditionalTestResult_7_Value]
      ,isnull(b.geneDescription,trd.[report_workflow_details])[Interpretation]
      ,b.variantType [VariantType]
      ,''[VariantType_txopm]
      ,b.variantDescription [VariantDescription]
      ,''[VariantDescription_txopm]
      ,''[ReadDepth]
      ,b.allelicFraction [AlleleFrequency]
      ,''[StartPositon_txopm]
      ,''[StopPosition_txopm]
      ,''[ReferenceAllele]
      ,''[VariantAllele]
      ,''[Position]
      ,''[Exon]
      ,b.transcript [Transcript_ID]
      ,''[Protein_ID]
      ,''[Chromosome]
      ,b.referenceGenome [ReferenceGenome]
      ,''[Methodology]
      ,''[Technology]
      ,''[Technology_txopm]
      ,[SpecimenSite_normal]
      ,[SpecimenSite_tumor]
      ,[SpecimenType_normal]
      , [SpecimenType_tumor]
      ,''[SpecimenID_normal]
      ,''[SpecimenID_tumor]
      ,c.OrderingPhysicianNPI [OrderingPhysicianNPI]
      ,''[OrderingPhysicianFullName_txopm]
      ,trd. [OrderingPhysicianFullName]
      ,[OrderingPhysicianLastName]
      , [OrderingPhysicianFirstName]
      ,''[OrderingPhysicianMiddleName]
      ,''[ReferringPhysicianNPI]
      ,''[ReferringPhysicianFullName_txopm]
      ,''[ReferringPhysicianFullName]
      ,''[ReferringPhysicianLastName]
      ,''[ReferringPhysicianFirstName]
      ,''[ReferringPhysicianMiddleName]
      ,trd. [LocationName]
      ,trd.[LocationZip]
      ,''[LocationIKM]
      ,''[BenefitDrugs]
      ,''[LackOfBenefitDrugs]
      ,trd.[Notes_txopm]
      ,lower([PatientFullName])+'-'+convert(varchar(8),cast(DOB as date),112) as PatientKey
      ,lower([PatientFullName])+PatientMiddleName+'-'+convert(varchar(8),cast(DOB as date),112) as PatientKeywMiddlename
      ,''[LoadID]
      --,convert(varchar(8),cast(getdate() as date),112) 
	  ,convert(varchar(8),cast(trd.ingested_at as date),112) as [Staging_load_date]
      ,trd.[Staging_file_name]
  FROM ZZ_Tempus_Structure_drop trd
  left join ZZ_Tempus_Biomarker_drop b
  on trd.AccessionNumber_TXO=b.order_accessionId
  and trd.GeneName=b.gene and trd.InputFile=b.Filename
   left join Green_Hornet.[dbo].[Biomarker_Hugo_Biomarker_and_Type](Nolock) hb
  on hb.Biomarker=b.gene or hb.Biomarker=trd.GeneName
  left join Green_Hornet.dbo.[Master Data for Ordering Physician with NPI](Nolock) c
  on trd.OrderingPhysicianFullName=c.OrderingPhysicianFullName
  where convert(varchar(8),cast(trd.ingested_at as date),112)= (select max(convert(varchar(8),cast(ingested_at as date),112)) from MDW.Br.Tempus_Orders_2_0)
 --where InputFile='result_9241719e-b26d-4feb-af52-e5931a0961e9.json'
 --order by trd.GeneName
  --drop table if exists ZZ_Tempus_Biomarker_drop;
  --  drop table if exists ZZ_Tempus_Order_drop;
	 -- drop table if exists ZZ_Tempus_InputFile_drop;
	 -- drop table if exists ZZ_Tempus_Panel_drop;
	 -- drop table if exists ZZ_Tempus_Structure_drop;




	------ Validation
	--Select * from ZZ_Tempus_Biomarker_drop
	--where Filename='result_9a188a53-8b5a-44fa-810b-2371292e5731.json'

 ----Select * from ZZ_Tempus_Order_drop
 ----where AccessionNumber='25cinkjb';
	----Select * from ZZ_Tempus_InputFile_drop;
	----Select * from ZZ_Tempus_Panel_drop;
	--Select * from ZZ_Tempus_Structure_drop
	--where InputFile='result_9241719e-b26d-4feb-af52-e5931a0961e9.json'
	  
