
/*-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
Modified By: Rees
Modified Date: 10/8/2025
Modifications:Removed Top 0.  Added links to RawResult and ClinSig lookups, Location
Updated links to Hugo table, UCL_Provider

Modified By: Rees
Modified Date: 10/12/2025
Modifications: Updated to new format, add'l fields.

-- =============================================*/
CREATE PROCEDURE [BR].[Promote_Prod_Caris]

AS
BEGIN

Truncate Table mdw.si.mdw_Std_Caris

SET IDENTITY_INSERT mdw.si.Caris_daily ON;
insert into mdw.si.Caris_daily
	([ID]
      ,[Location Name]
      ,[Master Location Id]
      ,[Location Address]
      ,[Location Billing City]
      ,[Location Billing State]
      ,[Location Billing Zip]
      ,[Location Country]
      ,[Location Fax]
      ,[Location Phone]
      ,[Physician First Name]
      ,[Physician Last Name]
      ,[NPI]
      ,[Referring Pathologist First Name]
      ,[Referring Pathologist Last Name]
      ,[Referring Pathologist NPI]
      ,[Referring Pathologist Location]
      ,[Referring Pathologist Location Id]
      ,[Referring Pathologist Location Address]
      ,[Referring Pathologist Location City]
      ,[Referring Pathologist Location State]
      ,[Referring Pathologist Location Zip]
      ,[Referring Pathologist Location Country]
      ,[Referring Pathologist Location Fax]
      ,[Referring Pathologist Location Phone]
      ,[Medical Record Number]
      ,[Patient First Name]
      ,[Patient Last Name]
      ,[Patient Middle Name]
      ,[Patient DOB]
      ,[Patient Gender]
      ,[Patient Address]
      ,[Patient City]
      ,[Patient State]
      ,[Patient Zip]
      ,[Patient Country]
      ,[Patient Phone]
      ,[Accession Number]
      ,[Case Collection Date]
      ,[Case Ordered Date]
      ,[Case Created Date]
      ,[Case Receipt Date]
      ,[Case Signed By]
      ,[Case Signed Date]
      ,[First Specimen Received Date]
      ,[Amendment Type]
      ,[Amendment Comments]
      ,[Amendment Released Date]
      ,[Client Specimen Id]
      ,[Specimen Site]
      ,[Specimen Type]
      ,[Primary Tumor Site]
      ,[Lineage]
      ,[Sub Lineage]
      ,[Test Created Time]
      ,[Test Signed Time]
      ,[Test]
      ,[Technology]
      ,[Biomarker]
      ,[Test Result]
      ,[ISH Threshold]
      ,[ISH Probe ISCN]
      ,[ISH Cells Counted]
      ,[ISH Avg Gene Copy Number]
      ,[ISH Percent Of Cell]
      ,[ISH Avg Control Copy Number]
      ,[ISH Amplification]
      ,[IHC Intensity]
      ,[IHC Percent]
      ,[IHC TIL]
      ,[IHC h Score]
      ,[IHC Threshold]
      ,[MOL Interpretation]
      ,[RTPCR Threshold]
      ,[NGS Protein Change]
      ,[NGS Coding Change]
      ,[NGS Exon]
      ,[NGS Chromosome]
      ,[NGS Transcript]
      ,[NGS Effect]
      ,[Reference Range]
      ,[NGS Interpretation]
      ,[NGS Percent Mutated Original]
      ,[Ref Allele]
      ,[Variant Allele]
      ,[Variant Allele Depth]
      ,[NGS Position]
      ,[End Position]
      ,[Analysis Configuration Name]
      ,[Analysis Configuration Version]
      ,[Analysis Pipeline Name]
      ,[Analysis Pipeline Version]
      ,[NGS Panel Name]
      ,[NGS Panel Version]
      ,[Var ID]
      ,[CNA Value]
      ,[CNA Chromosome]
      ,[CNA Start]
      ,[CNA Stop]
      ,[Fusion ISO Form]
      ,[Start Sites]
      ,[Reads Data]
      ,[Fusion Gene 1]
      ,[Gene Region 1]
      ,[Gene Region Sequence 1]
      ,[Transcript Id 1]
      ,[Fusion Gene 2]
      ,[Gene Region 2]
      ,[Gene Region Sequence 2]
      ,[Transcript Id 2]
      ,[Breakpoint]
      ,[In Frame]
      ,[Total Read Pairs]
      ,[Total Uniq Read Pairs]
      ,[Total Mapped Read Pairs]
      ,[Spanning Frag Count]
      ,[Junction Read Count]
      ,[Benefit Drugs]
      ,[Uncertain Benefit Drugs]
      ,[Lack Of Benefit Drugs]
      ,[Diagnosis]
      ,[Diagnosis_Codes]
      ,[Path Diagnosis]
      ,[Rule Version]
      ,[ODS Case Id]
      ,[Lab Report Type]
      ,[Genome Build]
      ,[Column 126]
      ,[Path]
      ,[Loaded_date]
      ,[FileName])
