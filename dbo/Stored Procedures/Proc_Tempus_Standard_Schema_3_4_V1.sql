/****** Script for SelectTopNRows command from SSMS  ******/
CREATE proc [dbo].[Proc_Tempus_Standard_Schema_3_4_V1] as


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

SELECT DISTINCT tpn.Filename,
    tpn.order_accessionId,
    tpn.gene AS Biomarker,
    CONCAT(tpn.allele1, ',', tpn.allele2) AS RawResult,
    NULL AS DNAAlteration,
    NULL AS ProteinAlteration,
    NULL AS ClinicalSignificance,
    NULL AS Interpretation,
    NULL AS VariantType,
    NULL AS VariantDescription,
    NULL AS AlleleFrequency,
    NULL AS ReferenceAllele,
    NULL AS VariantAllele,
    NULL AS Transcript_ID,
    NULL AS Chromosome,
    NULL AS ReferenceGenome,
    'Tempus_hlaTyping_3_4' AS TableName,
    NULL AS Exon
FROM MDW.BR.Tempus_hlaTyping_3_4 tpn
LEFT JOIN ZZ_Tempus_InputFile_drop b ON b.InputFile = tpn.Filename
WHERE ISNULL(tpn.gene, '') <> '' AND b.InputFile IS NULL

UNION ALL

SELECT DISTINCT tpn.Filename,
    tpn.order_accessionId,
    tpn.gene AS Biomarker,
    tpn.clinicalSignificance AS RawResult,
    tpn.cVar AS DNAAlteration,
    tpn.pVar AS ProteinAlteration,
    tpn.clinicalSignificance AS ClinicalSignificance,
    tpn.geneDescription AS Interpretation,
    tpn.variantDescription AS VariantType,
    tpn.variantDescription AS VariantDescription,
    NULL AS AlleleFrequency,
    NULL AS ReferenceAllele,
    NULL AS VariantAllele,
    tpn.transcript_display AS Transcript_ID,
    tpn.chromosome_value_display AS Chromosome,
    NULL AS ReferenceGenome,
    'Tempus_likelyPathogenic_3_4' AS TableName,
    NULL AS Exon
FROM MDW.BR.Tempus_likelyPathogenic_3_4 tpn
LEFT JOIN ZZ_Tempus_InputFile_drop b ON b.InputFile = tpn.Filename
WHERE ISNULL(tpn.gene, '') <> '' AND b.InputFile IS NULL

UNION ALL

SELECT DISTINCT tpn.Filename,
    tpn.order_accessionId,
    tpn.gene AS Biomarker,
    'Low coverage amplicon' AS RawResult,
    NULL AS DNAAlteration,
    NULL AS ProteinAlteration,
    'Low coverage amplicon' AS ClinicalSignificance,
    NULL AS Interpretation,
    NULL AS VariantType,
    NULL AS VariantDescription,
    NULL AS AlleleFrequency,
    NULL AS ReferenceAllele,
    NULL AS VariantAllele,
    NULL AS Transcript_ID,
    NULL AS Chromosome,
    NULL AS ReferenceGenome,
    'Tempus_lowCoverageAmplicons_3_4' AS TableName,
    NULL AS Exon
FROM MDW.BR.Tempus_lowCoverageAmplicons_3_4 tpn
LEFT JOIN ZZ_Tempus_InputFile_drop b ON b.InputFile = tpn.Filename
WHERE ISNULL(tpn.gene, '') <> '' AND b.InputFile IS NULL

UNION ALL

SELECT DISTINCT tpn.Filename,
    tpn.order_accessionId,
    tpn.gene AS Biomarker,
    tpn.clinicalSignificance AS RawResult,
    tpn.cVar AS DNAAlteration,
    tpn.pVar AS ProteinAlteration,
    tpn.clinicalSignificance AS ClinicalSignificance,
    tpn.geneDescription AS Interpretation,
    tpn.variantDescription AS VariantType,
    tpn.variantDescription AS VariantDescription,
    NULL AS AlleleFrequency,
    NULL AS ReferenceAllele,
    NULL AS VariantAllele,
    tpn.transcript_display AS Transcript_ID,
    tpn.chromosome_value_display AS Chromosome,
    NULL AS ReferenceGenome,
    'Tempus_pathogenic_variants_3_4' AS TableName,
    NULL AS Exon
