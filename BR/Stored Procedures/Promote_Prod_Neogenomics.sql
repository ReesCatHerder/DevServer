

CREATE proc [BR].[Promote_Prod_Neogenomics]
as
/*
Modified by: Rees
Modified Date: 10/9/2025
Modifications: added UCLs for ClinSig, RawResult, VariantType and Desc, SpecimenSite and Type, Prov - ord and ref

Modified by: Rees
Modified Date: 10/14/2025
Modifications: Updated Keys, filled in gaps

Modifided By: SOM
Modified Date: 10/16/2025
Modifications: OPtimized Query, Standard Format Implementation,Created Index on Joining Keys,Removed OrderingPhysician_MDWID Mapping to removed redundency,
Removed all lookup tables references except the HUgo.
*/
DECLARE @MaxStagingDate DATE = (
    SELECT MAX(CAST([Staging_load_date] AS date))
    FROM MDW.SI.Neogenomics
);


--drop table if exists MDW.SI.MDW_Std_Neogenomics

insert into MDW.SI.Neogenomics
Select distinct 
       'Neogenomics'[ReferenceLab]
      ,g.FileName [InputFile]
      ,g.AccessionNumber [AccessionNumber]
      ,g.AccessionNumber [AccessionNumber_TXO]
      ,ReportVersionType [ReportType]
      ,Try_Cast(OrderDate as date) [OrderDate]   --revist
      ,Try_Cast(OrderDate as date) [OrderDate_txopm]
      ,cast(case when not(SpecimenSite  like '%Tissue%' or SpecimenSite  like '%Bone%marrow%' or SpecimenSite  like '%Other%') then Try_cast(CollectionDate as date) Else NULL end as date)
	   [CollectionDate_normal]
      ,cast(case when (SpecimenSite  like '%Tissue%' or SpecimenSite  like '%Bone%marrow%' or SpecimenSite  like '%Other%') then Try_cast(CollectionDate as date) Else NULL end as date)
       [CollectionDate_tumor]
	  ,cast(case when not(SpecimenSite  like '%Tissue%' or SpecimenSite  like '%Bone%marrow%' or SpecimenSite  like '%Other%') then Try_cast(ReceiveDate as date) Else NULL end as date)
	   [ReceiveDate_normal]
	  ,cast(case when (SpecimenSite  like '%Tissue%' or SpecimenSite  like '%Bone%marrow%' or SpecimenSite  like '%Other%') then Try_cast(ReceiveDate as date) Else NULL end as date)
	  [ReceiveDate_tumor]
      ,Try_Cast(approveDate as date) [ApproveDate]
      ,Try_cast(ReportDate as date) [ReportDate]
      ,cast(case when Try_cast(approvedate as date)>Try_cast(reportdate as date) then Try_cast(approvedate as date) else Try_cast(reportdate as date) end as date) as [ApproveOrReportDate_txopm]
      ,upper(patientFullName) [PatientFullName_txopm]
      ,PatientFullName [PatientFullName]
      ,g.PatientLastName [PatientLastName]
      ,g.PatientFirstName [PatientFirstName]
      ,PatientMiddleName [PatientMiddleName]
      ,g.MRN [MRN]
      ,Try_cast(g.DOB as date) [DOB]
      ,g.Gender [Gender]
      ,NULL[CancerType_txopm]
      ,g.Diagnosis [Diagnosis]
      ,NULL [DiagnosisCode_txopm]
      ,g.Lineage [Lineage]
      ,PrimaryTumorSite [PrimaryTumorSite]
      ,g.PanelName [PanelName]
      ,TestName [TestName]
      ,g.BioMarker [Biomarker]
      ,Null [Biomarker_HUGO_txopm]
      ,Null [BiomarkerType_txopm]
      ,g.RawResult [RawResult]    --Revisit
      --,urr.[RawResult_txopm]
      --,urr.[RawResult_Viz_txopm]
	  ,NULL RawResult_txopm
	  ,NULL RawResult_Viz_txopm
      ,DNAAlteration [DNAAlteration]
      ,NULL[DNAAlteration_txopm]
      ,ProteinAlteration [ProteinAlteration]
      ,NULL[ProteinAlteration_3LC_txopm]
      ,NULL[ProteinAlteration_1LC_txopm]
      ,NULL [VariantOrigin]
      ,g.ClinicalSignificance [ClinicalSignificance]  
      ,ClinicalRelevance_Tier [ClinicalTier]
      ,NULL[ClinicalTier_LOE]
      --,ucs.ClinicalSignificance_txopm [ClinicalSignificance_txopm]
	  ,Null [ClinicalSignificance_txopm]
      ,NULL [ClinicalTier_txopm]
	  ,Interpretation [Interpretation]
      ,g.VariantType [VariantType]
      --,uV.VariantType_txopm [VariantType_txopm]
	  ,NULL [VariantType_txopm]
      ,g.VariantDescription [VariantDescription]
      --,uvd.[VariantDescription_Txopm]
	  ,NULL VariantDescription_Txopm
      ,ReadDepth [ReadDepth]
      ,AlleleFrequency [AlleleFrequency]
      ,NULL [StartPositon_txopm]
      ,NULL [StopPosition_txopm]
      ,NULL [ReferenceAllele]
      ,VariantAllele [VariantAllele]
      ,g.Position [Position]
      ,Exon [Exon]
	  ,case when g.AdditionalTestResult_1_Measure='Tumor Proprtion Value' then AdditionalTestResult_1_Value Else NULL 
	  end [TMB_Tumor_Fraction]
      ,AdditionalTestResult_1_Measure [TMB_Change_Per_MB]
      ,NULL [MSI_Protein_Change]
      ,NULL [IHC_PositiveScore]
      ,NULL [IHC_TumorPurportionScore]
      ,NULL [IHC_PercentImmuneCellStaining]
      ,NULL [IHC_PercentTumorCellStaining]
      ,AdditionalTestResult_1_Measure [AdditionalTestResult_1_Measure]
      ,AdditionalTestResult_1_Value [AdditionalTestResult_1_Value]                  
      ,AdditionalTestResult_2_Measure [AdditionalTestResult_2_Measure]                  
      ,AdditionalTestResult_2_Value [AdditionalTestResult_2_Value]                 
      ,AdditionalTestResult_3_Measure [AdditionalTestResult_3_Measure]                   
      ,AdditionalTestResult_3_Value [AdditionalTestResult_3_Value]                  
      ,AdditionalTestResult_4_Measure [AdditionalTestResult_4_Measure]
      ,AdditionalTestResult_4_Value [AdditionalTestResult_4_Value]                  
      ,NULL [AdditionalTestResult_5_Measure]                 
      ,NULL [AdditionalTestResult_5_Value]                  
      ,NULL [AdditionalTestResult_6_Measure]                
      ,NULL [AdditionalTestResult_6_Value]               
      ,NULL [AdditionalTestResult_7_Measure]                
      ,NULL [AdditionalTestResult_7_Value]                  
      --,NULL [hrdScore]
      --,NULL [Percentage_Genome_wide_LOH]
      ,Transcript_ID [Transcript_ID]
      ,Protein_ID [Protein_ID]
      ,Chromosome [Chromosome]
      ,ReferenceGenome [ReferenceGenome]
      ,Methodology [Methodology]
      ,Technology [Technology]
      ,Technology [Technology_txopm]
      , case when not( SpecimenSite like '%Tissue%' or SpecimenSite  like '%Bone%marrow%' or SpecimenSite  like '%Other%') then SpecimenSite Else NULL end [SpecimenSite_normal]
      ,case when( SpecimenSite like '%Tissue%' or SpecimenSite  like '%Bone%marrow%' or SpecimenSite  like '%Other%') then SpecimenSite Else NULL end [SpecimenSite_tumor]
		--,case when not( SpecimenSite like '%Tissue%' or SpecimenSite  like '%Bone%marrow%' or SpecimenSite  like '%Other%') then uS.SpecimenSite_Txopm Else NULL end [SpecimenSite_normal_TXOPM]
		--,case when ( SpecimenSite like '%Tissue%' or SpecimenSite  like '%Bone%marrow%' or SpecimenSite  like '%Other%') then uSt.SpecimenSite_Txopm Else NULL end [SpecimenSite_tumor_TXOPM]
		,NULL [SpecimenSite_normal_TXOPM]
		,NULL [SpecimenSite_tumor_TXOPM]
      , case when not( SpecimenSite like '%Tissue%' or SpecimenSite  like '%Bone%marrow%' or SpecimenSite  like '%Other%') then SpecimenType Else NULL end  [SpecimenType_normal]
      , case when ( SpecimenSite like '%Tissue%' or SpecimenSite  like '%Bone%marrow%' or SpecimenSite  like '%Other%') then SpecimenType Else NULL end   [SpecimenType_tumor]
      --, case when not( SpecimenSite like '%Tissue%' or SpecimenSite  like '%Bone%marrow%' or SpecimenSite  like '%Other%') then us.SpecimenType_txopm  Else NULL end  [SpecimenType_normal_txopm]
      --, case when ( SpecimenSite like '%Tissue%' or SpecimenSite  like '%Bone%marrow%' or SpecimenSite  like '%Other%') then ust.SpecimenType_Tumor Else NULL end   [SpecimenType_tumor_txopm]
	  ,NULL [SpecimenType_normal_txopm]
	  ,NULL [SpecimenType_tumor_txopm]
	  , case when not( SpecimenSite like '%Tissue%' or SpecimenSite  like '%Bone%marrow%' or SpecimenSite  like '%Other%') then SpecimenID Else NULL end [SpecimenID_normal]
      , case when ( SpecimenSite like '%Tissue%' or SpecimenSite  like '%Bone%marrow%' or SpecimenSite  like '%Other%') then SpecimenID Else NULL end [SpecimenID_tumor]
      --upp.ProvID as 
	  ,Null orderingphysician_MDWID
	  --,upp.NPI [OrderingPhysicianNPI]
   --   ,uPP.FullName [OrderingPhysicianFullName_txopm]
   ,NULL OrderingPhysicianNPI
   ,NULL OrderingPhysicianFullName_txopm
      ,OrderingPhysicianFullName [OrderingPhysicianFullName]
      ,OrderingPhysicianLastName [OrderingPhysicianLastName]
      ,OrderingPhysicianFirstName [OrderingPhysicianFirstName]
      ,NULL [OrderingPhysicianMiddleName]
	  --,urp.ProvID as referringPhysician_MDWID
	  ,NULL referringPhysician_MDWID
      --,URP.NPI [ReferringPhysicianNPI]
	  ,NULL [ReferringPhysicianNPI]
      --,URP.FullName [ReferringPhysicianFullName_txopm]
	  ,NULL [ReferringPhysicianFullName_txopm]
      ,ReferringPhysicianFullName [ReferringPhysicianFullName]
      ,ReferringPhysicianLastName [ReferringPhysicianLastName]
      ,ReferringPhysicianFirstName [ReferringPhysicianFirstName]
      ,NULL [ReferringPhysicianMiddleName]
      --,uL.LocationName [LocationName]
      --,uL.LocationZip [LocationZip]
      --,uL.LocID [LocationIKM]
	  ,NULL LocationName
	  ,NULL LocationZip
	  ,NULL LocationIKM
      ,BenefitDrugs [BenefitDrugs]
      ,LackOfBenefitDrugs [LackOfBenefitDrugs]
      ,NULL [Notes_txopm]
	  ,NULL MDW_PatID
      ,lower(concat(PatientLastName,',',PatientFirstName,'-',convert(varchar(8),cast(DOB as date),112))) [PatientKey]
      ,NULL [PatientKeyMiddlename]
      ,NULL [LoadID]
      ,Loaded_date [Staging_load_date]
      ,FileName [Staging_file_name] 
	  from MDW.BR.Neogenomics_CSV g with (nolock)
	
where Cast(g.Loaded_date as date)>@MaxStagingDate



--CREATE INDEX IX_Neogenomics_CSV_SpecimenSite 
--    ON MDW.BR.Neogenomics_CSV(SpecimenSite) INCLUDE (Loaded_date);

--CREATE INDEX IX_ucl_Specimen_SpecimenSite 
--    ON si.ucl_Specimen(SpecimenSite_Txopm, RefLab);


	  
	  
