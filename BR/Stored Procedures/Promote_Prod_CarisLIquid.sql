

/*-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
Modified By: Rees
Modified Date: 10/8/2025
Modification Details: Updated Hugo table, added RawResult lookup, added ClinicalSignificance Lookup
added Provider Lookup, added Location Lookup, updated new format, filled in gaps added Specimen Lookup



-- =============================================*/
CREATE PROCEDURE [BR].[Promote_Prod_CarisLIquid]

AS
BEGIN

INSERT INTO MDW.SI.CarisLiquid
select * from MDW.br.CarisLiquid_CSVs
where not ([Patient Last Name] is null or trim([Patient Last Name])=''
Or [Patient First Name] is null or trim([patient first name])=''
Or [Patient DOB] is null or trim([Patient DOB])='') and CarisLiquid_Import_ID not in (select carisLiquid_import_id from si.CarisLiquid);

Truncate Table mdw.si.MDW_std_CarisLiquidDT
insert into MDW.si.MDW_Std_CarisLiquidDT
SELECT  distinct
'Caris' as ReferenceLab
,[FileName] as InputFile
,a.[Accession Number] AccessionNumber
,a.[Accession Number] AccessionNumber_Txopm --Hardcoded as NULL
,CASE WHEN [Amendment Released Date]>'1/1/1900' then 'Amended' else 'Final' end as  ReportType --a.[Lab Report Type]
,cast(a.[Case Ordered Date] as date) as OrderDate
,cast(a.[Case Ordered Date] as date) as OrderDate_txopm
,case when(a.[Specimen Site] like '%blood%')then null else cast(a.[Case Collection Date] as date) end  as CollectionDate_normal
,case when(a.[Specimen Site] not like '%blood%')then null else cast(a.[Case Collection Date] as date) end  as CollectionDate_tumor
,case when(a.[Specimen Site] like '%blood%')then null else cast(a.[First Specimen Received Date] as date) end as ReceiveDate_normal
,case when(a.[Specimen Site] not like '%blood%')then null else cast(a.[First Specimen Received Date] as date) end as ReceiveDate_tumor
,cast(a.[Case Signed Date] as date) as ApproveDate
,'' ReportDate
,case when [Amendment Type] is not null and [Amendment Released Date]>'1/1/1900' then [Amendment Released Date] else [Case Signed Date] end as ApproveOrReportDate_txopm
,upper(concat(concat(a.[Patient Last Name],','),a.[Patient First Name])) as PatientFullName_txopm
,concat(concat(a.[Patient Last Name],','),a.[Patient First Name]) as PatientFullName
,a.[Patient Last Name]as PatientLastName
,a.[Patient First Name]as PatientFirstName
,a.[Patient Middle Name] as PatientMiddleName
,a.[Medical Record Number] as MRN
,cast(a.[Patient DOB] as date) as DOB
,case when(a.[Patient Gender] like '%F%')then 'Female'
when (a.[Patient Gender] like 'M%')then 'Male' end as Gender
,Coalesce(ctl.Associated_Cancer, sctl.Associated_cancer,'Unknown') as CancerType_txopm
,a.Diagnosis
, '' as DiagnosisCode_txopm --Diagnosis_Codes---need to revisit
,a.Lineage
,a.[Primary Tumor Site] as PrimaryTumorSite
,a.Test as PanelName
,a.Test as TestName
,a.Biomarker
,COALESCE(b.Biomarker_HUGO_Txopm, 'error') as Biomarker_Hugo 
,COALESCE(b.BiomarkerType_txopm, 'error') as HGNC_Flag
,a.[Test Result] as RawResult
,urr.RawResult_txopm
,urr.RawResult_Viz_txopm
,a.[NGS Coding Change] as DNAAlteration
,''DNAAlteration_txopm
,case when a.Biomarker in ('tmb','msi','ihc') then NULL Else a.[NGS Protein Change] end as ProteinAlteration
,''ProteinAlteration_3LC_txopm
,''ProteinAlteration_1LC_txopm
,case when a.[Specimen Site] not like '%blood%'then 'somatic' else 'germline' end as VariantOrigin
,case when [Test Result] like '%patho%' or  [Test Result] like '%sig%' then a.[Test Result] else null end as ClinicalSignificance
,'' as ClinicalTier
,''ClinicalTier_LOE --Null in old version
,case when [Test Result] like '%patho%' or  [Test Result] like '%sig%' then uCS.ClinicalSignificance_txopm else null end as ClinicalSignificance_txopm
,''  as ClinicalTier_txopm
,case when([Amendment Released Date] is not null) and a.[NGS Interpretation]<>'' then concat(concat(isnull(a.[NGS Interpretation],''),''),isnull([Amendment Released Date],'')) else a.[NGS Interpretation] end as  Interpretation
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
WHEN [ngs interpretation] like '%Amplification%' and [ngs interpretation] like '%not%' Then NULL
WHEN [ngs interpretation] like '%Amplification%' Then 'Amplification'
WHEN [ngs interpretation] like '%Aneuploidy%' Then 'Aneuploidy'
WHEN [ngs interpretation] like '%CND%' Then 'CND'
WHEN [ngs interpretation] like '%CNV%' Then 'CNV'
WHEN [ngs interpretation] like '%Co-Deletion%' Then 'Co-Deletion'
WHEN [ngs interpretation] like '%Deletion%' and [ngs interpretation] like '%not%' Then NULL
WHEN [ngs interpretation] like '%Deletion%' Then 'Deletion'
WHEN [ngs interpretation] like '%Denovo Fusion%' Then 'Denovo Fusion'
WHEN [ngs interpretation] like '%Duplication%' Then 'Duplication'
WHEN [ngs interpretation] like '%Insertion%' Then 'Insertion'
WHEN [ngs interpretation] like '%Exon Skipping%' Then 'Exon Skipping'
WHEN [ngs interpretation] like '%Exon Splice Site%' Then 'Exon Splice Site'
WHEN [ngs interpretation] like '%Exon Deletion%' Then 'Exon Deletion'
WHEN [ngs interpretation] like '%Exon Insertion%' Then 'Exon Insertion'
WHEN [ngs interpretation] like '%Frameshift%' Then 'Frameshift'
WHEN [ngs interpretation] like '%Fusion%' and [ngs interpretation] like '%not%' Then NULL
WHEN [ngs interpretation] like '%Fusion%' Then 'Fusion'
WHEN [ngs interpretation] like '%Gene Expression%' Then 'Gene Expression'
WHEN [ngs interpretation] like '%Internal Deletion%' Then 'Internal Deletion'
WHEN [ngs interpretation] like '%Internal tandem Duplication%' Then 'Internal tandem Duplication'
WHEN [ngs interpretation] like '%Inversion%' Then 'Inversion'
WHEN [ngs interpretation] like '%Loss%' Then 'Loss'
WHEN [ngs interpretation] like '%Missense%' Then 'Missense'
WHEN [ngs interpretation] like '%Noncoding%' Then 'Noncoding'
WHEN [ngs interpretation] like '%Nonsense%' Then 'Nonsense'
WHEN [ngs interpretation] like '%Point Mutation%' Then 'Point Mutation'
WHEN [ngs interpretation] like '%Protein expression%' Then 'Protein expression'
WHEN [ngs interpretation] like '%rearrangement%' Then 'rearrangement'
WHEN [ngs interpretation] like '%Silent%' Then 'Silent'
WHEN [ngs interpretation] like '%SNV%' Then 'SNV'
WHEN [ngs interpretation] like '%Splicing%' Then 'Splicing'
WHEN [ngs interpretation] like '%Synonymous%' Then 'Synonymous'
WHEN [ngs interpretation] like '%Trisomy%' Then 'Trisomy'
WHEN [ngs interpretation] like '%Truncation%' Then 'Truncation'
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
WHEN [ngs interpretation] like '%Amplification%' and [ngs interpretation] like '%not%' Then NULL
WHEN [ngs interpretation] like '%Amplification%' Then 'Amplification'
WHEN [ngs interpretation] like '%Aneuploidy%' Then 'Aneuploidy'
WHEN [ngs interpretation] like '%CND%' Then 'CND'
WHEN [ngs interpretation] like '%CNV%' Then 'CNV'
WHEN [ngs interpretation] like '%Co-Deletion%' Then 'Co-Deletion'
WHEN [ngs interpretation] like '%Deletion%' and [ngs interpretation] like '%not%' Then NULL
WHEN [ngs interpretation] like '%Deletion%' Then 'Deletion'
WHEN [ngs interpretation] like '%Denovo Fusion%' Then 'Denovo Fusion'
WHEN [ngs interpretation] like '%Duplication%' Then 'Duplication'
WHEN [ngs interpretation] like '%Insertion%' Then 'Insertion'
WHEN [ngs interpretation] like '%Exon Skipping%' Then 'Exon Skipping'
WHEN [ngs interpretation] like '%Exon Splice Site%' Then 'Exon Splice Site'
WHEN [ngs interpretation] like '%Exon Deletion%' Then 'Exon Deletion'
WHEN [ngs interpretation] like '%Exon Insertion%' Then 'Exon Insertion'
WHEN [ngs interpretation] like '%Frameshift%' Then 'Frameshift'
WHEN [ngs interpretation] like '%Fusion%' and [ngs interpretation] like '%not%' Then NULL
WHEN [ngs interpretation] like '%Fusion%' Then 'Fusion'
WHEN [ngs interpretation] like '%Gene Expression%' Then 'Gene Expression'
WHEN [ngs interpretation] like '%Internal Deletion%' Then 'Internal Deletion'
WHEN [ngs interpretation] like '%Internal tandem Duplication%' Then 'Internal tandem Duplication'
WHEN [ngs interpretation] like '%Inversion%' Then 'Inversion'
WHEN [ngs interpretation] like '%Loss%' Then 'Loss'
WHEN [ngs interpretation] like '%Missense%' Then 'Missense'
WHEN [ngs interpretation] like '%Noncoding%' Then 'Noncoding'
WHEN [ngs interpretation] like '%Nonsense%' Then 'Nonsense'
WHEN [ngs interpretation] like '%Point Mutation%' Then 'Point Mutation'
WHEN [ngs interpretation] like '%Protein expression%' Then 'Protein expression'
WHEN [ngs interpretation] like '%rearrangement%' Then 'rearrangement'
WHEN [ngs interpretation] like '%Silent%' Then 'Silent'
WHEN [ngs interpretation] like '%SNV%' Then 'SNV'
WHEN [ngs interpretation] like '%Splicing%' Then 'Splicing'
WHEN [ngs interpretation] like '%Synonymous%' Then 'Synonymous'
WHEN [ngs interpretation] like '%Trisomy%' Then 'Trisomy'
WHEN [ngs interpretation] like '%Truncation%' Then 'Truncation'
End as VariantType_txopm
,[ngs interpretation] as VariantDescription 
,uVD.VariantDescription_Txopm as VariantDescription_txopm
,a.[Variant Allele Depth] ReadDepth
,'' AlleleFrequency
,a.[NGS Position] StartPositon_txopm --Null in old version
,a.[End Position] StopPosition_txopm --Null in old version
,a.[Ref Allele] ReferenceAllele --Null in old version
,a.[Variant Allele] as VariantAllele
,a.[NGS Position] Position
,a.[NGS Exon] Exon
,CASE WHEN a.Biomarker = 'TMB' then a.[Tumor Fraction] else null end as 'TMB Tumor Fraction'
,CASE WHEN a.BIomarker = 'TMB' then replace(a.[NGS Protein Change],'per mb','') else null end as TMB_Change_Per_MB
,CASE WHEN a.Biomarker = 'MSI' then a.[NGS Protein Change] else NULL END as MSI_Protein_Change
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
,'' ReferenceGenome 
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
as Technology_txop
,CASE WHEN a.[Specimen Site] like '%blood%' then NULL Else a.[Specimen Site] END as SpecimenSite_normal
,CASE WHEN a.[Specimen Site] not like '%blood%' then NULL ELSE a.[Specimen Site] END as SpecimenSite_tumor
,CASE WHEN a.[Specimen Site] like '%blood%' then NULL Else us.SpecimenSite_Txopm END as SpecimenSite_normal_txopm
,CASE WHEN a.[Specimen Site] not like '%blood%' then NULL ELSE uST.SpecimenSite_Txopm END as SpecimenSite_tumor_txopm
,CASE WHEN a.[Specimen Site] like '%blood%' then NULL Else a.[Specimen Type] END as SpecimenType_normal
,CASE WHEN a.[Specimen Site] not like '%blood%' then NULL ELSE a.[Specimen Type] END as SpecimenType_tumor
,CASE WHEN a.[Specimen Site] like '%blood%' then NULL Else uts.SpecimenType_Normal END as SpecimenType_normal_txopm
,CASE WHEN a.[Specimen Site] not like '%blood%' then NULL ELSE uts.SpecimenType_Tumor END as SpecimenType_tumor_txopm
,CASE WHEN a.[Specimen Site] like '%blood%' then NULL Else a.[Client Specimen Id] END as SpecimenID_normal
,CASE WHEN a.[Specimen Site] not like '%blood%' then NULL ELSE a.[Client Specimen Id] END as SpecimenID_tumor
,k.ProvID as OrderingPhysician_MDWID
,k.NPI as OrderingPhysicianNPI
,k.FullName OrderingPhysicianFullName_txopm
,concat(a.[Physician Last Name],a.[Physician First Name]) as OrderingPhysicianFullName
,a.[Physician Last Name] as OrderingPhysicianLastName
,a.[Physician First Name] as OrderingPhysicianFirstName
,'' as OrderingPhysicianMiddleName --Null in old version
,NULL ReferringPhysicianProv_MDWID
,''ReferringPhysicianNPI
,'' as ReferringPhysicianFullName_txopm
,'' ReferringPhysicianFullName
,''ReferringPhysicianLastName
,''ReferringPhysicianFirstName
,''ReferringPhysicianMiddleName --Null in old version
,uL.[LocationName] as LocationName
,uL.[LocationZip] as LocationZip
,ul.LocID as LocationKey --Null in old version
,a.[Benefit Drugs] as BenefitDrugs
,a.[Lack Of Benefit Drugs] as LackOfBenefitDrugs
,''Notes_txopm
,NULL MDW_PatID
,lower(concat(concat(a.[Patient Last Name],','),a.[Patient First Name]))+'-'+convert(varchar(8),cast(a.[Patient DOB] as date),112) as PatientKey
,lower(concat(concat(a.[Patient Last Name],','),a.[Patient First Name]))+a.[Patient Middle Name]+'-'+convert(varchar(8),cast(a.[Patient DOB] as date),112) as PatientKeywMiddlename
,''LoadID
,a.[Loaded_date]
,a.[FileName] 
 FROM [MDW].[SI].[CarisLiquid]  a