FROM MDW.BR.Tempus_pathogenic_variants_3_4 tpn
LEFT JOIN ZZ_Tempus_InputFile_drop b ON b.InputFile = tpn.Filename
WHERE ISNULL(tpn.gene, '') <> '' AND b.InputFile IS NULL

UNION ALL

SELECT DISTINCT tpn.Filename,
    tpn.order_accessionId,
    ISNULL(ISNULL(tpn.gene, tpn.gene3Display), tpn.gene5Display) AS Biomarker,
    'PotentiallyActionable Variants' AS RawResult,
    tpn.cVar AS DNAAlteration,
    tpn.pVar AS ProteinAlteration,
    NULL AS ClinicalSignificance,
    tpn.geneDescription AS Interpretation,
    tpn.variantDescription AS VariantType,
    tpn.variantDescription AS VariantDescription,
    tpn.allelicFraction AS AlleleFrequency,
    NULL AS ReferenceAllele,
    NULL AS VariantAllele,
    tpn.transcript_display AS Transcript_ID,
    tpn.chromosome_value_display AS Chromosome,
    NULL AS ReferenceGenome,
    'Tempus_potentiallyActionable_variants_3_4' AS TableName,
    CASE
        WHEN CHARINDEX('exon', tpn.variantDescription) > 0
         AND CHARINDEX(')', tpn.variantDescription, CHARINDEX('exon', tpn.variantDescription)) > CHARINDEX('exon', tpn.variantDescription)
        THEN LTRIM(RTRIM(SUBSTRING(
                tpn.variantDescription,
                CHARINDEX('exon', tpn.variantDescription),
                CHARINDEX(')', tpn.variantDescription, CHARINDEX('exon', tpn.variantDescription)) - CHARINDEX('exon', tpn.variantDescription)
        )))
        ELSE NULL
    END AS Exon
FROM MDW.BR.Tempus_potentiallyActionable_variants_3_4 tpn
LEFT JOIN ZZ_Tempus_InputFile_drop b ON b.InputFile = tpn.Filename
WHERE (ISNULL(tpn.gene, '') <> '' OR ISNULL(tpn.gene3Display, '') <> '' OR ISNULL(tpn.gene5Display, '') <> '')
  AND b.InputFile IS NULL

UNION ALL

SELECT DISTINCT tpn.Filename,
    tpn.order_accessionId,
    tpn.gene AS Biomarker,
    tpn.clinicalSignificance AS RawResult,
    tpn.cVar AS DNAAlteration,
    tpn.pVar AS ProteinAlteration,
    tpn.clinicalSignificance AS ClinicalSignificance,
    tpn.geneDescription AS Interpretation,
    tpn.variantDescription AS VariantType,
    tpn.variantDescription AS VariantDescription,
    NULL AS AlleleFrequency,
    NULL AS ReferenceAllele,
    NULL AS VariantAllele,
    tpn.transcript_display AS Transcript_ID,
    tpn.chromosome_value_display AS Chromosome,
    NULL AS ReferenceGenome,
    'Tempus_riskAllele_variants_3_4' AS TableName,
    NULL AS Exon
FROM MDW.BR.Tempus_riskAllele_variants_3_4 tpn
LEFT JOIN ZZ_Tempus_InputFile_drop b ON b.InputFile = tpn.Filename
WHERE ISNULL(tpn.gene, '') <> '' AND b.InputFile IS NULL

UNION ALL