select [ID]
      ,[Location Name]
      ,[Master Location Id]
      ,[Location Address]
      ,[Location Billing City]
      ,[Location Billing State]
      ,[Location Billing Zip]
      ,[Location Country]
      ,[Location Fax]
      ,[Location Phone]
      ,[Physician First Name]
      ,[Physician Last Name]
      ,[NPI]
      ,[Referring Pathologist First Name]
      ,[Referring Pathologist Last Name]
      ,[Referring Pathologist NPI]
      ,[Referring Pathologist Location]
      ,[Referring Pathologist Location Id]
      ,[Referring Pathologist Location Address]
      ,[Referring Pathologist Location City]
      ,[Referring Pathologist Location State]
      ,[Referring Pathologist Location Zip]
      ,[Referring Pathologist Location Country]
      ,[Referring Pathologist Location Fax]
      ,[Referring Pathologist Location Phone]
      ,[Medical Record Number]
      ,[Patient First Name]
      ,[Patient Last Name]
      ,[Patient Middle Name]
      ,[Patient DOB]
      ,[Patient Gender]
      ,[Patient Address]
      ,[Patient City]
      ,[Patient State]
      ,[Patient Zip]
      ,[Patient Country]
      ,[Patient Phone]
      ,[Accession Number]
      ,[Case Collection Date]
      ,[Case Ordered Date]
      ,[Case Created Date]
      ,[Case Receipt Date]
      ,[Case Signed By]
      ,[Case Signed Date]
      ,[First Specimen Received Date]
      ,[Amendment Type]
      ,[Amendment Comments]
      ,[Amendment Released Date]
      ,[Client Specimen Id]
      ,[Specimen Site]
      ,[Specimen Type]
      ,[Primary Tumor Site]
      ,[Lineage]
      ,[Sub Lineage]
      ,[Test Created Time]
      ,[Test Signed Time]
      ,[Test]
      ,[Technology]
      ,[Biomarker]
      ,[Test Result]
      ,[ISH Threshold]
      ,[ISH Probe ISCN]
      ,[ISH Cells Counted]
      ,[ISH Avg Gene Copy Number]
      ,[ISH Percent Of Cell]
      ,[ISH Avg Control Copy Number]
      ,[ISH Amplification]
      ,[IHC Intensity]
      ,[IHC Percent]
      ,[IHC TIL]
      ,[IHC h Score]
      ,[IHC Threshold]
      ,[MOL Interpretation]
      ,[RTPCR Threshold]
      ,[NGS Protein Change]
      ,[NGS Coding Change]
      ,[NGS Exon]
      ,[NGS Chromosome]
      ,[NGS Transcript]
      ,[NGS Effect]
      ,[Reference Range]
      ,[NGS Interpretation]
      ,[NGS Percent Mutated Original]
      ,[Ref Allele]
      ,[Variant Allele]
      ,[Variant Allele Depth]
      ,[NGS Position]
      ,[End Position]
      ,[Analysis Configuration Name]
      ,[Analysis Configuration Version]
      ,[Analysis Pipeline Name]
      ,[Analysis Pipeline Version]
      ,[NGS Panel Name]
      ,[NGS Panel Version]
      ,[Var ID]
      ,[CNA Value]
      ,[CNA Chromosome]
      ,[CNA Start]
      ,[CNA Stop]
      ,[Fusion ISO Form]
      ,[Start Sites]
      ,[Reads Data]
      ,[Fusion Gene 1]
      ,[Gene Region 1]
      ,[Gene Region Sequence 1]
      ,[Transcript Id 1]
      ,[Fusion Gene 2]
      ,[Gene Region 2]
      ,[Gene Region Sequence 2]
      ,[Transcript Id 2]
      ,[Breakpoint]
      ,[In Frame]
      ,[Total Read Pairs]
      ,[Total Uniq Read Pairs]
      ,[Total Mapped Read Pairs]
      ,[Spanning Frag Count]
      ,[Junction Read Count]
      ,[Benefit Drugs]
      ,[Uncertain Benefit Drugs]
      ,[Lack Of Benefit Drugs]
      ,[Diagnosis]
      ,[Diagnosis_Codes]
      ,[Path Diagnosis]
      ,[Rule Version]
      ,[ODS Case Id]
      ,[Lab Report Type]
      ,[Genome Build]
      ,[Column 126]
      ,[Path]
      ,[Loaded_date]
      ,[FileName] 
