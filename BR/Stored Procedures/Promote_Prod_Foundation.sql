

CREATE proc [BR].[Promote_Prod_Foundation]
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

-- Pre-calculate max staging load date once
DECLARE @MaxStagingDate DATE = (
    SELECT MAX(CAST([Staging_load_date] AS date))
    FROM MDW.SI.Foundation
);

Drop table if exists #od
Select distinct TRF,max(ReceivedDate)ReceivedDate into #od from MDW.BR.Foundation_XML
group by TRF

--drop table if exists MDW.SI.Foundation
insert into MDW.SI.Foundation

Select distinct 
       'Foundation'[ReferenceLab]
      ,g.FileName [InputFile]
      ,g.TRF [AccessionNumber]
      ,g.TRF [AccessionNumber_TXO]
      ,NULL [ReportType]
      ,try_cast(od.ReceivedDate as date) [OrderDate]   --revisit missing order date/Cross check with python script or max(ReceivedDate)
      ,try_cast(od.ReceivedDate as date) [OrderDate_txopm]
      ,try_cast(case when (SpecimenSite='Blood' or SpecimenSite is null)then g.CollectionDate else NUll end as date) [CollectionDate_normal]
      ,try_cast(case when SpecimenSite<>'Blood' then g.CollectionDate else NUll end as date)[CollectionDate_tumor]
      ,try_cast(case when (SpecimenSite='Blood' or SpecimenSite is null)then g.ReceivedDate else NUll end as date)[ReceiveDate_normal]
      ,try_cast(case when SpecimenSite<>'Blood'then g.ReceivedDate else NUll end as date)[ReceiveDate_tumor]
      ,try_cast(g.ServerTime as date) [ApproveDate]
      ,try_cast(g.ServerTime as date) [ReportDate]
      ,try_cast(g.serverTime as date) [ApproveOrReportDate_txopm]
      ,UPPER(g.LastName+', '+g.FirstName) [PatientFullName_txopm]
      ,Concat(g.FirstName,g.LastName)[PatientFullName]
      ,g.LastName [PatientLastName]
      ,g.FirstName [PatientFirstName]
      ,NULL [PatientMiddleName]
      ,g.MRN [MRN]
      ,g.DOB [DOB]
      ,g.Gender [Gender]
      ,NULL[CancerType_txopm]
      ,g.SubmittedDiagnosis [Diagnosis]
      ,NULL [DiagnosisCode_txopm]
      ,g.PathologyDiagnosis [Lineage]
      ,NULL[PrimaryTumorSite]
      ,g.TestType [PanelName]
      ,NULL [TestName]
      ,g.Gene [Biomarker]
      ,NULL  [Biomarker_HUGO_txopm]
      ,NULL  [BiomarkerType_txopm]
      ,VariantName [RawResult]    
      ,NULL [RawResult_txopm]
      ,NULL  [RawResult_viz_txopm]
      ,NULL [DNAAlteration]
      ,NULL[DNAAlteration_txopm]
      ,NULL [ProteinAlteration]
      ,NULL[ProteinAlteration_3LC_txopm]
      ,NULL[ProteinAlteration_1LC_txopm]
      ,NULL [VariantOrigin]
      ,case when IsVUS='True' then 'VUS' else NULL end [ClinicalSignificance] 
      ,NULL[ClinicalTier]
      ,NULL[ClinicalTier_LOE]
      ,NULL  [ClinicalSignificance_txopm]
      ,NULL [ClinicalTier_txopm]
	  ,Interpretation [Interpretation]
      ,FunctionalEffect [VariantType]
      ,NULL  [VariantType_txopm]
      ,VariantName [VariantDescription]
      ,NULL  [VariantDescription_Txopm]
      ,Depth [ReadDepth]
      ,AlleleFraction [AlleleFrequency]
      ,NULL [StartPositon_txopm]
      ,NULL [StopPosition_txopm]
      ,NULL [ReferenceAllele]
      ,NULL [VariantAllele]
      ,g.Position [Position]
      ,NumberOfExons [Exon]
      ,NULL [TMB_Tumor_Fraction]
      ,NULL [TMB_Change_Per_MB]
      ,NULL [MSI_Protein_Change]
      ,NULL [IHC_PositiveScore]
      ,NULL [IHC_TumorPurportionScore]
      ,NULL [IHC_PercentImmuneCellStaining]
      ,NULL [IHC_PercentTumorCellStaining]
      ,NULL [AdditionalTestResult_1_Measure]
      ,NULL [AdditionalTestResult_1_Value]                   
      ,NULL [AdditionalTestResult_2_Measure]                  
      ,NULL [AdditionalTestResult_2_Value]                   
      ,NULL [AdditionalTestResult_3_Measure]                  
      ,NULL [AdditionalTestResult_3_Value]                  
      ,NULL [AdditionalTestResult_4_Measure]
      ,NULL [AdditionalTestResult_4_Value]                  
      ,NULL [AdditionalTestResult_5_Measure]                   
      ,NULL [AdditionalTestResult_5_Value]                  
      ,NULL [AdditionalTestResult_6_Measure]                  
      ,NULL [AdditionalTestResult_6_Value]                  
      ,NULL [AdditionalTestResult_7_Measure]                
      ,NULL [AdditionalTestResult_7_Value]                  
      --,NULL [hrdScore]
      --,NULL [Percentage_Genome_wide_LOH]
      ,Transcript [Transcript_ID]
      ,NULL [Protein_ID]
      ,NULL [Chromosome]
      ,NULL [ReferenceGenome]
      ,NULL [Methodology]
      ,NULL [Technology]
      ,NULL [Technology_txopm]
      , case when  SpecimenSite='Blood' then SpecimenSite else Null end [SpecimenSite_normal]
      , case when  SpecimenSite<>'Blood' then SpecimenSite else Null end [SpecimenSite_tumor]
	  ,NULL  [SpecimenSite_normal_TXOPM]
      ,NULL   [SpecimenSite_tumor_TXOPM]
      , case when  SpecimenSite='Blood' then 'Blood Specimen' else Null end[SpecimenType_normal]
      , case when  SpecimenSite<>'Blood' then 'Tissue Biopsy Paraffin Blocks' else Null end [SpecimenType_tumor]
	  ,NULL  [SpecimenType_normal_TXOPM]
      ,NULL  [SpecimenType_tumor_TXOPM]
      , case when  SpecimenSite='Blood' then BlockId else Null end [SpecimenID_normal]
      , case when  SpecimenSite<>'Blood' then BlockId else Null end [SpecimenID_tumor]
	  ,--upr.ProvID 
	  NULL orderingPhysician_MDWID
      ,NULL  [OrderingPhysicianNPI]
      ,NULL  [OrderingPhysicianFullName_txopm]
      ,OrderingMD [OrderingPhysicianFullName]
      ,NULL [OrderingPhysicianLastName]
      ,NULL [OrderingPhysicianFirstName]
      ,NULL [OrderingPhysicianMiddleName]
	  ,NULL ReferringPhysician_MDWID
      ,NULL  [ReferringPhysicianNPI]
      ,NULL  [ReferringPhysicianFullName_txopm]
      ,NULL[ReferringPhysicianFullName]
      ,NULL[ReferringPhysicianLastName]
      ,NULL[ReferringPhysicianFirstName]
      ,NULL[ReferringPhysicianMiddleName]
      ,NULL  [LocationName]
      ,NULL  [LocationZip]
      ,NULL [LocationIKM]
      ,Therapies [BenefitDrugs]
      ,NULL [LackOfBenefitDrugs]
      ,ClinicalTrialNote [Notes_txopm]
      ,NULL[MDW_PatID]
      ,lower(concat(g.LastName,',',g.FirstName,'-',convert(varchar(8),cast(DOB as date),112)))[PatientKey] 
      ,NULL [PatientKeyMiddlename]
      ,NULL [LoadID]
      ,try_cast(LoadDate as date) [Staging_load_date]
      ,FilePath [Staging_file_name] 
	  from MDW.BR.Foundation_XML g with (nolock)
	  left join #od od with (nolock) on od.TRF=g.TRF