SELECT DISTINCT tpn.Filename,
    tpn.order_accessionId,
    ISNULL(ISNULL(tpn.gene, tpn.gene3Display), tpn.gene5Display) AS Biomarker,
    'SomaticBiologicallyRelevant' AS RawResult,
    tpn.cVar AS DNAAlteration,
    tpn.pVar AS ProteinAlteration,
    NULL AS ClinicalSignificance,
    tpn.geneDescription AS Interpretation,
    tpn.variantDescription AS VariantType,
    tpn.variantDescription AS VariantDescription,
    tpn.allelicFraction AS AlleleFrequency,
    NULL AS ReferenceAllele,
    NULL AS VariantAllele,
    tpn.transcript_display AS Transcript_ID,
    tpn.chromosome_value_display AS Chromosome,
    NULL AS ReferenceGenome,
    'Tempus_somaticBiologicallyRelevant_3_4' AS TableName,
    CASE
        WHEN CHARINDEX('exon', tpn.variantDescription) > 0
         AND CHARINDEX(')', tpn.variantDescription, CHARINDEX('exon', tpn.variantDescription)) > CHARINDEX('exon', tpn.variantDescription)
        THEN LTRIM(RTRIM(SUBSTRING(
                tpn.variantDescription,
                CHARINDEX('exon', tpn.variantDescription),
                CHARINDEX(')', tpn.variantDescription, CHARINDEX('exon', tpn.variantDescription)) - CHARINDEX('exon', tpn.variantDescription)
        )))
        ELSE NULL
    END AS Exon
FROM MDW.BR.Tempus_somaticBiologicallyRelevant_3_4 tpn
LEFT JOIN ZZ_Tempus_InputFile_drop b ON b.InputFile = tpn.Filename
WHERE (ISNULL(tpn.gene, '') <> '' OR ISNULL(tpn.gene3Display, '') <> '' OR ISNULL(tpn.gene5Display, '') <> '')
  AND b.InputFile IS NULL

UNION ALL

SELECT DISTINCT tpn.Filename,
    tpn.order_accessionId,
    ISNULL(ISNULL(tpn.gene, tpn.gene3Display), tpn.gene5Display) AS Biomarker,
    'SomaticBiologicallyRelevantVariants' AS RawResult,
    tpn.hgvs_c AS DNAAlteration,
    tpn.HGVS_p AS ProteinAlteration,
    NULL AS ClinicalSignificance,
    tpn.geneDescription AS Interpretation,
    tpn.variantDescription AS VariantType,
    tpn.variantDescription AS VariantDescription,
    tpn.allelicFraction AS AlleleFrequency,
    NULL AS ReferenceAllele,
    NULL AS VariantAllele,
    tpn.transcript AS Transcript_ID,
    NULL AS Chromosome,
    NULL AS ReferenceGenome,
    'Tempus_somaticBiologicallyRelevantVariants_3_4' AS TableName,
    CASE
        WHEN CHARINDEX('exon', tpn.variantDescription) > 0
         AND CHARINDEX(')', tpn.variantDescription, CHARINDEX('exon', tpn.variantDescription)) > CHARINDEX('exon', tpn.variantDescription)
        THEN LTRIM(RTRIM(SUBSTRING(
                tpn.variantDescription,
                CHARINDEX('exon', tpn.variantDescription),
                CHARINDEX(')', tpn.variantDescription, CHARINDEX('exon', tpn.variantDescription)) - CHARINDEX('exon', tpn.variantDescription)
        )))
        ELSE NULL
    END AS Exon
FROM MDW.BR.Tempus_somaticBiologicallyRelevantVariants_3_4 tpn
LEFT JOIN ZZ_Tempus_InputFile_drop b ON b.InputFile = tpn.Filename
WHERE (ISNULL(tpn.gene, '') <> '' OR ISNULL(tpn.gene3Display, '') <> '' OR ISNULL(tpn.gene5Display, '') <> '')
  AND b.InputFile IS NULL

UNION ALL

SELECT DISTINCT tpn.Filename,
    tpn.order_accessionId,
    tpn.pertinentNegatives_variants_symbol AS Biomarker,
    'Negative' AS RawResult,
    NULL AS DNAAlteration,
    NULL AS ProteinAlteration,
    'Negative' AS ClinicalSignificance,
    NULL AS Interpretation,
    NULL AS VariantType,
    NULL AS VariantDescription,
    NULL AS AlleleFrequency,
    NULL AS ReferenceAllele,
    NULL AS VariantAllele,
    NULL AS Transcript_ID,
    NULL AS Chromosome,
    NULL AS ReferenceGenome,
    'Tempus_pertinentNegatives_3_4' AS TableName,
    NULL AS Exon