from mdw.br.Caris_Staging_Data_Daily a
where not not (a.[Patient Last Name] is null or trim([Patient Last Name])=''
Or a.[Patient First Name] is null or trim([patient first name])=''
Or a.[Patient DOB] is null) and a.id not in (select distinct id from mdw.si.Caris_daily);
set IDENTITY_INSERT mdw.si.Caris_daily Off;


insert into mdw.si.MDW_Std_CarisDT
SELECT  distinct 
'Caris' as ReferenceLab
,a.FileName as InputFile
,a.[Accession Number]AccessionNumber
,a.[Accession Number]AccessionNumber_TXO --Hardcoded as NULL fixed 10/12
,CASE 
	WHEN [Lab Report Type] is not null and [Lab Report Type] <> '' then [Lab Report Type]
	WHEN a.[Amendment Released Date]>'1/2/1900' Then 'Amended' else 'Final' end as ReportType
,cast(a.[Case Receipt Date] as date) as OrderDate
,cast(a.[Case Receipt Date] as date) as OrderDate_txopm
,case when not ([Specimen Site] like '%blood%' or [NGS Panel Name] like '%germline%') then null else cast(a.[Case Collection Date] as date) end  as CollectionDate_normal
,case when ([Specimen Site] like '%blood%' or [NGS Panel Name] like '%germline%')then null else cast(a.[Case Collection Date] as date) end  as CollectionDate_tumor
,case when not ([Specimen Site] like '%blood%' or [NGS Panel Name] like '%germline%') then null else cast(a.[First Specimen Received Date] as date) end as ReceiveDate_normal
,case when ([Specimen Site] like '%blood%' or [NGS Panel Name] like '%germline%')then null else cast(a.[First Specimen Received Date] as date) end as ReceiveDate_tumor
,cast(a.[Case Signed Date] as date) as ApproveDate
,''ReportDate
,cast(a.[Case Signed Date] as date) as ApproveOrReportDate_txopm
,upper(concat(concat(a.[Patient Last Name],','),a.[Patient First Name])) as PatientFullName_txopm
,concat(concat(a.[Patient Last Name],','),a.[Patient First Name]) as PatientFullName
,a.[Patient Last Name]as PatientLastName
,a.[Patient First Name]as PatientFirstName
,a.[Patient Middle Name] as PatientMiddleName
,a.[Medical Record Number] as MRN
,cast(a.[Patient DOB] as date) as DOB
,case when(a.[Patient Gender] like '%F%')then 'Female'
when (a.[Patient Gender] like 'M%')then 'Male' end Gender
,Coalesce (b.Associated_cancer, c.Associated_cancer,d.Associated_cancer, e.Associated_cancer,'Unknown') as CancerType_txopm
,a.Diagnosis
,a.Diagnosis_Codes as DiagnosisCode_txopm --need to revisit
,a.Lineage
,a.[Primary Tumor Site] as PrimaryTumorSite
,a.[NGS Panel Name] as PanelName
,a.Test as TestName
,a.Biomarker
,coalesce(h.Biomarker_HUGO_txopm,'error') 
,Coalesce(h.Biomarkertype_txopm,'error') 
,a.[Test Result] as RawResult
,urr.RawResult_txopm --Standadized lookup
,urr.RawResult_Viz_txopm
,a.[NGS Coding Change] as DNAAlteration
,''DNAAlteration_txopm
,a.[NGS Protein Change] as ProteinAlteration
,''ProteinAlteration_3LC_txopm
,''ProteinAlteration_1LC_txopm
,case when not ([Specimen Site] like '%blood%' or [NGS Panel Name] like '%germline%') then 'somatic' else 'germline' end as VariantOrigin
,case when [Test Result] like '%patho%' or  [Test Result] like '%sig%' then [Test Result] else null end as ClinicalSignificance
,'' as ClinicalTier
,''ClinicalTier_LOE --Null in old version
,case when [Test Result] like '%patho%' or  [Test Result] like '%sig%' then ucs.ClinicalSignificance_txopm else null end as ClinicalSignificance_txopm
,''  as ClinicalTier_txopm
,case when([Amendment Released Date] is not null and a.[MOL Interpretation]<>'')then concat(concat(isnull(a.[MOL Interpretation],''),''),isnull([Amendment Released Date],'')) else a.[MOL Interpretation] end as  Interpretation
,CASE
WHEN [test result] like '%Amplification%' and [Test Result] like '%not%' Then NULL
WHEN [test result] like '%Amplification%' Then 'Amplification'
WHEN [test result] like '%Aneuploidy%' Then 'Aneuploidy'
WHEN [test result] like '%CND%' Then 'CND'
WHEN [test result] like '%CNV%' Then 'CNV'
WHEN [test result] like '%Co-Deletion%' Then 'Co-Deletion'
WHEN [test result] like '%Deletion%' and [Test Result] like '%not%' Then NULL
WHEN [test result] like '%Deletion%' Then 'Deletion'
WHEN [test result] like '%Denovo Fusion%' Then 'Denovo Fusion'
WHEN [test result] like '%Duplication%' Then 'Duplication'
WHEN [test result] like '%Insertion%' Then 'Insertion'
WHEN [test result] like '%Exon Skipping%' Then 'Exon Skipping'
WHEN [test result] like '%Exon Splice Site%' Then 'Exon Splice Site'
WHEN [test result] like '%Exon Deletion%' Then 'Exon Deletion'
WHEN [test result] like '%Exon Insertion%' Then 'Exon Insertion'
WHEN [test result] like '%Frameshift%' Then 'Frameshift'
WHEN [test result] like '%Fusion%' and [Test Result] like '%not%' Then NULL
WHEN [test result] like '%Fusion%' Then 'Fusion'
WHEN [test result] like '%Gene Expression%' Then 'Gene Expression'
WHEN [test result] like '%Internal Deletion%' Then 'Internal Deletion'
WHEN [test result] like '%Internal tandem Duplication%' Then 'Internal tandem Duplication'
WHEN [test result] like '%Inversion%' Then 'Inversion'
WHEN [test result] like '%Loss%' Then 'Loss'
WHEN [test result] like '%Missense%' Then 'Missense'
WHEN [test result] like '%Noncoding%' Then 'Noncoding'
WHEN [test result] like '%Nonsense%' Then 'Nonsense'
WHEN [test result] like '%Point Mutation%' Then 'Point Mutation'
WHEN [test result] like '%Protein expression%' Then 'Protein expression'
WHEN [test result] like '%rearrangement%' Then 'rearrangement'
WHEN [test result] like '%Silent%' Then 'Silent'
WHEN [test result] like '%SNV%' Then 'SNV'
WHEN [test result] like '%Splicing%' Then 'Splicing'
WHEN [test result] like '%Synonymous%' Then 'Synonymous'
WHEN [test result] like '%Trisomy%' Then 'Trisomy'
WHEN [test result] like '%Truncation%' Then 'Truncation'
WHEN [mol interpretation] like '%Amplification%' and [mol interpretation] like '%not%' Then NULL
WHEN [mol interpretation] like '%Amplification%' Then 'Amplification'
WHEN [mol interpretation] like '%Aneuploidy%' Then 'Aneuploidy'
WHEN [mol interpretation] like '%CND%' Then 'CND'
WHEN [mol interpretation] like '%CNV%' Then 'CNV'
WHEN [mol interpretation] like '%Co-Deletion%' Then 'Co-Deletion'
WHEN [mol interpretation] like '%Deletion%' and [mol interpretation] like '%not%' Then NULL
WHEN [mol interpretation] like '%Deletion%' Then 'Deletion'
WHEN [mol interpretation] like '%Denovo Fusion%' Then 'Denovo Fusion'
WHEN [mol interpretation] like '%Duplication%' Then 'Duplication'
WHEN [mol interpretation] like '%Insertion%' Then 'Insertion'
WHEN [mol interpretation] like '%Exon Skipping%' Then 'Exon Skipping'
WHEN [mol interpretation] like '%Exon Splice Site%' Then 'Exon Splice Site'
WHEN [mol interpretation] like '%Exon Deletion%' Then 'Exon Deletion'
WHEN [mol interpretation] like '%Exon Insertion%' Then 'Exon Insertion'
WHEN [mol interpretation] like '%Frameshift%' Then 'Frameshift'
WHEN [mol interpretation] like '%Fusion%' and [mol interpretation] like '%not%' Then NULL
WHEN [mol interpretation] like '%Fusion%' Then 'Fusion'
WHEN [mol interpretation] like '%Gene Expression%' Then 'Gene Expression'
WHEN [mol interpretation] like '%Internal Deletion%' Then 'Internal Deletion'
WHEN [mol interpretation] like '%Internal tandem Duplication%' Then 'Internal tandem Duplication'
WHEN [mol interpretation] like '%Inversion%' Then 'Inversion'
WHEN [mol interpretation] like '%Loss%' Then 'Loss'
WHEN [mol interpretation] like '%Missense%' Then 'Missense'
WHEN [mol interpretation] like '%Noncoding%' Then 'Noncoding'
WHEN [mol interpretation] like '%Nonsense%' Then 'Nonsense'
WHEN [mol interpretation] like '%Point Mutation%' Then 'Point Mutation'
WHEN [mol interpretation] like '%Protein expression%' Then 'Protein expression'
WHEN [mol interpretation] like '%rearrangement%' Then 'rearrangement'
WHEN [mol interpretation] like '%Silent%' Then 'Silent'
WHEN [mol interpretation] like '%SNV%' Then 'SNV'
WHEN [mol interpretation] like '%Splicing%' Then 'Splicing'
WHEN [mol interpretation] like '%Synonymous%' Then 'Synonymous'
WHEN [mol interpretation] like '%Trisomy%' Then 'Trisomy'
WHEN [mol interpretation] like '%Truncation%' Then 'Truncation'
End as  VariantType
, CASE
WHEN [test result] like '%Amplification%' and [Test Result] like '%not%' Then NULL
WHEN [test result] like '%Amplification%' Then 'Amplification'
WHEN [test result] like '%Aneuploidy%' Then 'Aneuploidy'
WHEN [test result] like '%CND%' Then 'CND'
WHEN [test result] like '%CNV%' Then 'CNV'
WHEN [test result] like '%Co-Deletion%' Then 'Co-Deletion'
WHEN [test result] like '%Deletion%' and [Test Result] like '%not%' Then NULL
WHEN [test result] like '%Deletion%' Then 'Deletion'
WHEN [test result] like '%Denovo Fusion%' Then 'Denovo Fusion'
WHEN [test result] like '%Duplication%' Then 'Duplication'
WHEN [test result] like '%Insertion%' Then 'Insertion'
WHEN [test result] like '%Exon Skipping%' Then 'Exon Skipping'
WHEN [test result] like '%Exon Splice Site%' Then 'Exon Splice Site'
WHEN [test result] like '%Exon Deletion%' Then 'Exon Deletion'
WHEN [test result] like '%Exon Insertion%' Then 'Exon Insertion'
WHEN [test result] like '%Frameshift%' Then 'Frameshift'
WHEN [test result] like '%Fusion%' and [Test Result] like '%not%' Then NULL
WHEN [test result] like '%Fusion%' Then 'Fusion'
WHEN [test result] like '%Gene Expression%' Then 'Gene Expression'
WHEN [test result] like '%Internal Deletion%' Then 'Internal Deletion'
WHEN [test result] like '%Internal tandem Duplication%' Then 'Internal tandem Duplication'
WHEN [test result] like '%Inversion%' Then 'Inversion'
WHEN [test result] like '%Loss%' Then 'Loss'
WHEN [test result] like '%Missense%' Then 'Missense'
WHEN [test result] like '%Noncoding%' Then 'Noncoding'
WHEN [test result] like '%Nonsense%' Then 'Nonsense'
WHEN [test result] like '%Point Mutation%' Then 'Point Mutation'
WHEN [test result] like '%Protein expression%' Then 'Protein expression'
WHEN [test result] like '%rearrangement%' Then 'rearrangement'
WHEN [test result] like '%Silent%' Then 'Silent'
WHEN [test result] like '%SNV%' Then 'SNV'
WHEN [test result] like '%Splicing%' Then 'Splicing'
WHEN [test result] like '%Synonymous%' Then 'Synonymous'
WHEN [test result] like '%Trisomy%' Then 'Trisomy'
WHEN [test result] like '%Truncation%' Then 'Truncation'
WHEN [mol interpretation] like '%Amplification%' and [mol interpretation] like '%not%' Then NULL
WHEN [mol interpretation] like '%Amplification%' Then 'Amplification'
WHEN [mol interpretation] like '%Aneuploidy%' Then 'Aneuploidy'
WHEN [mol interpretation] like '%CND%' Then 'CND'
WHEN [mol interpretation] like '%CNV%' Then 'CNV'
WHEN [mol interpretation] like '%Co-Deletion%' Then 'Co-Deletion'
WHEN [mol interpretation] like '%Deletion%' and [mol interpretation] like '%not%' Then NULL
WHEN [mol interpretation] like '%Deletion%' Then 'Deletion'
WHEN [mol interpretation] like '%Denovo Fusion%' Then 'Denovo Fusion'
WHEN [mol interpretation] like '%Duplication%' Then 'Duplication'
WHEN [mol interpretation] like '%Insertion%' Then 'Insertion'
WHEN [mol interpretation] like '%Exon Skipping%' Then 'Exon Skipping'
WHEN [mol interpretation] like '%Exon Splice Site%' Then 'Exon Splice Site'
WHEN [mol interpretation] like '%Exon Deletion%' Then 'Exon Deletion'
WHEN [mol interpretation] like '%Exon Insertion%' Then 'Exon Insertion'
WHEN [mol interpretation] like '%Frameshift%' Then 'Frameshift'
WHEN [mol interpretation] like '%Fusion%' and [mol interpretation] like '%not%' Then NULL
WHEN [mol interpretation] like '%Fusion%' Then 'Fusion'
WHEN [mol interpretation] like '%Gene Expression%' Then 'Gene Expression'
WHEN [mol interpretation] like '%Internal Deletion%' Then 'Internal Deletion'
WHEN [mol interpretation] like '%Internal tandem Duplication%' Then 'Internal tandem Duplication'
WHEN [mol interpretation] like '%Inversion%' Then 'Inversion'
WHEN [mol interpretation] like '%Loss%' Then 'Loss'
WHEN [mol interpretation] like '%Missense%' Then 'Missense'
WHEN [mol interpretation] like '%Noncoding%' Then 'Noncoding'
WHEN [mol interpretation] like '%Nonsense%' Then 'Nonsense'
WHEN [mol interpretation] like '%Point Mutation%' Then 'Point Mutation'
WHEN [mol interpretation] like '%Protein expression%' Then 'Protein expression'
WHEN [mol interpretation] like '%rearrangement%' Then 'rearrangement'
WHEN [mol interpretation] like '%Silent%' Then 'Silent'
WHEN [mol interpretation] like '%SNV%' Then 'SNV'
WHEN [mol interpretation] like '%Splicing%' Then 'Splicing'
WHEN [mol interpretation] like '%Synonymous%' Then 'Synonymous'
WHEN [mol interpretation] like '%Trisomy%' Then 'Trisomy'
WHEN [mol interpretation] like '%Truncation%' Then 'Truncation'
End as VariantType_txopm
,a.[MOL Interpretation] as VariantDescription
,a.[MOL Interpretation] as VariantDescription_txopm
,''ReadDepth
,''AlleleFrequency
,''StartPositon_txopm --Null in old version
,''StopPosition_txopm --Null in old version
,a.[Ref Allele] as ReferenceAllele --Null in old version
,a.[Variant Allele] as VariantAllele
,a.[NGS Position] Position
,a.[NGS Exon] as Exon
,'' as TMB_Tumor_Fracton
,CASE WHEN a.Biomarker = 'TMB' Then REPLACE(a.[NGS Protein Change],'Per MB','') else NULL END as TMB_Change_Per_MB
,CASE WHEN a.Biomarker = 'MSI' Then a.[NGS Protein Change] else NULL END as 'MSI_Protein_Change'
,NULL as IHC_PositiveScore
,NULL as IHC_TumorPurportionScore
,NULL as IHC_PercentImmuneCellStaining
,NULL as PercentTumerCellStaining
,''AdditionalTestResult_1_Measure
,''AdditionalTestResult_1_Value
,''AdditionalTestResult_2_Measure
,''AdditionalTestResult_2_Value
,''AdditionalTestResult_3_Measure
,''AdditionalTestResult_3_Value
,''AdditionalTestResult_4_Measure
,''AdditionalTestResult_4_Value
,''AdditionalTestResult_5_Measure
,''AdditionalTestResult_5_Value
,''AdditionalTestResult_6_Measure
,''AdditionalTestResult_6_Value
,''AdditionalTestResult_7_Measure
,''AdditionalTestResult_7_Value
,''Transcript_ID
,'' as Protein_ID
,''Chromosome
,a.[Genome Build] ReferenceGenome
,'' Methodology
,a.Technology
,case when(a.Technology like '%NGS%')then 'NGS:DNAseq'
when(a.Technology ='CNA')then 'NGS:DNAseq, CNA'
when(a.Technology = 'Transcriptome')then 'NGS:RNAseq'
when(a.Technology='Transcriptome Variant')then 'NGS:RNAseq'
when(a.Technology='FISH-Mutational')then 'FISH'
when(a.Technology='Germline')then 'NGS:DNAseq, germline'
when(a.Technology='Exome')then 'NGS:DNAseq, exome'
when(a.Technology = 'Exome CNA')then 'NGS:DNAseq, exome CNA'
when(a.Technology = 'Exome CND')then 'NGS:DNAseq, exome CND'
when(a.Technology = 'Exome CND')then 'IHC'
else a.Technology end
as Technology_txopm
,CASE WHEN NOT ([Specimen Site] like '%blood%' or [NGS Panel Name] like '%germline%') then NULL Else a.[Specimen Site] end as SpecimenSite_normal
,case when ([Specimen Site] like '%blood%' or [NGS Panel Name] like '%germline%') then null else a.[Specimen Site] end as SpecimenSite_tumor
,CASE WHEN NOT ([Specimen Site] like '%blood%' or [NGS Panel Name] like '%germline%') then NULL Else us.SpecimenSite_Txopm end as SpecimenSite_normal_txopm
,case when ([Specimen Site] like '%blood%' or [NGS Panel Name] like '%germline%') then null else ust.SpecimenSite_Txopm end as SpecimenSite_tumor_txopm
,CASE WHEN NOT ([Specimen Site] like '%blood%' or [NGS Panel Name] like '%germline%') then NULL Else a.[Specimen Type] end as SpecimenType_normal
,case when ([Specimen Site] like '%blood%' or [NGS Panel Name] like '%germline%') then null else a.[Specimen Type] end as SpecimenType_tumor
,CASE WHEN NOT ([Specimen Site] like '%blood%' or [NGS Panel Name] like '%germline%') then NULL Else uTS.SpecimenType_txopm end as SpecimenType_normal_txopm
,case when ([Specimen Site] like '%blood%' or [NGS Panel Name] like '%germline%') then null else uTS.SpecimenType_txopm end as SpecimenType_tumor_txopm
,CASE WHEN NOT ([Specimen Site] like '%blood%' or [NGS Panel Name] like '%germline%') then NULL Else a.[Client Specimen Id] end as SpecimenID_normal
,case when ([Specimen Site] like '%blood%' or [NGS Panel Name] like '%germline%')then null else a.[Client Specimen Id] end as SpecimenID_tumor
,k.ProvID as OrderingPhysician_MDWID
,k.NPI as OrderingPhysicianNPI
,k.FullName OrderingPhysicianFullName_txopm
,concat(a.[Physician Last Name],a.[Physician First Name]) as OrderingPhysicianFullName
,a.[Physician Last Name] as OrderingPhysicianLastName
,a.[Physician First Name] as OrderingPhysicianFirstName
,'' as OrderingPhysicianMiddleName --Null in old version
,NULL ReferringPhysician_MDWID
,''ReferringPhysicianNPI
,'' as ReferringPhysicianFullName_txopm
,'' ReferringPhysicianFullName
,''ReferringPhysicianLastName
,''ReferringPhysicianFirstName
,''ReferringPhysicianMiddleName --Null in old version
,uL.LocationName as LocationName
,uL.LocationZip LocationZip
,uL.LocID LocationIKM --Null in old version
,a.[Benefit Drugs] as BenefitDrugs
,a.[Lack Of Benefit Drugs] as LackOfBenefitDrugs
,''Notes_txopm
,NULL as MDW_PATID
,lower(concat(concat(a.[Patient Last Name],','),a.[Patient First Name]))+'-'+convert(varchar(8),cast(a.[Patient DOB] as date),112) as PatientKey
,lower(concat(concat(a.[Patient Last Name],','),a.[Patient First Name]))+a.[Patient Middle Name]+'-'+convert(varchar(8),cast(a.[Patient DOB] as date),112) as PatientKeywMiddlename
,''LoadID
,a.Loaded_date
,a.FileName
 FROM [MDW].si.Caris_Daily  a