where CAST(g.loaddate AS date) > @MaxStagingDate


--CREATE NONCLUSTERED INDEX IX_Foundation_XML_LoadDate 
--    ON MDW.si.Foundation_XML(loaddate) 
--    INCLUDE (TRF, Gene, VariantName, SpecimenSite, NPI, MedicalFacilityName);

--CREATE NONCLUSTERED INDEX IX_Foundation_XML_Gene 
--    ON MDW.si.Foundation_XML(Gene) 
--    INCLUDE (TRF, VariantName);

--CREATE NONCLUSTERED INDEX IX_Foundation_XML_SpecimenSite 
--    ON MDW.si.Foundation_XML(SpecimenSite) 
--    INCLUDE (BlockId);




--CREATE NONCLUSTERED INDEX IX_ucl_location_Foundation 
--    ON si.ucl_location(LocationName, RefLab) 
--    INCLUDE (LocationZip, LocID);

--CREATE NONCLUSTERED INDEX IX_ucl_Provider_NPI_Foundation 
--    ON si.ucl_Provider(NPI, RefLab) 
--    INCLUDE (ProvID, FullName);

--CREATE NONCLUSTERED INDEX IX_ucl_Specimen_Foundation 
--    ON si.ucl_Specimen(SpecimenSite_Normal, Reflab) 
--    INCLUDE (SpecimenSite_Txopm, SpecimenType_txopm);

--CREATE NONCLUSTERED INDEX IX_ucl_Specimen_Tumor_Foundation 
--    ON si.ucl_Specimen(specimenSite_tumor, Reflab) 
--    INCLUDE (SpecimenSite_Txopm, SpecimenType_txopm);

--CREATE NONCLUSTERED INDEX IX_ucl_Variant_Foundation 
--    ON si.ucl_Variant(VariantType, RefLab) 
--    INCLUDE (VariantType_txopm);

--CREATE NONCLUSTERED INDEX IX_ucl_Variant_Desc_Foundation 
--    ON si.ucl_Variant(VariantDescription, RefLab) 
--    INCLUDE (VariantDescription_Txopm);

	  
