


CREATE proc [BR].[Promote_Prod_Medfusion_Labseq]
as
/*
Modifided By: SOM
Modified Date: 10/16/2025
Modifications: OPtimized Query, Standard Format Implementation,Created Index on Joining Keys,Removed OrderingPhysician_MDWID Mapping to removed redundency.
*/

DECLARE @MaxStagingDate DATE = (
    SELECT MAX(try_cast([Staging_load_date] AS date))
    FROM MDW.SI.Medfusion_Labseq
);

insert into MDW.SI.Medfusion_Labseq
Select distinct 
       'Medfusion_Labseq'[ReferenceLab]
      ,g.FileName [InputFile]
      ,g.order_number [AccessionNumber]
      ,g.order_number[AccessionNumber_TXO]
      ,case when QNS='QNS' then QNS else [Report_type] end as [ReportType]
      ,try_cast(g.date_ordered as date)[OrderDate]   
      ,try_cast(NULL as date) [OrderDate_txopm]
      ,try_cast(case when (specimen_type_mol  like '%Whole%Blood%' or specimen_type_mol  like '%Bone%Marrow%') then date_collected Else NULL end as date)
	   [CollectionDate_normal]
      ,try_cast(case when not(specimen_type_mol  like '%Whole%Blood%' or specimen_type_mol  like '%Bone%Marrow%') then date_collected Else NULL end as date)
       [CollectionDate_tumor]
	  ,try_cast(case when (specimen_type_mol  like '%Whole%Blood%' or specimen_type_mol  like '%Bone%Marrow%') then date_received Else NULL end as date)
	   [ReceiveDate_normal]
	  ,try_cast(case when not(specimen_type_mol  like '%Whole%Blood%' or specimen_type_mol  like '%Bone%Marrow%') then date_received Else NULL end as date)
	  [ReceiveDate_tumor]
      ,try_cast(g.date_requisition_approval as date) [ApproveDate]
      ,try_cast(NULL as date) [ReportDate]
      ,try_cast(g.date_requisition_approval as date)[ApproveOrReportDate_txopm]
      ,NULL [PatientFullName_txopm]
      ,Concat(g.first_name,g.last_name)[PatientFullName]
      ,g.last_name [PatientLastName]
      ,g.first_name [PatientFirstName]
      ,NULL [PatientMiddleName]
      ,g.MRN [MRN]
      ,g.date_of_birth [DOB]
      ,g.gender [Gender]
      ,NULL[CancerType_txopm]
      ,g.parent_disease_type [Diagnosis]
      ,NULL [DiagnosisCode_txopm]
      ,g.patient_diagnosis [Lineage]
      ,NULL [PrimaryTumorSite]
      ,g.panel_name [PanelName]
      ,g.test_name [TestName]
      ,g.biomarker [Biomarker]
      ,Null [Biomarker_HUGO_txopm]
      ,Null [BiomarkerType_txopm]
      ,raw_result [RawResult]   
      ,NULL[RawResult_txopm]
      ,NULL[RawResult_Viz_txopm]
      ,g.gene_alteration_dna [DNAAlteration]
      ,NULL[DNAAlteration_txopm]
      ,g.gene_alteration_protein [ProteinAlteration]
      ,NULL[ProteinAlteration_3LC_txopm]
      ,NULL[ProteinAlteration_1LC_txopm]       
	  ,case when panel_name NOT LIKE '%Germline%' then 'somatic' else 'germline' end as [VariantOrigin]
      ,g.Significance [ClinicalSignificance]  
      ,g.tier [ClinicalTier]
      ,g.LOE [ClinicalTier_LOE]
      ,NULL [ClinicalSignificance_txopm]
      ,NULL [ClinicalTier_txopm]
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
      ,g.display [Interpretation]
      ,NULL [VariantType]
      ,NULL [VariantType_txopm]
      ,NULL [VariantDescription]
      ,NULL [VariantDescription_txopm]
      ,NULL [ReadDepth]
      ,g.VAF [AlleleFrequency]
      ,NULL [StartPositon_txopm]
      ,NULL [StopPosition_txopm]
      ,NULL [ReferenceAllele]
      ,NULL [VariantAllele]
      ,NULL [Position]
      ,NULL [Exon] --revisit
	  ,NULL [TMB_Tumor_Fraction]
      ,NULL [TMB_Change_Per_MB]
      ,NULL [MSI_Protein_Change]
      ,NULL [IHC_PositiveScore]
      ,NULL [IHC_TumorPurportionScore]
      ,NULL [IHC_PercentImmuneCellStaining]
      ,NULL [IHC_PercentTumorCellStaining]
      ,NULL [hrdScore]
      ,NULL [Percentage_Genome_wide_LOH]
      ,NULL [Transcript_ID]
      ,NULL [Protein_ID]
      ,NULL [Chromosome]
      ,'GRCh37/hg19' [ReferenceGenome] 
      ,NULL [Methodology]
      ,NULL [Technology]
      ,NULL [Technology_txopm]
      ,case when specimen_type_mol like  '%Whole%Blood%' then 'Whole Blood'
	       when specimen_type_mol like  '%Bone%Marrow%' then 'Bone Marrow'
	       else NULL end
	   [SpecimenSite_normal]
      ,case when not(specimen_type_mol like  '%Whole%Blood%' or specimen_type_mol  like  '%Bone%Marrow%') then LEFT(
          LEFT(specimen_type_mol, CHARINDEX(';', specimen_type_mol + ';') - 1),
          CHARINDEX(',', LEFT(specimen_type_mol, CHARINDEX(';', specimen_type_mol + ';') - 1) + ',') - 1)
      	  else NULL end
	   [SpecimenSite_tumor]
	   ,NULL [SpecimenSite_normal_TXOPM]
	   ,NULL [SpecimenSite_tumor_TXOPM]
       ,case when specimen_type_mol like  '%EDTA%' then 'EDTA'
	      when specimen_type_mol like  '%NaHep%' then 'NaHep'
	      else NULL end  
	    [SpecimenType_normal]
	   ,case when not(specimen_type_mol like  '%EDTA%' or specimen_type_mol like  '%NaHep%')then LTRIM(SUBSTRING(specimen_type_mol, CHARINDEX(',', specimen_type_mol) + 1, LEN(specimen_type_mol)))
	        else NULL end
       [SpecimenType_tumor]
	   ,NULL SpecimenType_normal_txopm
	   ,NULL SpecimenType_tumor_txopm
      ,NULL[SpecimenID_normal]
      ,NULL[SpecimenID_tumor]
	  ,Null orderingPhysician_MDWID
      ,g.npi [OrderingPhysicianNPI]
      ,NULL [OrderingPhysicianFullName_txopm]
      ,g.ordering_physician [OrderingPhysicianFullName]
      ,NULL [OrderingPhysicianLastName]
      ,NULL [OrderingPhysicianFirstName]
      ,NULL [OrderingPhysicianMiddleName]
	  ,Null ReferringPhysician_MDWID
      ,NULL [ReferringPhysicianNPI]
      ,NULL [ReferringPhysicianFullName_txopm]
      ,NULL [ReferringPhysicianFullName]
      ,NULL [ReferringPhysicianLastName]
      ,NULL [ReferringPhysicianFirstName]
      ,NULL [ReferringPhysicianMiddleName]
      ,NULL [LocationName]  
      ,NULL [LocationZip]   
      ,g.site_code [LocationIKM]  
      ,NULL [BenefitDrugs]
      ,NULL [LackOfBenefitDrugs]
      ,NULL [Notes_txopm]
      ,lower(concat(last_name,',',first_name,'-',convert(varchar(8),try_cast(date_of_birth as date),112))) [PatientKey]
      ,NULL [PatientKeyMiddlename]
      ,NULL [LoadID]
      ,Loaded_date [Staging_load_date]
      ,FileName [Staging_file_name]
      ,NULL [MDW_PatID] 
	  from MDW.BR.Medfusion_Labseq g with (nolock)
	where cast(g.Loaded_date as date)> @MaxStagingDate
	 


--	  CREATE NONCLUSTERED INDEX IX_Medfusion_Labseq_order_number 
--    ON MDW.BR.Medfusion_Labseq(order_number) 
--    INCLUDE (FileName, QNS, Report_type, date_ordered, date_collected, date_received,
--             date_requisition_approval, first_name, last_name, MRN, date_of_birth, gender,
--             parent_disease_type, patient_diagnosis, panel_name, test_name, biomarker,
--             raw_result, gene_alteration_dna, gene_alteration_protein, Significance, tier, LOE,
--             display, VAF, npi, ordering_physician, site_code, Loaded_date, specimen_type_mol);

--CREATE NONCLUSTERED INDEX IX_Medfusion_Labseq_Loaded_date 
--    ON MDW.BR.Medfusion_Labseq(Loaded_date) 
--    INCLUDE (order_number);

--CREATE NONCLUSTERED INDEX IX_Medfusion_Labseq_Biomarker 
--    ON MDW.BR.Medfusion_Labseq(BioMarker) 
--    INCLUDE (order_number);