left join si.Cancer_type_lookup b on a.Diagnosis=b.lookup_Name and b.Lineage_or_Diagnosis = 'Diagnosis'
left join si.Cancer_type_lookup c on a.Diagnosis_Codes=c.lookup_Name and c.Lineage_or_Diagnosis = 'Diagnosis'
left join si.Cancer_type_lookup d on a.Lineage=d.lookup_Name and d.Lineage_or_Diagnosis='lineage'
left join si.Cancer_type_lookup e on a.[Sub Lineage]=e.lookup_Name and e.Lineage_or_Diagnosis='lineage'
left join si.ucl_HUGO_Biomarker h on a.BioMarker=h.Biomarker
left join SI.UCL_Provider k on a.npi=k.NPI or 
  concat(a.[Physician Last Name],a.[Physician First Name])=k.FullName
left join si.ucl_ClinSig uCS on uCS.ClinicalSignificance=a.[Test Result] and UCS.Reflab='Caris'
left join si.ucl_Location uL on uL.LocationName=a.[Location Name] and uL.RefLab='Caris'
left join si.ucl_rawresult uRR on uRR.RawResult=a.[Test Result] and urr.Reflab='Caris' and a.Biomarker=urr.Biomarker
left join si.ucl_Specimen uS on uS.SpecimenSite_Normal=a.[Specimen Site] and us.RefLab='Caris'
left join si.ucl_Specimen uST on usT.SpecimenSite_tumor=a.[Specimen Site] and us.Reflab='Caris'
Left join si.ucl_Specimen uTS on uTS.SpecimenType_Normal=a.[Specimen Type] and us.Reflab='Caris'
left join si.ucl_Specimen uTST on uTST.SpecimenType_Tumor=a.[Specimen Type] and us.Reflab='Caris'

END