FROM MDW.BR.Tempus_pertinentNegatives_3_4 tpn
LEFT JOIN ZZ_Tempus_InputFile_drop b ON b.InputFile = tpn.Filename
WHERE tpn.pertinentNegatives_variants_symbol IS NOT NULL AND b.InputFile IS NULL

UNION ALL

SELECT DISTINCT tpn.Filename,
    tpn.order_accessionId,
    tpn.gene AS Biomarker,
    'SomaticVariantsOfUnknownSignificance' AS RawResult,
    tpn.HGVS_c AS DNAAlteration,
    ISNULL(tpn.HGVS_p, tpn.HGVS_pFull) AS ProteinAlteration,
    NULL AS ClinicalSignificance,
    tpn.geneDescription AS Interpretation,
    tpn.geneDescription AS VariantType,
    tpn.geneDescription AS VariantDescription,
    tpn.allelicFraction AS AlleleFrequency,
    NULL AS ReferenceAllele,
    NULL AS VariantAllele,
    tpn.transcript AS Transcript_ID,
    NULL AS Chromosome,
    NULL AS ReferenceGenome,
    'Tempus_somaticVariantsOfUnknownSignificance_3_4' AS TableName,
    NULL AS Exon
FROM MDW.BR.Tempus_somaticVariantsOfUnknownSignificance_3_4 tpn
LEFT JOIN ZZ_Tempus_InputFile_drop b ON b.InputFile = tpn.Filename
WHERE ISNULL(tpn.gene, '') <> '' AND b.InputFile IS NULL

UNION ALL

SELECT DISTINCT tpn.Filename,
    tpn.order_accessionId,
    tpn.gene AS Biomarker,
    tpn.clinicalSignificance AS RawResult,
    tpn.cVar AS DNAAlteration,
    tpn.pVar AS ProteinAlteration,
    tpn.clinicalSignificance AS ClinicalSignificance,
    tpn.geneDescription AS Interpretation,
    tpn.geneDescription AS VariantType,
    tpn.geneDescription AS VariantDescription,
    tpn.allelicFraction AS AlleleFrequency,
    NULL AS ReferenceAllele,
    NULL AS VariantAllele,
    tpn.transcript_display AS Transcript_ID,
    tpn.chromosome_value_display AS Chromosome,
    NULL AS ReferenceGenome,
    'Tempus_unknownSignificance_variants_3_4' AS TableName,
    NULL AS Exon
FROM MDW.BR.Tempus_unknownSignificance_variants_3_4 tpn
LEFT JOIN ZZ_Tempus_InputFile_drop b ON b.InputFile = tpn.Filename
WHERE ISNULL(tpn.gene, '') <> '' AND b.InputFile IS NULL

UNION ALL

SELECT DISTINCT o.Filename,
    o.order_accessionId,
    'HRD' AS Biomarker,
    r.interpretation AS RawResult,
    NULL AS DNAAlteration,
    NULL AS ProteinAlteration,
    NULL AS ClinicalSignificance,
    NULL AS Interpretation,
    NULL AS VariantType,
    NULL AS VariantDescription,
    NULL AS AlleleFrequency,
    NULL AS ReferenceAllele,
    NULL AS VariantAllele,
    NULL AS Transcript_ID,
    NULL AS Chromosome,
    NULL AS ReferenceGenome,
    'Tempus_root_3_4' AS TableName,
    NULL AS Exon
FROM MDW.BR.Tempus_Order_3_4 o
LEFT JOIN MDW.BR.Tempus_root_3_4 r ON o.order_accessionId = r.order_accessionId
LEFT JOIN ZZ_Tempus_InputFile_drop b ON b.InputFile = o.Filename
WHERE o.order_test_code LIKE '%HRD%' AND b.InputFile IS NULL

UNION ALL

SELECT DISTINCT tpn.Filename,
    tpn.order_accessionId,
    'MSI' AS Biomarker,
    tpn.microsatelliteInstability_status AS RawResult,
    NULL AS DNAAlteration,
    NULL AS ProteinAlteration,
    NULL AS ClinicalSignificance,
    NULL AS Interpretation,
    NULL AS VariantType,
    NULL AS VariantDescription,
    NULL AS AlleleFrequency,
    NULL AS ReferenceAllele,
    NULL AS VariantAllele,
    NULL AS Transcript_ID,
    NULL AS Chromosome,
    NULL AS ReferenceGenome,
    'Tempus_microsatelliteInstability_3_4' AS TableName,
    NULL AS Exon
