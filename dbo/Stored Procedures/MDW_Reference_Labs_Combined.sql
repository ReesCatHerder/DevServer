CREATE proc [dbo].[MDW_Reference_Labs_Combined]
as
drop table if exists MDW.SI.MDW_Reference_Labs_Combined
Select distinct
       ReferenceLab,
       AccessionNumber,
       try_cast(OrderDate as date)OrderDate,
	   try_cast(ReportDate as date)ReportDate,
       MRN,
       Biomarker,
       RawResult,
       DNAAlteration,
       ProteinAlteration,
       ClinicalSignificance,
       VariantType,
       VariantDescription,
       Methodology,
       Technology,
       PatientKey,
	   Staging_file_name,
	   Staging_load_date
into MDW.SI.MDW_Reference_Labs_Combined
from 
(SELECT  
       [ReferenceLab],
       [AccessionNumber],
       try_cast(OrderDate as date)OrderDate,
	   try_cast(ReportDate as date)ReportDate,
       [MRN],
       [Biomarker],
       [RawResult],
	   DNAAlteration,
	   ProteinAlteration,
       [ClinicalSignificance],
       [VariantType],
       [VariantDescription],
       [Methodology],
       [Technology],
       [PatientKey],
	   Staging_file_name,
	   Staging_load_date
FROM   [MDW].[SI].[MDW_Std_Caris]

union all

SELECT  
       [ReferenceLab],
       [AccessionNumber],
       try_cast(OrderDate as date)OrderDate,
	   try_cast(ReportDate as date)ReportDate,
       [MRN],
       [Biomarker],
       [RawResult],
	   DNAAlteration,
	   ProteinAlteration,
       [ClinicalSignificance],
       [VariantType],
       [VariantDescription],
       [Methodology],
       [Technology],
       [PatientKey],
	   Staging_file_name,
	   Staging_load_date
FROM   [MDW].[SI].MDW_Std_CarisLiquid

union all

SELECT  
       [ReferenceLab],
       [AccessionNumber],
       try_cast(OrderDate as date)OrderDate,
	   try_cast(ReportDate as date)ReportDate,
       [MRN],
       [Biomarker],
       [RawResult],
	   DNAAlteration,
	   ProteinAlteration,
       [ClinicalSignificance],
       [VariantType],
       [VariantDescription],
       [Methodology],
       [Technology],
       [PatientKey],
	   Staging_file_name,
	   Staging_load_date
FROM   [MDW].[SI].MDW_Std_CVP

union all

SELECT  
       [ReferenceLab],
       [AccessionNumber],
       try_cast(OrderDate as date)OrderDate,
	   try_cast(ReportDate as date)ReportDate,
       [MRN],
       [Biomarker],
       [RawResult],
	   DNAAlteration,
	   ProteinAlteration,
       [ClinicalSignificance],
       [VariantType],
       [VariantDescription],
       [Methodology],
       [Technology],
       [PatientKey],
	   Staging_file_name,
	   Staging_load_date
FROM   [MDW].[SI].MDW_Std_Foundation 

union all

SELECT  
       [ReferenceLab],
       [AccessionNumber],
       try_cast(OrderDate as date)OrderDate,
	   try_cast(ReportDate as date)ReportDate,
       [MRN],
       [Biomarker],
       [RawResult],
	   DNAAlteration,
	   ProteinAlteration,
       [ClinicalSignificance],
       [VariantType],
       [VariantDescription],
       [Methodology],
       [Technology],
       [PatientKey],
	   Staging_file_name,
	   Staging_load_date
FROM   [MDW].[SI].MDW_Std_GreatDB

union all

SELECT  
       [ReferenceLab],
       [AccessionNumber],
       try_cast(OrderDate as date)OrderDate,
	   try_cast(ReportDate as date)ReportDate,
       [MRN],
       [Biomarker],
       [RawResult],
	   DNAAlteration,
	   ProteinAlteration,
       [ClinicalSignificance],
       [VariantType],
       [VariantDescription],
       [Methodology],
       [Technology],
       [PatientKey],
	   Staging_file_name,
	   Staging_load_date
FROM   [MDW].[SI].MDW_Std_Guardant

union all

SELECT  
       [ReferenceLab],
       [AccessionNumber],
       try_cast(OrderDate as date)OrderDate,
	   try_cast(ReportDate as date)ReportDate,
       [MRN],
       [Biomarker],
       [RawResult],
	   DNAAlteration,
	   ProteinAlteration,
       [ClinicalSignificance],
       [VariantType],
       [VariantDescription],
       [Methodology],
       [Technology],
       [PatientKey],
	   Staging_file_name,
	   Staging_load_date
FROM   [MDW].[SI].MDW_Std_IKM

union all

SELECT  
       [ReferenceLab],
       [AccessionNumber],
       try_cast(OrderDate as date)OrderDate,
	   try_cast(ReportDate as date)ReportDate,
       [MRN],
       [Biomarker],
       [RawResult],
	   DNAAlteration,
	   ProteinAlteration,
       [ClinicalSignificance],
       [VariantType],
       [VariantDescription],
       [Methodology],
       [Technology],
       [PatientKey],
	   Staging_file_name,
	   Staging_load_date
FROM   [MDW].[SI].MDW_Std_Medfusion_Labseq

union all

SELECT  
       [ReferenceLab],
       [AccessionNumber],
       try_cast(OrderDate as date)OrderDate,
	   try_cast(ReportDate as date)ReportDate,
       [MRN],
       [Biomarker],
       [RawResult],
	   DNAAlteration,
	   ProteinAlteration,
       [ClinicalSignificance],
       [VariantType],
       [VariantDescription],
       [Methodology],
       [Technology],
       [PatientKey],
	   Staging_file_name,
	   Staging_load_date
FROM   [MDW].[SI].MDW_Std_Neogenomics

union all

SELECT  
       [ReferenceLab],
       [AccessionNumber],
       try_cast(OrderDate as date)OrderDate,
	   try_cast(ReportDate as date)ReportDate,
       [MRN],
       [Biomarker],
       [RawResult],
	   DNAAlteration,
	   ProteinAlteration,
       [ClinicalSignificance],
       [VariantType],
       [VariantDescription],
       [Methodology],
       [Technology],
       [PatientKey],
	   Staging_file_name,
	   Staging_load_date
FROM   [MDW].[SI].MDW_Std_Tempus)a