left join [MDW].si.ucl_HUGO_Biomarker b on a.BioMarker=b.Biomarker
left join [MDW].si.ucl_Provider k on a.npi=k.NPI or concat(a.[Physician Last Name],a.[Physician First Name])=k.FullName and k.RefLab='CarisLiquid'
left join si.Cancer_type_lookup ctl on a.Lineage=ctl.lookup_Name and ctl.Lineage_or_Diagnosis = 'Lineage'
left join si.Cancer_type_lookup sctl on a.[Sub Lineage]=sctl.lookup_Name and sctl.Lineage_or_Diagnosis = 'Lineage'
left join si.ucl_RawResult uRR on a.[Test Result]=uRR.RawResult and urr.Reflab='CarisLiquid' and urr.Biomarker=a.Biomarker
left join si.ucl_ClinSig uCS on a.[Test Result]=uCS.ClinicalSignificance and uCS.RefLab='CarisLiquid'
left join si.ucl_location uL on a.[Location Name]=ul.LocationName and uL.RefLab='CarisLiquid'
left join si.ucl_variant uV on a.[NGS Interpretation]=uV.VariantType and uV.RefLab='CarisLiquid'
left join si.ucl_variant uVD on a.[NGS Interpretation]=uVD.VariantDescription and uVD.RefLab='CarisLiquid'
left join si.ucl_specimen uS on a.[Specimen Site]=us.SpecimenSite_Normal and us.RefLab='CarisLIquid'
left join si.ucl_specimen uST on a.[Specimen Site]=us.SpecimenSite_tumor and ust.RefLab='CarisLiquid'
left join si.ucl_specimen uTS on a.[Specimen Type]=uts.SpecimenType_Normal and uTS.RefLab='CarisLiquid'
left join si.ucl_specimen uTST on a.[Specimen Type]=uTST.SpecimenType_Tumor and uTST.RefLab='CarisLiquid';
END