FROM MDW.BR.Tempus_microsatelliteInstability_3_4 tpn
LEFT JOIN ZZ_Tempus_InputFile_drop b ON b.InputFile = tpn.Filename
WHERE tpn.microsatelliteInstability_status IS NOT NULL AND b.InputFile IS NULL

UNION ALL

SELECT DISTINCT tpn.Filename,
    tpn.order_accessionId,
    tpn.mmr_protein AS Biomarker,
    tpn.mmr_result AS RawResult,
    NULL AS DNAAlteration,
    NULL AS ProteinAlteration,
    NULL AS ClinicalSignificance,
    NULL AS Interpretation,
    NULL AS VariantType,
    NULL AS VariantDescription,
    NULL AS AlleleFrequency,
    NULL AS ReferenceAllele,
    NULL AS VariantAllele,
    NULL AS Transcript_ID,
    NULL AS Chromosome,
    NULL AS ReferenceGenome,
    'Tempus_ihc_3_4' AS TableName,
    NULL AS Exon
FROM MDW.BR.Tempus_ihc_3_4 tpn
LEFT JOIN ZZ_Tempus_InputFile_drop b ON b.InputFile = tpn.Filename
WHERE ISNULL(tpn.mmr_protein, '') <> '' AND b.InputFile IS NULL

UNION ALL

SELECT DISTINCT tpn.Filename,
    tpn.order_accessionId,
    tpn.mmr_protein AS Biomarker,
    tpn.mmr_interpretation AS RawResult,
    NULL AS DNAAlteration,
    NULL AS ProteinAlteration,
    NULL AS ClinicalSignificance,
    NULL AS Interpretation,
    NULL AS VariantType,
    NULL AS VariantDescription,
    NULL AS AlleleFrequency,
    NULL AS ReferenceAllele,
    NULL AS VariantAllele,
    NULL AS Transcript_ID,
    NULL AS Chromosome,
    NULL AS ReferenceGenome,
    'Tempus_ihc_3_4' AS TableName,
    NULL AS Exon
FROM MDW.BR.Tempus_ihc_3_4 tpn
LEFT JOIN ZZ_Tempus_InputFile_drop b ON b.InputFile = tpn.Filename
WHERE ISNULL(tpn.mmr_protein, '') <> '' AND b.InputFile IS NULL

UNION ALL

SELECT DISTINCT tpn.Filename,
    tpn.order_accessionId,
    'TMB' AS Biomarker,
    CAST(tpn.tumorMutationalBurden AS VARCHAR(50)) AS RawResult,
    NULL AS DNAAlteration,
    NULL AS ProteinAlteration,
    NULL AS ClinicalSignificance,
    NULL AS Interpretation,
    NULL AS VariantType,
    NULL AS VariantDescription,
    NULL AS AlleleFrequency,
    NULL AS ReferenceAllele,
    NULL AS VariantAllele,
    NULL AS Transcript_ID,
    NULL AS Chromosome,
    NULL AS ReferenceGenome,
    'Tempus_tumorMutationalBurden_3_4' AS TableName,
    NULL AS Exon
FROM MDW.BR.Tempus_tumorMutationalBurden_3_4 tpn
LEFT JOIN ZZ_Tempus_InputFile_drop b ON b.InputFile = tpn.Filename
WHERE tpn.tumorMutationalBurden IS NOT NULL AND b.InputFile IS NULL

) a

create clustered index ZZ_Tempus_Biomarker_drop on ZZ_Tempus_Biomarker_drop(order_accessionId)
--select * from ZZ_Tempus_Biomarker_drop

drop table if exists ZZ_Tempus_Order_drop

