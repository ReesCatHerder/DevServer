/****** Script for SelectTopNRows command from SSMS  ******/
CREATE proc [dbo].[Proc_Tempus_Standard_Schema_2_0_V1] as



 DROP TABLE IF EXISTS #Biomarker;

SELECT a.*
INTO #Biomarker
FROM (
    SELECT DISTINCT 
        tsb.Filename,
        tsb.order_accessionId,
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
    FROM MDW.BR.[Tempus_somaticBiologicallyRelevantVariants_2_0] tsb

    UNION ALL

    SELECT DISTINCT 
        tla.Filename,
        tla.order_accessionId,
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
    FROM MDW.BR.[Tempus_lowCoverageAmplicons_2_0] tla

    UNION ALL

    SELECT DISTINCT 
        tpn.Filename,
        tpn.order_accessionId,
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
    FROM MDW.BR.[Tempus_pertinentNegativeGenes_2_0] tpn

    UNION ALL

    SELECT DISTINCT 
        tsp.Filename,
        tsp.order_accessionId,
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
    FROM MDW.BR.[Tempus_somaticPotentiallyActionableCopyNumberVariants_2_0] tsp

    UNION ALL

    SELECT DISTINCT 
        tspa.Filename,
        tspa.order_accessionId,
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
    FROM MDW.BR.[Tempus_somaticPotentiallyActionableMutations_2_0] tspa

    UNION ALL

    SELECT DISTINCT 
        tsv.Filename,
        tsv.order_accessionId,
        tsv.gene,
        tsv.geneDescription,
        tsv.[HGVS.p],
        tsv.[HGVS.c],
        tsv.transcript,
        tsv.variantDescription,
        tsv.variantType,
        tsv.allelicFraction,
        '' AS therapy,
        '' AS tissue,
        '' AS referenceGenome,
        'variant of uncertain significance' AS ClinicalSignificance,
        'detected' AS RawResult
    FROM MDW.BR.[Tempus_somaticVariantsOfUnknownSignificance_2_0] tsv

    UNION ALL

    SELECT DISTINCT 
        fv.Filename,
        fv.order_accessionId,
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
    FROM MDW.BR.Tempus_fusionVariants_2_0 fv

    UNION ALL

    SELECT DISTINCT 
        ir.Filename,
        ir.order_accessionId,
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
    FROM MDW.BR.[Tempus_inheritedRelevantVariants_2_0] ir

    UNION ALL

    SELECT DISTINCT 
        ii.Filename,
        ii.order_accessionId,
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
    FROM MDW.BR.Tempus_inheritedIncidentalFindings_2_0 ii	
) a
where not(len(a.gene)=0 and a.gene is null or a.gene='NULL')
;


insert into [Reflab_Staging].[dbo].[Tempus]
SELECT distinct trd.[lab_name] [ReferenceLab]
      ,trd.filename [InputFile]
      ,trd.[order_tempusOrderId] [AccessionNumber]
      ,trd.[order_accessionId] [AccessionNumber_TXO]
      ,trd.[report_workflow_reportStatus] [ReportType]
      ,ts.[specimen_receiptDate] [OrderDate]
      ,FORMAT(cast(convert(date,replace(try_cast(ts.[specimen_receiptDate] as date),',','/')) as date), 'd', 'en-us') [OrderDate_txopm]
      ,''[CollectionDate_normal]
      ,ts.[specimen_collectionDate] [CollectionDate_tumor]
      ,''[ReceiveDate_normal]
      ,ts.[specimen_receiptDate] [ReceiveDate_tumor]
      ,trd.[report_signoutDate][ApproveDate]
      ,trd.[report_signoutDate][ReportDate]
      ,trd.[report_signoutDate][ApproveOrReportDate_txopm]
      ,''[PatientFullName_txopm]
      ,Concat(trd.[patient_lastName],trd.[patient_firstName]) [PatientFullName]
      ,trd.[patient_lastName] [PatientLastName]
      ,trd.[patient_firstName][PatientFirstName]
      ,''[PatientMiddleName]
      ,trd.[patient_emrId] [MRN]
      ,trd.[patient_dateOfBirth] [DOB]
      ,trd.[patient_sex] [Gender]
      ,''[CancerType_txopm]
      ,trd.[patient_diagnosis] [Diagnosis]
      ,''[DiagnosisCode_txopm]
      ,b.tissue [Lineage]
      ,''[PrimaryTumorSite]
      ,trd.[order_test_description][PanelName]
      ,trd.[order_test_code] [TestName]
      ,b.gene [Biomarker]
      ,hb.Biomarker_HUGO_txopm [Biomarker_HUGO_txopm]
      ,hb.BiomarkerType_txopm [BiomarkerType_txopm]
      ,isnull(b.RawResult,b.variantDescription) [RawResult]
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
      ,''[SpecimenSite_normal]
      ,ts.specimen_sampleSite [SpecimenSite_tumor]
      ,''[SpecimenType_normal]
      ,isnull(ts.[specimen_contentsReceivedLabel],ts.[specimen_sampleCategory]) [SpecimenType_tumor]
      ,''[SpecimenID_normal]
      ,''[SpecimenID_tumor]
      ,c.OrderingPhysicianNPI [OrderingPhysicianNPI]
      ,''[OrderingPhysicianFullName_txopm]
      ,trd.[order_physician] [OrderingPhysicianFullName]
      ,LTRIM(RIGHT(trd.[order_physician],LEN(trd.[order_physician]) - CHARINDEX(' ', trd.[order_physician] + ' ')))[OrderingPhysicianLastName]
      ,LEFT(trd.[order_physician], CHARINDEX(' ', trd.[order_physician] + ' ') - 1) [OrderingPhysicianFirstName]
      ,''[OrderingPhysicianMiddleName]
      ,''[ReferringPhysicianNPI]
      ,''[ReferringPhysicianFullName_txopm]
      ,''[ReferringPhysicianFullName]
      ,''[ReferringPhysicianLastName]
      ,''[ReferringPhysicianFirstName]
      ,''[ReferringPhysicianMiddleName]
      ,trd.[lab_streetAddress] [LocationName]
      ,trd.[lab_zip] [LocationZip]
      ,''[LocationIKM]
      ,''[BenefitDrugs]
      ,''[LackOfBenefitDrugs]
      ,trd.[report_notes] [Notes_txopm]
      ,''[PatientKey]
      ,''[PatientKeywMiddlename]
      ,''[LoadID]
      ,'20250424' [Staging_load_date]
      ,trd.filename[Staging_file_name]
  FROM MDW.BR.[Tempus_Orders_2_0] trd
  left join #Biomarker b
  on trd.order_accessionId=b.order_accessionId
  left join MDW.BR.[Tempus_specimens_2_0] ts
  on trd.order_accessionId=ts.order_accessionId
  left join Green_Hornet.[dbo].[Biomarker_Hugo_Biomarker_and_Type](Nolock) hb
  on hb.Biomarker=b.gene
  left join Green_Hornet.dbo.[Master Data for Ordering Physician with NPI](Nolock) c
  on trd.[order_physician]=c.OrderingPhysicianFullName


  