SELECT DISTINCT 
    'Tempus' AS [ReferenceLab],
    trd.filename AS [InputFile],
    cast(trd.[order_tempusOrderId] as varchar(300))  [AccessionNumber],
    trd.[order_accessionId] AS [AccessionNumber_TXO],
    ter.[report_workflow_reportStatus] AS [ReportType],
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
    try_cast(ter.[report_signoutDate] as datetime) AS [ApproveDate],
    try_cast(ter.[report_signoutDate] as datetime) AS [ReportDate],
    try_cast(ter.[report_signoutDate]   as datetime)  AS [ApproveOrReportDate_txopm],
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
    ter.[report_workflow_details],
    trd.[order_physician] AS [OrderingPhysicianFullName],
    LTRIM(RIGHT(trd.[order_physician], LEN(trd.[order_physician]) - CHARINDEX(' ', trd.[order_physician] + ' '))) AS [OrderingPhysicianLastName],
    LEFT(trd.[order_physician], CHARINDEX(' ', trd.[order_physician] + ' ') - 1) AS [OrderingPhysicianFirstName],
    trd.order_institution AS [LocationName],
    NULL AS [LocationZip],
    NULL AS [Notes_txopm],
    trd.filename AS [Staging_file_name]
	,isnull(ts.[specimen_contentsReceivedLabel],ts.[specimen_sampleCategory]) [SpecimenType_tumor]
	,isnull(tn.[specimen_contentsReceivedLabel],tn.[specimen_sampleCategory]) [SpecimenType_Normal]
	,trd.ingested_at
	into ZZ_Tempus_Order_drop
 FROM 
    MDW.br.Tempus_Order_3_4 trd
left join ZZ_Tempus_InputFile_drop b on b.InputFile=trd.Filename
LEFT JOIN 
    MDW.br.[Tempus_specimens_3_4] ts 
    ON trd.order_accessionId = ts.order_accessionId 
    AND ts.specimen_sampleCategory IN ('cfDNA specimen', 'heme', 'tumor')
	left join MDW.BR.Tempus_report_3_4 ter with (nolock)
	  on trd.order_accessionId=ter.order_accessionId
LEFT JOIN 
    MDW.br.[Tempus_specimens_3_4] tn 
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
	select Distinct cast(b.TestName as varchar(300)), cast(Biomarker as varchar(300))gene from ZZ_Tempus_Biomarker_drop a 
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
      ,trd.[Diagnosis]
      ,''[DiagnosisCode_txopm]
      ,''[Lineage]
      ,''[PrimaryTumorSite]
      ,trd.[PanelName]
      ,trd.[TestName]
      ,trd.GeneName [Biomarker]
      ,hb.Biomarker_HUGO_txopm [Biomarker_HUGO_txopm]
      ,hb.BiomarkerType_txopm [BiomarkerType_txopm]
      ,coalesce(b.RawResult,b.variantDescription,Null) [RawResult]
      ,''[RawResult_txopm]
      ,''[RawResult_Viz_txopm]
      ,b.DNAAlteration [DNAAlteration]
      ,''[DNAAlteration_txopm]
      ,b.ProteinAlteration [ProteinAlteration]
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
      ,[Interpretation] 
      ,b.variantType [VariantType]
      ,''[VariantType_txopm]
      ,b.variantDescription [VariantDescription]
      ,''[VariantDescription_txopm]
      ,''[ReadDepth]
      ,b.[AlleleFrequency]
      ,''[StartPositon_txopm]
      ,''[StopPosition_txopm]
      ,''[ReferenceAllele]
      ,''[VariantAllele]
      ,''[Position]
      ,b.[Exon]
      ,b.Transcript_ID [Transcript_ID]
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
  and trd.GeneName=b.Biomarker and trd.InputFile=b.Filename
   left join Green_Hornet.[dbo].[Biomarker_Hugo_Biomarker_and_Type](Nolock) hb
  on hb.Biomarker=b.Biomarker or hb.Biomarker=trd.GeneName
  left join Green_Hornet.dbo.[Master Data for Ordering Physician with NPI](Nolock) c
  on trd.OrderingPhysicianFullName=c.OrderingPhysicianFullName
  where convert(varchar(8),cast(trd.ingested_at as date),112)= (select max(convert(varchar(8),cast(ingested_at as date),112)) from MDW.Br.Tempus_Order_3_4)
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
	  
