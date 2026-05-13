

-- =============================================
-- Author:		Rees
-- Modified date: 10/13/2025
-- Description:	Added UCL Tables, Standard Format, filled in the gaps.
-- =====================================
CREATE PROCEDURE [BR].[Promote_Prod_Myriad2]
AS


-------------------------------------------------------------
--Myriad Germline
-------------------------------------------------------------

Truncate table MDW.si.MyriadCombined
INSERT INTO MDW.si.MyriadCombined
Select DISTINCT 
'Myriad' as ReferenceLab
,gt.FileName as InputFile
,gt.myriad_accession_id as AccessionNumber
,gt.myriad_accession_id as AccessionNumber_txo
,Case when gt.report_amended_flag = 'Yes' then 'Amended' else 'Final' end as ReportType
,Cast(gt.Order_created_at_Myriad_date as Date) as OrderDate
,Cast(gt.Order_created_at_Myriad_date as Date) as OrderDate_Txopm
,CASE WHEN specimen_type in ('Blood','Saliva','BMT Fibroblast Cells','Buccal Wash','Colaris BW') Then Cast(gt.specimen_collection_date as Date) Else cast(NULL as varchar) end as CollectionDate_normal
,CASE WHEN specimen_type not in ('Blood','Saliva','BMT Fibroblast Cells','Buccal Wash','Colaris BW') Then Cast(gt.specimen_collection_date as Date) Else cast(NULL as varchar) end as CollectionDate_Tumor
,CASE WHEN specimen_type in ('Blood','Saliva','BMT Fibroblast Cells','Buccal Wash','Colaris BW') Then Cast(gt.specimen_received_date as date) end as ReceivedDate_normal
,CASE WHEN specimen_type not in ('Blood','Saliva','BMT Fibroblast Cells','Buccal Wash','Colaris BW') Then Cast(gt.Specimen_received_Date as Date) end as ReceivedDate_Tumor
,Cast(gt.Original_report_release_date as Date) as approveDate
,Cast(gt.latest_report_release_date as Date) as ReportDate
,Case 
when gt.report_amended_flag = 'Yes' and gt.latest_report_release_date is not Null then Cast(gt.latest_report_release_date as Date)
when Cast(gt.Data_Provided_Date as Date)>Cast(gt.original_report_release_date as Date) then Cast(gt.Data_Provided_Date as Date) else Cast(gt.original_report_release_date as Date) end as ApproveOrReportDate_txopm
,upper(gt.patient_last_name + ', ' + gt.patient_first_name) as PatientFullName_txopm
,gt.patient_last_name + ', ' + gt.patient_first_name as PatientFullName
,gt.patient_last_name as PatientLastName
,gt.patient_first_name as PatientFirstName
,cast(NULL as varchar) as patientMiddleName
,gt.myriad_patient_id as MRN
,Cast(gt.patient_date_of_birth as Date) as DOB
,gt.patient_sex as Gender
--,Coalesce(CTL.Associated_Cancer, 'Other-See Diagnosis') as CancerType_txopm
,cast(NULL as varchar) CancerType_txopm
,gt.patient_cancer_Diagnosis as Diagnosis
,cast(NULL as varchar) as DiagnosisCode_txopm
,cast(NULL as varchar) as Lineage
,cast(NULL as varchar(8000)) as PrimaryTumorSite
,gt.order_type as PanelName
,gt.order_subtype as TestName
,gv.gene_name as Biomarker
,cast(NULL as varchar) as Biomarker_Hugo_txopm
,cast(NULL as varchar) as Biomarker_type_txopm
,gt.clinical_result_interpretation_category  as RawResult
,cast(NULL as varchar(8000)) RawResult_txopm
,cast(NULL as varchar(8000)) RawResult_viz_txopm
,Case
	WHEN CHARINDEX('(',gv.variant_name)>1 and gv.variant_name like ('c.%') then left(gv.variant_name,charindex('(',gv.variant_name)-1)
	WHEN gv.variant_name like ('c.%') then gv.variant_name
	ELSE cast(NULL as varchar)
 End as DNAAlteration
,Case
	WHEN CHARINDEX('(',gv.variant_name)>1 and gv.variant_name like ('c.%') then left(gv.variant_name,charindex('(',gv.variant_name)-1)
	WHEN gv.variant_name like ('c.%') then gv.variant_name
	ELSE cast(NULL as varchar)
 End  as DNAAlteration_txopm
,Case
	WHEN CHARINDEX('(p.',gv.variant_name)>1 and gv.variant_name like ('%(p.%') then Replace(Right(gv.variant_name,len(gv.variant_name)-(charindex('(p.',gv.variant_name))),')','')
	ELSE cast(NULL as varchar)
 End as ProteinAlteration
,cast(NULL as varchar) as ProteinAlteration_3lc_txopm
,cast(NULL as varchar) as ProteinAlteration_1lC_txopm
,'Germline' as VariantOrigin
,gv.clinical_significance as ClinicalSignificance
,cast(NULL as varchar) as ClinicalTier
,cast(NULL as varchar) as ClinicalTier_LOE
,cast(NULL as varchar) as ClinicalSignificance_txopm
,cast(NULL as varchar) as ClinicalTier_txopm
,cast(NULL as varchar(max)) as Interpretation
,Case when Variant_name like ('c.%') then cast(NULL as varchar) else variant_name end as VariantType
,cast(NULL as varchar) as VariantType_txopm
,cast(NULL as varchar(8000)) as VariantDescription
,cast(NULL as varchar) as VariantDescription_txopm
,cast(NULL as varchar) as ReadDepth
,cast(NULL as varchar) as AlleleFrequency
,cast(NULL as varchar) as StartPosition_txopm
,cast(NULL as varchar) as StopPosition_txopm
,cast(NULL as varchar) as ReferenceAllele
,cast(NULL as varchar) as VariantAllele
,cast(NULL as varchar) as Position
,CASE
WHEN variant_name like ('%Exon 13%') then 'Exon 13'
WHEN variant_name like ('% exon%') then right(variant_name, len(variant_name)-charindex(' exon',variant_name))
WHEN not variant_name like ('%exon%') then cast(NULL as varchar)
ElSE 'Error'
END as Exon
,cast(NULL as varchar) as 'TMB Tumor Fraction'
,cast(NULL as varchar) as TMB_Change_Per_MB
,cast(NULL as varchar) as MSI_Protein_Change
,cast(NULL as varchar) as IHC_PositiveScore
,cast(NULL as varchar) as IHC_TumorPurportionScore
,cast(NULL as varchar) as IHC_PercentImmuneCellStaining
,cast(NULL as varchar) as PercentTumerCellStaining
,CASE WHEN gv.zygosity IS NOT Null and gv.zygosity<>'' THEN 'Zygocity' else cast(NULL as varchar) END as AdditionalTestResult_1_Measure
,gv.zygosity as AdditionalTestResult_1_Value
,cast(CASE WHEN gv.sequencing_or_large_rearrangement IS NOT Null and gv.sequencing_or_large_rearrangement<>'' THEN 'Sequencing or Large Rearrangement' else cast(NULL as varchar) END as varchar(8000)) as AdditionalTestResult_2_Measure
,cast(gv.sequencing_or_large_rearrangement as varchar(8000))as AdditionalTestResult_2_Value
,cast(NULL as varchar)as AdditionalTestResult_3_Measure
,cast(NULL as varchar(8000)) as AdditionalTestResult_3_Value
,cast(NULL as varchar) as AdditionalTestResult_4_Measure
,cast(NULL as varchar(8000)) as AdditionalTestResult_4_Value
,cast(NULL as varchar) as AdditionalTestResult_5_Measure
,cast(NULL as varchar) as AdditionalTestResult_5_Value
,cast(NULL as varchar) as AdditionalTestResult_6_Measure
,cast(NULL as varchar) as AdditionalTestResult_6_Value
,cast(NULL as varchar) as AdditionalTestResult_7_Measure
,cast(NULL as varchar) as AdditionalTestResult_7_Value
,cast(NULL as varchar) as TranscriptID
,cast(NULL as varchar) as Protein_id
,cast(NULL as varchar) as Chromosome
,cast(NULL as varchar) as ReferenceGenome
,cast('Germline' as varchar(50)) as Methodology
,'NGS' as Technology
,'NGS' as Technology_txopm
,cast(NULL as varchar) as SpecimenSite_normal
,cast(NULL as varchar(8000)) as SpecimenSite_Tumor
,cast(NULL as varchar) as SpecimenSite_normal_txopm
,cast(NULL as varchar) as SpecimenSite_Tumor_txopm
,CASE WHEN specimen_type in ('Blood','Saliva','BMT Fibroblast Cells','Buccal Wash','Colaris BW') Then specimen_type else cast(NULL as varchar) end as SpecimenType_Normal
,CASE WHEN specimen_type not in ('Blood','Saliva','BMT Fibroblast Cells','Buccal Wash','Colaris BW') Then gt.specimen_type else cast(NULL as varchar) end as SpecimenType_Tumor
,cast(NULL as varchar) as specimentype_normal_txopm
,cast(NULL as varchar) as specimenType_tumor_txopm
,cast(NULL as varchar) as SpecimenID_Normal
,cast(NULL as varchar) as SpecimenID_Tumor
,cast(NULL as varchar) as OrderingPhysician_MDWID
,gt.ordering_provider_npi as OrderingPhysicianNPI
,gt.ordering_provider_name as OrderingPhysicianFullName_txopm
,gt.ordering_provider_name as OrderingPhysicianFullName
,gt.ordering_provider_last_name as OrderingPhysicianLastName
,gt.ordering_provider_first_name as orderingPhysicianFirstName
,cast(NULL as varchar) as OrderingPhysicianMiddleName
,cast(NULL as varchar) as referringPhysician_MDWID
,cast(NULL as varchar) as referringPhysicianNPI
,cast(NULL as varchar) as ReferringPhysicianFullName_txopm
,cast(NULL as varchar) as ReferringPhysicianFullName
,cast(NULL as varchar) as ReferringPhysicianLastName
,cast(NULL as varchar) as ReferringPhysicianFirstName
,cast(NULL as varchar) as ReferringPhysicianMiddleName
,gt.Ordering_Provider_institution_Name as LocationName
,cast(NULL as varchar) as LocationZip
,cast(NULL as varchar) as LocationIKM
,cast(NULL as varchar) as BenefitDrugs
,cast(NULL as varchar) as LackofBenefitDrugs
,cast(NULL as varchar) as Notes_txopm
,cast(NULL as varchar) as MDW_PatID
,gt.patient_last_name+','+gt.patient_first_name+'-'+CONVERT(VARCHAR(8),CAST(gt.patient_date_of_birth as Date),112) as PatientKey
,gt.patient_Last_Name+','+gt.patient_first_name+'-'+CONVERT(VARCHAR(8),CAST(gt.patient_date_of_birth as Date),112) as PatientKeywMiddleName
,CONVERT(VARCHAR(8),getdate(),112) as LoadID
,cast(gt.Data_Provided_Date as date)as Staging_Load_Name
,gt.FilePath as Staging_file_Name --INTO MDW.si.MyriadCombined
from br.Myriad_Germline_Test GT
inner join br.Myriad_Germline_Variant GV on GT.myriad_test_id=GV.myriad_test_id
WHERE NOT (GT.patient_first_name is Null or gt.patient_first_name='' or gt.patient_last_name is Null or gt.patient_last_name=''
or gt.patient_date_of_birth is Null or cast(gt.patient_date_of_birth as date)< '1/2/1900' or isdate(gt.patient_date_of_birth)=0)

--update si.MDW_STD_MyriadGermline
--set ProteinAlteration_1LC_txopm=
--replace(case when(ProteinAlteration like '[A-Z][0-9]%[A-Z]' or ProteinAlteration like '[A-Z][0-9]%*')then concat('p.',ProteinAlteration)
--when(ProteinAlteration like 'p.%')then ProteinAlteration
--end,'X','*') where ProteinAlteration_1LC_txopm is null

--update si.MDW_STD_MyriadGermline
--set ProteinAlteration_3LC_txopm=
--Green_Hornet.dbo.Convert_1LC_3LC_Protein_txopm(ProteinAlteration_1LC_txopm)
--where len(ProteinAlteration_1LC_txopm)<14 --and  Staging_load_date=(select max(Staging_load_date) from Green_Hornet.dbo.Caris_Daily_Refresh) --and  len(ProteinAlteration_3LC_txopm)=0
----------------------------------------------------------------------------------------------------------------
--Myriad Tumor
------------------------------------------------------------------------------------------------------------------
drop table if exists #BiomarkerBreakout
select distinct myriad_test_id, 'BRCA1' as Biomarker, [endopredict_clin_risk_low high],endopredict_epclin_risk_score,endopredict_molecular_score,endopredict_ten_year_distant_recurrence_risk,
mychoice_gis_status,mychoice_hrd_status,mychoice_tumor_mutation_brca1_brca2_genes,mychoice_tumor_mutation_brca1_brca2_status,mychoice_tumor_mutation_brca1_brca2_variants,mychoice_tumor_mutation_brca1_brca2_variants_significance,
precisetumor_msi_status,precisetumor_pdl1_status,precisetumor_tmb_status, fra_percent_binding, fra_status
into #BiomarkerBreakout
From br.Myriad_Tumor_Test
where order_type like '%mychoice%'


insert into #BiomarkerBreakout
select distinct myriad_test_id, 'GIS' as Biomarker, [endopredict_clin_risk_low high],endopredict_epclin_risk_score,endopredict_molecular_score,endopredict_ten_year_distant_recurrence_risk,
mychoice_gis_status,mychoice_hrd_status,mychoice_tumor_mutation_brca1_brca2_genes,mychoice_tumor_mutation_brca1_brca2_status,mychoice_tumor_mutation_brca1_brca2_variants,mychoice_tumor_mutation_brca1_brca2_variants_significance,
precisetumor_msi_status,precisetumor_pdl1_status,precisetumor_tmb_status, fra_percent_binding, fra_status
From br.Myriad_Tumor_Test
where order_type like '%mychoice%'

insert into #BiomarkerBreakout
select distinct myriad_test_id, 'BRCA2' as Biomarker, [endopredict_clin_risk_low high],endopredict_epclin_risk_score,endopredict_molecular_score,endopredict_ten_year_distant_recurrence_risk,
mychoice_gis_status,mychoice_hrd_status,mychoice_tumor_mutation_brca1_brca2_genes,mychoice_tumor_mutation_brca1_brca2_status,mychoice_tumor_mutation_brca1_brca2_variants,mychoice_tumor_mutation_brca1_brca2_variants_significance,
precisetumor_msi_status,precisetumor_pdl1_status,precisetumor_tmb_status, fra_percent_binding, fra_status
From br.Myriad_Tumor_Test
where order_type like '%mychoice%'

insert into #BiomarkerBreakout
select distinct myriad_test_id, 'HRD' as Biomarker, [endopredict_clin_risk_low high],endopredict_epclin_risk_score,endopredict_molecular_score,endopredict_ten_year_distant_recurrence_risk,
mychoice_gis_status,mychoice_hrd_status,mychoice_tumor_mutation_brca1_brca2_genes,mychoice_tumor_mutation_brca1_brca2_status,mychoice_tumor_mutation_brca1_brca2_variants,mychoice_tumor_mutation_brca1_brca2_variants_significance,
precisetumor_msi_status,precisetumor_pdl1_status,precisetumor_tmb_status, fra_percent_binding, fra_status
From br.Myriad_Tumor_Test
where order_type like '%mychoice%'

insert into #BiomarkerBreakout
select distinct myriad_test_id, 'MSI' as Biomarker, [endopredict_clin_risk_low high],endopredict_epclin_risk_score,endopredict_molecular_score,endopredict_ten_year_distant_recurrence_risk,
mychoice_gis_status,mychoice_hrd_status,mychoice_tumor_mutation_brca1_brca2_genes,mychoice_tumor_mutation_brca1_brca2_status,mychoice_tumor_mutation_brca1_brca2_variants,mychoice_tumor_mutation_brca1_brca2_variants_significance,
precisetumor_msi_status,precisetumor_pdl1_status,precisetumor_tmb_status, fra_percent_binding, fra_status
From br.Myriad_Tumor_Test
where order_type like '%PreciseTumor%'

insert into #BiomarkerBreakout
select distinct myriad_test_id, 'PDL1' as Biomarker, [endopredict_clin_risk_low high],endopredict_epclin_risk_score,endopredict_molecular_score,endopredict_ten_year_distant_recurrence_risk,
mychoice_gis_status,mychoice_hrd_status,mychoice_tumor_mutation_brca1_brca2_genes,mychoice_tumor_mutation_brca1_brca2_status,mychoice_tumor_mutation_brca1_brca2_variants,mychoice_tumor_mutation_brca1_brca2_variants_significance,
precisetumor_msi_status,precisetumor_pdl1_status,precisetumor_tmb_status, fra_percent_binding, fra_status
From br.Myriad_Tumor_Test
where order_type like '%PreciseTumor%' or order_type like '%PDL1%'

insert into #BiomarkerBreakout
select distinct myriad_test_id, 'TMB' as Biomarker, [endopredict_clin_risk_low high],endopredict_epclin_risk_score,endopredict_molecular_score,endopredict_ten_year_distant_recurrence_risk,
mychoice_gis_status,mychoice_hrd_status,mychoice_tumor_mutation_brca1_brca2_genes,mychoice_tumor_mutation_brca1_brca2_status,mychoice_tumor_mutation_brca1_brca2_variants,mychoice_tumor_mutation_brca1_brca2_variants_significance,
precisetumor_msi_status,precisetumor_pdl1_status,precisetumor_tmb_status, fra_percent_binding, fra_status
From br.Myriad_Tumor_Test
where order_type like '%PreciseTumor%'

insert into #BiomarkerBreakout
select distinct myriad_test_id, 'FOLR1' as Biomarker, [endopredict_clin_risk_low high],endopredict_epclin_risk_score,endopredict_molecular_score,endopredict_ten_year_distant_recurrence_risk,
mychoice_gis_status,mychoice_hrd_status,mychoice_tumor_mutation_brca1_brca2_genes,mychoice_tumor_mutation_brca1_brca2_status,mychoice_tumor_mutation_brca1_brca2_variants,mychoice_tumor_mutation_brca1_brca2_variants_significance,
precisetumor_msi_status,precisetumor_pdl1_status,precisetumor_tmb_status, fra_percent_binding, fra_status
From br.Myriad_Tumor_Test
where order_type like '%FRA%' or (fra_status is not null and fra_status <> '')


INSERT INTO MDW.si.MyriadCombined
Select distinct 
'Myriad' as ReferenceLab
,tt.FileName as InputFile
,tt.myriad_accession_id as AccessionNumber
,tt.myriad_accession_id as AccessionNumber_txo
,CASE WHEN Cast(tt.latest_report_release_date as Date)>Cast(tt.original_report_release_date as Date) Then 'Amended' else 'Final' end as ReportType
,Cast(tt.Order_created_at_Myriad_date as Date) as OrderDate
,Cast(tt.Order_Created_at_Myriad_date as Date) as OrderDate_Txopm
,cast(NULL as date) as CollectionDate_normal
,Cast(tt.specimen_collection_date as Date) as CollectionDate_Tumor
,cast(NULL as date) as ReceivedDate_normal
,Cast(tt.specimen_received_date as Date) as ReceivedDate_Tumor
,Cast(tt.Original_report_release_date as Date) as approveDate
,Cast(tt.latest_report_release_date as Date) as ReportDate
,Case when Cast(tt.latest_report_release_date as Date)>Cast(tt.original_report_release_date as Date) then Cast(tt.latest_report_release_date as Date) else Cast(tt.original_report_release_date as Date) end as ApproveOrReportDate_txopm
,upper(tt.patient_last_name + ', ' + tt.patient_first_name) as PatientFullName_txopm
,tt.patient_last_name + ', ' + tt.patient_first_name as PatientFullName
,tt.patient_last_name as PatientLastName
,tt.patient_first_name as PatientFirstName
,cast(NULL as varchar) as patientMiddleName
,tt.myriad_patient_id as MRN
,Cast(tt.patient_date_of_birth as Date) as DOB
,tt.patient_sex as Gender
,cast(NULL as varchar) as CancerType_txopm
,tt.patient_cancer_Diagnosis as Diagnosis
,cast(NULL as varchar) as DiagnosisCode_txopm
,cast(NULL as varchar) as Lineage
,tt.tumor_specimen_site as PrimaryTumorSite
,tt.order_type as PanelName
,CASE WHEN tt.order_subtype is null or tt.order_subtype ='' then tt.order_type ELSE tt.order_subtype End as TestNam
,tmp.Biomarker as Biomarker
,cast(NULL as varchar) as Biomarker_Hugo_txopm
,cast(NULL as varchar) as Biomarker_type_txopm
,CASE 
	WHEN tmp.Biomarker = 'HRD' THEN tmp.mychoice_hrd_status
	WHEN tmp.Biomarker = 'GIS' THEN tmp.mychoice_gis_status
	WHEN tmp.Biomarker = 'BRCA1' and tmp.mychoice_tumor_mutation_brca1_brca2_variants like '%BRCA1%' Then tmp.mychoice_tumor_mutation_brca1_brca2_Status
	WHEN tmp.Biomarker = 'BRCA1' then tmp.mychoice_tumor_mutation_brca1_brca2_status
	WHEN tmp.Biomarker = 'BRCA2' and tmp.mychoice_tumor_mutation_brca1_brca2_variants like '%BRCA2%' Then tmp.mychoice_tumor_mutation_brca1_brca2_status
	WHEN tmp.Biomarker = 'BRCA2' then tmp.mychoice_tumor_mutation_brca1_brca2_status
	WHEN tt.order_subtype = 'Myriad Precise - Tumor test' and 'Expression' in (tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status) Then COALESCE(tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status)
	WHEN tt.order_subtype = 'Myriad Precise - Tumor test' and 'High' in (tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status) Then COALESCE(tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status)
	WHEN tt.order_subtype = 'Myriad Precise - Tumor test' and 'Pending' in (tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status) Then COALESCE(tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status)
	WHEN tt.order_subtype = 'Myriad Precise - Tumor test' and 'Not Performed' in (tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status) Then COALESCE(tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status)
	WHEN tmp.Biomarker = 'MSI' then tmp.precisetumor_msi_status
	WHEN tmp.Biomarker = 'PDL1' then tmp.precisetumor_pdl1_status
	WHEN tmp.Biomarker = 'TMB' then tmp.precisetumor_tmb_status
	WHEN tmp.Biomarker = 'FOLR1' then tmp.fra_status
	ELSE '' END  as RawResult
,Case
	WHEN tmp.Biomarker = 'FOLR1' and tmp.fra_status = '' then 'Results not known'
	WHEN tmp.Biomarker = 'FOLR1' and tmp.fra_status = 'Negative' then 'Not Detected'
	WHEN tmp.Biomarker = 'FOLR1' and tmp.fra_status = 'Postitive' then 'Detcted'
	WHEN tmp.Biomarker = 'HRD' and tmp.mychoice_hrd_status='Positive' then 'Detected'
	WHEN tmp.Biomarker = 'HRD' and tmp.mychoice_hrd_status='Negative' then 'Not Detected'
	WHEN tmp.Biomarker = 'HRD' and tmp.mychoice_hrd_status='Inconclusive' then 'Results not known'
	WHEN tmp.Biomarker = 'GIS' and tmp.mychoice_gis_status ='Positive' then 'Detected'
	WHEN tmp.Biomarker = 'GIS' and tmp.mychoice_gis_status='Negative' then 'Not Detected'
	WHEN tmp.Biomarker = 'GIS' and tmp.mychoice_gis_status='Unable to Analyse' then 'Results not known'
	WHEN tmp.Biomarker = 'BRCA1' and tmp.mychoice_tumor_mutation_brca1_brca2_genes like '%BRCA1%' and tmp.mychoice_tumor_mutation_brca1_brca2_status ='Deleterious' Then 'Detected'
	WHEN tmp.Biomarker = 'BRCA1' and tmp.mychoice_tumor_mutation_brca1_brca2_genes like '%BRCA1%' and tmp.mychoice_tumor_mutation_brca1_brca2_status ='Suspected Deleterious' Then 'Detected'
	WHEN tmp.Biomarker = 'BRCA1' and tmp.mychoice_tumor_mutation_brca1_brca2_status ='No Variants Found' Then 'Results not known'
	WHEN tmp.Biomarker = 'BRCA2' and tmp.mychoice_tumor_mutation_brca1_brca2_genes like '%BRCA2%' and tmp.mychoice_tumor_mutation_brca1_brca2_status ='Deleterious' Then 'Detected'
	WHEN tmp.Biomarker = 'BRCA2' and tmp.mychoice_tumor_mutation_brca1_brca2_genes like '%BRCA2%' and tmp.mychoice_tumor_mutation_brca1_brca2_status ='Suspected Deleterious' Then 'Detected'
	WHEN tmp.Biomarker = 'BRCA2' and tmp.mychoice_tumor_mutation_brca1_brca2_status ='No Variants Found' Then 'Results not known'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='Positive' then 'Detected'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='High' then 'High'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='Indeterminate' then 'Results not known'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='Deleterious' then 'Detected'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='Stable' then 'Stable'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status = 'negative' then 'negative'
	WHEN tmp.Biomarker = 'MSI'  and len(tmp.precisetumor_msi_status)>0 then 'Mapping Needed'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='High' then 'High'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='No Expression' then 'Not Detected'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Expression' then 'Detected'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Indeterminate' then 'Results not known'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Insufficient' then 'TNP'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Missing Data' then 'Trey investigating'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Negative' then 'Not Detected'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Not Performed' then 'TNP'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Pending' then 'Trey investigating'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Positive' then 'Detected'
	WHEN tmp.Biomarker = 'TMB' and tmp.precisetumor_tmb_status='Pending' then 'Trey investigating'
	WHEN tmp.Biomarker = 'TMB' and tmp.precisetumor_tmb_status='Indeterminate' then 'Results not known'
	WHEN tmp.Biomarker = 'TMB' then tmp.precisetumor_tmb_status
	ELSE 'Error' End  as RawResult_txopm
, Case
	WHEN tmp.Biomarker = 'FOLR1' and tmp.fra_status = '' then 'Results not known'
	WHEN tmp.Biomarker = 'FOLR1' and tmp.fra_status = 'Negative' then 'Not Detected'
	WHEN tmp.Biomarker = 'FOLR1' and tmp.fra_status = 'Postitive' then 'Detcted'
	WHEN tmp.Biomarker = 'HRD' and tmp.mychoice_hrd_status='Positive' then 'Detected'
	WHEN tmp.Biomarker = 'HRD' and tmp.mychoice_hrd_status='Negative' then 'Not Detected'
	WHEN tmp.Biomarker = 'HRD' and tmp.mychoice_hrd_status='Inconclusive' then 'Results not known'
	WHEN tmp.Biomarker = 'GIS' and tmp.mychoice_gis_status ='Positive' then 'Detected'
	WHEN tmp.Biomarker = 'GIS' and tmp.mychoice_gis_status='Negative' then 'Not Detected'
	WHEN tmp.Biomarker = 'GIS' and tmp.mychoice_gis_status='Unable to Analyse' then 'Results not known'
	WHEN tmp.Biomarker = 'BRCA1' and tmp.mychoice_tumor_mutation_brca1_brca2_genes like '%BRCA1%' and tmp.mychoice_tumor_mutation_brca1_brca2_status ='Deleterious' Then 'Detected'
	WHEN tmp.Biomarker = 'BRCA1' and tmp.mychoice_tumor_mutation_brca1_brca2_genes like '%BRCA1%' and tmp.mychoice_tumor_mutation_brca1_brca2_status ='Suspected Deleterious' Then 'Detected'
	WHEN tmp.Biomarker = 'BRCA1' and tmp.mychoice_tumor_mutation_brca1_brca2_status ='No Variants Found' Then 'Results not known'
	WHEN tmp.Biomarker = 'BRCA2' and tmp.mychoice_tumor_mutation_brca1_brca2_genes like '%BRCA2%' and tmp.mychoice_tumor_mutation_brca1_brca2_status ='Deleterious' Then 'Detected'
	WHEN tmp.Biomarker = 'BRCA2' and tmp.mychoice_tumor_mutation_brca1_brca2_genes like '%BRCA2%' and tmp.mychoice_tumor_mutation_brca1_brca2_status ='Suspected Deleterious' Then 'Detected'
	WHEN tmp.Biomarker = 'BRCA2' and tmp.mychoice_tumor_mutation_brca1_brca2_status ='No Variants Found' Then 'Results not known'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='Positive' then 'Detected'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='High' then 'High'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='Indeterminate' then 'Results not known'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='Deleterious' then 'Detected'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='Stable' then 'Stable'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status = 'negative' then 'negative'
	WHEN tmp.Biomarker = 'MSI'  and len(tmp.precisetumor_msi_status)>0 then 'Mapping Needed'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='High' then 'High'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='No Expression' then 'Not Detected'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Expression' then 'Detected'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Indeterminate' then 'Results not known'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Insufficient' then 'Testing not performed'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Missing Data' then 'Trey investigating'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Negative' then 'Not Detected'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Not Performed' then 'Testing not performed'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Pending' then 'Trey investigating'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Positive' then 'Detected'
	WHEN tmp.Biomarker = 'TMB' and tmp.precisetumor_tmb_status='Pending' then 'Trey investigating'
	WHEN tmp.Biomarker = 'TMB' and tmp.precisetumor_tmb_status='Indeterminate' then 'Results not known'
	WHEN tmp.Biomarker = 'TMB' then tmp.precisetumor_tmb_status
	ELSE 'Error' End  as RawResult_Viz_txopm
,Case
	WHEN tmp.Biomarker = 'BRCA1' and tmp.mychoice_tumor_mutation_brca1_brca2_genes like '%BRCA1%' and CHARINDEX('(',tmp.mychoice_tumor_mutation_brca1_brca2_variants)>1 and tmp.mychoice_tumor_mutation_brca1_brca2_variants like ('c.%') then left(tmp.mychoice_tumor_mutation_brca1_brca2_variants,charindex('(',tmp.mychoice_tumor_mutation_brca1_brca2_variants)-1)
	WHEN tmp.Biomarker = 'BRCA1' and tmp.mychoice_tumor_mutation_brca1_brca2_variants like ('c.%') then tmp.mychoice_tumor_mutation_brca1_brca2_variants
	WHEN tmp.Biomarker = 'BRCA2' and tmp.mychoice_tumor_mutation_brca1_brca2_genes like '%BRCA2%' and CHARINDEX('(',tmp.mychoice_tumor_mutation_brca1_brca2_variants)>1 and tmp.mychoice_tumor_mutation_brca1_brca2_variants like ('c.%') then left(tmp.mychoice_tumor_mutation_brca1_brca2_variants,charindex('(',tmp.mychoice_tumor_mutation_brca1_brca2_variants)-1)
	WHEN tmp.Biomarker = 'BRCA2' and tmp.mychoice_tumor_mutation_brca1_brca2_variants like ('c.%') then tmp.mychoice_tumor_mutation_brca1_brca2_variants
	ELSE NULL
 End as DNAAlteration
,Case
	WHEN tmp.Biomarker = 'BRCA1' and tmp.mychoice_tumor_mutation_brca1_brca2_genes like '%BRCA1%' and CHARINDEX('(',tmp.mychoice_tumor_mutation_brca1_brca2_variants)>1 and tmp.mychoice_tumor_mutation_brca1_brca2_variants like ('c.%') then left(tmp.mychoice_tumor_mutation_brca1_brca2_variants,charindex('(',tmp.mychoice_tumor_mutation_brca1_brca2_variants)-1)
	WHEN tmp.Biomarker = 'BRCA1' and tmp.mychoice_tumor_mutation_brca1_brca2_variants like ('c.%') then tmp.mychoice_tumor_mutation_brca1_brca2_variants
	WHEN tmp.Biomarker = 'BRCA2' and tmp.mychoice_tumor_mutation_brca1_brca2_genes like '%BRCA2%' and CHARINDEX('(',tmp.mychoice_tumor_mutation_brca1_brca2_variants)>1 and tmp.mychoice_tumor_mutation_brca1_brca2_variants like ('c.%') then left(tmp.mychoice_tumor_mutation_brca1_brca2_variants,charindex('(',tmp.mychoice_tumor_mutation_brca1_brca2_variants)-1)
	WHEN tmp.Biomarker = 'BRCA2' and tmp.mychoice_tumor_mutation_brca1_brca2_variants like ('c.%') then tmp.mychoice_tumor_mutation_brca1_brca2_variants
	ELSE NULL
 End  as DNAAlteration_txopm
,Case
    WHEN tmp.Biomarker = 'BRCA1'  and charindex('(',tmp.mychoice_tumor_mutation_brca1_brca2_variants)>0  then REPLACE(Right(tmp.mychoice_tumor_mutation_brca1_brca2_variants,len(tmp.mychoice_tumor_mutation_brca1_brca2_variants)-charindex('(',tmp.mychoice_tumor_mutation_brca1_brca2_variants)),')','')
	WHEN tmp.Biomarker = 'BRCA2'  and charindex('(',tmp.mychoice_tumor_mutation_brca1_brca2_variants)>0  then REPLACE(Right(tmp.mychoice_tumor_mutation_brca1_brca2_variants,len(tmp.mychoice_tumor_mutation_brca1_brca2_variants)-charindex('(',tmp.mychoice_tumor_mutation_brca1_brca2_variants)),')','')
 End as ProteinAlteration
,cast(NULL as varchar) as ProteinAlteration_3lc_txopm
,cast(NULL as varchar) as ProteinAlteration_1LC_txopm
,'Somatic' as VariantOrigin
,Case
	WHEN tmp.Biomarker = 'BRCA1' then tmp.mychoice_tumor_mutation_brca1_brca2_variants_significance
	WHEN tmp.Biomarker = 'BRCA2' then tmp.mychoice_tumor_mutation_brca1_brca2_variants_significance
 End as ClinicalSignificance
,cast(NULL as varchar) as ClinicalTier
,cast(NULL as varchar) as ClinicalTier_LOE
,cast(NULL as varchar) as ClinicalSignificance_txopm
,cast(NULL as varchar) as ClinicalTier_txopm
,cast(NULL as varchar(max)) as Interpretation
,case when tmp.Biomarker = 'BRCA1' and tt.[mychoice_tumor_mutation_brca1_brca2_variants] like 'c.%' Then NULL
 when tmp.Biomarker = 'BRCA2' and tt.[mychoice_tumor_mutation_brca1_brca2_variants] like 'c.%' Then NULL
 when tmp.Biomarker like 'BRCA%' then tt.mychoice_tumor_mutation_brca1_brca2_variants  
 end as VariantType
--,case when tmp.Biomarker = 'BRCA1' and tt.[mychoice_tumor_mutation_brca1_brca2_variants] like 'c.%' Then NULL
-- when tmp.Biomarker = 'BRCA2' and tt.[mychoice_tumor_mutation_brca1_brca2_variants] like 'c.%' Then NULL
-- when tmp.Biomarker like 'BRCA%' then uV.VariantType_txopm 
-- end as VariantType_txopm
,cast(NULL as varchar) VariantType_txopm
,CASE when tmp.Biomarker like 'BRCA%' and tt.mychoice_tumor_mutation_brca1_brca2_variants like 'del%' then tt.mychoice_tumor_mutation_brca1_brca2_variants end as VariantDescription
--,CASE when tmp.Biomarker like 'BRCA%' and tt.mychoice_tumor_mutation_brca1_brca2_variants like 'del%' then uV.VariantDescription_Txopm end as VariantDescription_txopm
,cast(NULL as varchar) VariantDescription_txopm
,cast(NULL as varchar) as ReadDepth
,cast(NULL as varchar) as AlleleFrequency
,cast(NULL as varchar) as StartPosition_txopm
,cast(NULL as varchar) as StopPosition_txopm
,cast(NULL as varchar) as ReferenceAllele
,cast(NULL as varchar) as VariantAllele
,cast(NULL as varchar) as Position
,CASE when tmp.Biomarker like 'BRCA%' and tt.mychoice_tumor_mutation_brca1_brca2_variants like '% exon%' then right(tt.mychoice_tumor_mutation_brca1_brca2_variants,len(tt.mychoice_tumor_mutation_brca1_brca2_variants)-CHARINDEX(' exon',tt.mychoice_tumor_mutation_brca1_brca2_variants)) end as Exon
,cast(NULL as varchar) as TMB_Tumor_Fraction
,cast(NULL as varchar) as TMB_Change_Per_MB
,cast(NULL as varchar) as MSI_Protein_Change
,cast(NULL as varchar) as IHC_PositiveScore
,cast(NULL as varchar) as IHC_TumorPurportionScore
,cast(NULL as varchar) as IHC_PercentImmuneCellStaining
,cast(NULL as varchar) as IHC_PercentTumerCellStaining
,CASE WHEN tt.[endopredict_clin_risk_low high] IS NOT NULL and tt.[endopredict_clin_risk_low high]<>'' THEN 'Endopredict Clin Risk Low High' else '' END as AdditionalTestResult_1_Measure
,tt.[endopredict_clin_risk_low high] as AdditionalTestResult_1_Value
,CASE WHEN tt.[endopredict_ten_year_distant_recurrence_risk] is not null and tt.[endopredict_ten_year_distant_recurrence_risk] <> '' then 'Endoprdict ten year distant recurrance risk' else '' end as AdditionalTestResult_2_Measure
,tt.[endopredict_ten_year_distant_recurrence_risk] as AdditionalTestResult_2_Value
,Case when tt.endopredict_molecular_score is not null and tt.endopredict_molecular_score<>'' then 'Endopredict Molecular Score' else '' end  as AdditionalTestResult_3_Measure
,tt.endopredict_molecular_score as AdditionalTestResult_3_Value
,Case when tt.endopredict_epclin_risk_score is not null and tt.endopredict_epclin_risk_score <> '' then 'Endopredict Epiclin Risk Score' else '' end as AdditionalTestResult_4_Measure
,tt.endopredict_epclin_risk_score as AdditionalTestResult_4_Value
,cast(NULL as varchar) as AdditionalTestResult_5_Measure
,cast(NULL as varchar) as AdditionalTestResult_5_Value
,cast(NULL as varchar) as AdditionalTestResult_6_Measure
,cast(NULL as varchar) as AdditionalTestResult_6_Value
,cast(NULL as varchar) as AdditionalTestResult_7_Measure
,cast(NULL as varchar) as AdditionalTestResult_7_Value
,cast(NULL as varchar) as TranscriptID
,cast(NULL as varchar) as Protein_id
,cast(NULL as varchar) as Chromosome
,cast(NULL as varchar) as ReferenceGenome
,cast(NULL as varchar) as Methodology
,'NGS' as Technology
,'NGS' as Technology_txopm
,cast(NULL as varchar) as SpecimenSite_normal
,tt.tumor_specimen_site as SpecimenSite_Tumor
,cast(NULL as varchar) as SpecimenSite_normal_txopm
,cast(NULL as varchar) as SpecimenSite_Tumor_txopm
,cast(NULL as varchar) as SpecimenType_Normal
,cast(NULL as varchar) as SpecimenType_Tumor
,cast(NULL as varchar) as SpecimenType_Normal_txopm
,cast(NULL as varchar) as SpecimenType_Tumor_txopm
,cast(NULL as varchar) as SpecimenID_Normal
,cast(NULL as varchar) as SpecimenID_Tumor
,cast(NULL as varchar) ProvID
,cast(NULL as varchar) as OrderingPhysicianNPI
,cast(NULL as varchar) as OrderingPhysicianFullName_txopm
,tt.ordering_provider_name as OrderingPhysicianFullName
,cast(NULL as varchar) as OrderingPhysicianLastName
,cast(NULL as varchar) as orderingPhysicianFirstName
,cast(NULL as varchar) as OrderingPhysicianMiddleName
,cast(NULL as varchar) as referringPhysician_MDWID
,cast(NULL as varchar) as referringPhysicianNPI
,cast(NULL as varchar) as ReferringPhysicianFullName_txopm
,cast(NULL as varchar) as ReferringPhysicianFullName
,cast(NULL as varchar) as ReferringPhysicianLastName
,cast(NULL as varchar) as ReferringPhysicianFirstName
,cast(NULL as varchar) as ReferringPhysicianMiddleName
,tt.Ordering_Provider_institution_Name as LocationName
,cast(NULL as varchar) as LocationZip
,cast(NULL as varchar) as LocationIKM
,cast(NULL as varchar) as BenefitDrugs
,cast(NULL as varchar) as LackofBenefitDrugs
,cast(NULL as varchar) as Notes_txopm
,cast(NULL as varchar) as Pat_MDWID
,tt.patient_last_name+','+tt.patient_first_name+'-'+CONVERT(VARCHAR(8),CAST(tt.patient_date_of_birth as Date),112) as PatientKey
,tt.patient_Last_Name+','+tt.patient_first_name+'-'+CONVERT(VARCHAR(8),CAST(tt.patient_date_of_birth as Date),112) as PatientKeywMiddleName
,CONVERT(VARCHAR(8),getdate(),112) as LoadID
,Cast(tt.Data_Provided_Date as Date) as Staging_Load_Name
,tt.FilePath as Staging_file_Name
from br.Myriad_Tumor_Test tt
left join #BiomarkerBreakout tmp on tt.myriad_test_id=tmp.myriad_test_id
WHERE NOT (tt.patient_first_name is Null or tt.patient_first_name='' or tt.patient_last_name is Null or tt.patient_last_name=''
or tt.patient_date_of_birth is Null or cast(tt.patient_date_of_birth as date)< '1/2/1900' or isdate(tt.patient_date_of_birth)=0)


--update si.MDW_Std_MyriadTumor
--set ProteinAlteration_1LC_txopm=
--replace(case when(ProteinAlteration like '[A-Z][0-9]%[A-Z]' or ProteinAlteration like '[A-Z][0-9]%*')then concat('p.',ProteinAlteration)
--when(ProteinAlteration like 'p.%')then ProteinAlteration
--end,'X','*') where ProteinAlteration_1LC_txopm is cast(NULL as varchar)

--update si.MDW_Std_MyriadTumor
--set ProteinAlteration_3LC_txopm=
--Green_Hornet.dbo.Convert_1LC_3LC_Protein_txopm(ProteinAlteration_1LC_txopm)
--where len(ProteinAlteration_1LC_txopm)<14 --and  Staging_load_date=(select max(Staging_load_date) from Green_Hornet.dbo.Caris_Daily_Refresh) --and  len(ProteinAlteration_3LC_txopm)=0


 UPDATE mdw.si.MyriadCombined

  SET Biomarker_HUGO_txopm = 'GIS', Biomarker_Type_txopm = 'Non-HGNC' where Biomarker='GIS' and Biomarker_HUGO_txopm is Null

 

-------------------------------------------------------------------------------------------------------------------------------------------
--PreciseTumor
---------------------------------------------------------------------------------------------------------------------------------------------
drop table if exists #BiomarkerBreakout2

select distinct myriad_test_id, 'PDL1' as Biomarker, [endopredict_clin_risk_low high],endopredict_epclin_risk_score,endopredict_molecular_score,endopredict_ten_year_distant_recurrence_risk,
mychoice_gis_status,mychoice_hrd_status,mychoice_tumor_mutation_brca1_brca2_genes,mychoice_tumor_mutation_brca1_brca2_status,mychoice_tumor_mutation_brca1_brca2_variants,mychoice_tumor_mutation_brca1_brca2_variants_significance,
precisetumor_msi_status,precisetumor_pdl1_status,precisetumor_tmb_status, fra_percent_binding, fra_status
into #BiomarkerBreakout2
From br.Myriad_Tumor_Test
where order_type like '%PreciseTumor%'

insert into #BiomarkerBreakout2
select distinct myriad_test_id, 'MSI' as Biomarker, [endopredict_clin_risk_low high],endopredict_epclin_risk_score,endopredict_molecular_score,endopredict_ten_year_distant_recurrence_risk,
mychoice_gis_status,mychoice_hrd_status,mychoice_tumor_mutation_brca1_brca2_genes,mychoice_tumor_mutation_brca1_brca2_status,mychoice_tumor_mutation_brca1_brca2_variants,mychoice_tumor_mutation_brca1_brca2_variants_significance,
precisetumor_msi_status,precisetumor_pdl1_status,precisetumor_tmb_status, fra_percent_binding, fra_status
From br.Myriad_Tumor_Test
where order_type like '%PreciseTumor%'

insert into #BiomarkerBreakout2
select distinct myriad_test_id, 'TMB' as Biomarker, [endopredict_clin_risk_low high],endopredict_epclin_risk_score,endopredict_molecular_score,endopredict_ten_year_distant_recurrence_risk,
mychoice_gis_status,mychoice_hrd_status,mychoice_tumor_mutation_brca1_brca2_genes,mychoice_tumor_mutation_brca1_brca2_status,mychoice_tumor_mutation_brca1_brca2_variants,mychoice_tumor_mutation_brca1_brca2_variants_significance,
precisetumor_msi_status,precisetumor_pdl1_status,precisetumor_tmb_status, fra_percent_binding, fra_status
From br.Myriad_Tumor_Test
where order_type like '%PreciseTumor%'


INSERT INTO MDW.si.MyriadCombined
Select
'Myriad' as ReferenceLab
,tt.FileName as InputFile
,tt.myriad_accession_id as AccessionNumber
,tt.myriad_accession_id as AccessionNumber_txo
,CASE WHEN Cast(tt.latest_report_release_date as Date)>Cast(tt.original_report_release_date as Date) Then 'Amended' else 'Final' end as ReportType
,Cast(tt.Order_created_at_Myriad_date as Date) as OrderDate
,Cast(tt.Order_Created_at_Myriad_date as Date) as OrderDate_Txopm
,cast(NULL as varchar) as CollectionDate_normal
,Cast(tt.specimen_collection_date as Date) as CollectionDate_Tumor
,cast(NULL as varchar) as ReceivedDate_normal
,Cast(tt.specimen_received_date as Date) as ReceivedDate_Tumor
,Cast(tt.Original_report_release_date as Date) as approveDate
,Cast(tt.latest_report_release_date as Date) as ReportDate
,Case when Cast(tt.latest_report_release_date as Date)>Cast(tt.original_report_release_date as Date) then Cast(tt.latest_report_release_date as Date) else Cast(tt.original_report_release_date as Date) end as ApproveOrReportDate_txopm
,upper(tt.patient_last_name + ', ' + tt.patient_first_name) as PatientFullName_txopm
,tt.patient_last_name + ', ' + tt.patient_first_name as PatientFullName
,tt.patient_last_name as PatientLastName
,tt.patient_first_name as PatientFirstName
,cast(NULL as varchar) as patientMiddleName
,tt.myriad_patient_id as MRN
,Cast(tt.patient_date_of_birth as Date) as DOB
,tt.patient_sex as Gender
,cast(NULL as varchar) as CancerType_txopm
,tt.patient_cancer_Diagnosis as Diagnosis
,cast(NULL as varchar) as DiagnosisCode_txopm
,cast(NULL as varchar) as Lineage
,tt.tumor_specimen_site as PrimaryTumorSite
,tt.order_type as PanelName
,CASE WHEN tt.order_subtype is Null or tt.order_subtype ='' then tt.order_type ELSE tt.order_subtype End as TestNam
,tmp.Biomarker as Biomarker
,cast(NULL as varchar) as Biomarker_Hugo_txopm
,cast(NULL as varchar) as Biomarker_type_txopm
,CASE 
	--WHEN 'Unable to Analyze' in (tmp.mychoice_hrd_status,tmp.mychoice_gis_status) then 'Not reported by lab'
	--WHEN 'Inconclusive' in (tmp.mychoice_hrd_status,tmp.mychoice_gis_status) then 'Not detected'
	--WHEN tmp.Biomarker = 'HRD' THEN tmp.mychoice_hrd_status
	--WHEN tmp.Biomarker = 'GIS' THEN tmp.mychoice_gis_status
	--WHEN tmp.Biomarker = 'BRCA1' and tmp.mychoice_tumor_mutation_brca1_brca2_genes like '%BRCA%' Then 'Detected'
	--WHEN tmp.Biomarker = 'BRCA1' then tmp.mychoice_tumor_mutation_brca1_brca2_genes
	--WHEN tmp.Biomarker = 'BRCA2' and tmp.mychoice_tumor_mutation_brca1_brca2_genes like '%BRCA%' Then 'Detected'
	--WHEN tmp.Biomarker = 'BRCA2' then tmp.mychoice_tumor_mutation_brca1_brca2_genes
	--WHEN tt.order_subtype = 'Myriad Precise - Tumor test' and 'Expression' in (tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status) Then Coalesce(tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status)
	--WHEN tt.order_subtype = 'Myriad Precise - Tumor test' and 'High' in (tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status) Then Coalesce(tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status)
	--WHEN tt.order_subtype = 'Myriad Precise - Tumor test' and 'Pending' in (tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status) Then Coalesce(tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status)
	--WHEN tt.order_subtype = 'Myriad Precise - Tumor test' and 'Not Performed' in (tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status) Then Coalesce(tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status)
	/*WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='Positive' then 'Detected'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='High' then 'High'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='Indeterminate' then 'Results not known'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='Deleterious' then 'Detected'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='Stable' then 'Stable'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status = 'negative' then 'negative'
	WHEN tmp.Biomarker = 'MSI'  and len(tmp.precisetumor_msi_status)>0 then 'Mapping Needed'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='High' then 'High'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='No Expression' then 'Not Detected'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Expression' then 'Detected'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Indeterminate' then 'Results not known'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Insufficient' then 'TNP'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Missing Data' then 'Trey investigating'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Negative' then 'Not Detected'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Not Performed' then 'TNP'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Pending' then 'Trey investigating'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Positive' then 'Detected'
	WHEN tmp.Biomarker = 'TMB' and tmp.precisetumor_tmb_status='Pending' then 'Trey investigating'
	WHEN tmp.Biomarker = 'TMB' and tmp.precisetumor_tmb_status='Indeterminate' then 'Results not known'
	WHEN tmp.Biomarker = 'TMB' then tmp.precisetumor_tmb_status*/
	WHEN tmp.Biomarker = 'MSI' then tmp.precisetumor_msi_status
	WHEN tmp.Biomarker = 'PDL1' then tmp.precisetumor_pdl1_status
	WHEN tmp.Biomarker = 'TMB' then tmp.precisetumor_tmb_status
	ELSE '' END  as RawResult
,CASE 
	--WHEN 'Unable to Analyze' in (tmp.mychoice_hrd_status,tmp.mychoice_gis_status) then 'Not reported by lab'
	--WHEN 'Inconclusive' in (tmp.mychoice_hrd_status,tmp.mychoice_gis_status) then 'Not detected'
	--WHEN tmp.Biomarker = 'HRD' THEN tmp.mychoice_hrd_status
	--WHEN tmp.Biomarker = 'GIS' THEN tmp.mychoice_gis_status
	--WHEN tmp.Biomarker = 'BRCA1' and tmp.mychoice_tumor_mutation_brca1_brca2_genes like '%BRCA%' Then 'Detected'
	--WHEN tmp.Biomarker = 'BRCA1' then tmp.mychoice_tumor_mutation_brca1_brca2_genes
	--WHEN tmp.Biomarker = 'BRCA2' and tmp.mychoice_tumor_mutation_brca1_brca2_genes like '%BRCA%' Then 'Detected'
	--WHEN tmp.Biomarker = 'BRCA2' then tmp.mychoice_tumor_mutation_brca1_brca2_genes
	--WHEN tt.order_subtype = 'Myriad Precise - Tumor test' and 'Expression' in (tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status) Then 'Detected'
	--WHEN tt.order_subtype = 'Myriad Precise - Tumor test' and 'High' in (tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status) Then 'HIGH'
	--WHEN tt.order_subtype = 'Myriad Precise - Tumor test' and 'Pending' in (tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status) Then 'TBD'
	--WHEN tt.order_subtype = 'Myriad Precise - Tumor test' and 'Not Performed' in (tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status) Then 'Test not performed'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='Positive' then 'Detected'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='High' then 'High'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='Indeterminate' then 'Results not known'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='Deleterious' then 'Detected'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='Stable' then 'Stable'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status = 'negative' then 'negative'
	WHEN tmp.Biomarker = 'MSI'  and len(tmp.precisetumor_msi_status)>0 then 'Mapping Needed'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='High' then 'High'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='No Expression' then 'Not Detected'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Expression' then 'Detected'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Indeterminate' then 'Results not known'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Insufficient' then 'Testing not performed'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Missing Data' then 'Trey investigating'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Negative' then 'Not Detected'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Not Performed' then 'Testing not performed'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Pending' then 'Trey investigating'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Positive' then 'Detected'
	WHEN tmp.Biomarker = 'TMB' and tmp.precisetumor_tmb_status='Pending' then 'Trey investigating'
	WHEN tmp.Biomarker = 'TMB' and tmp.precisetumor_tmb_status='Indeterminate' then 'Results not known'
	WHEN tmp.Biomarker = 'TMB' then tmp.precisetumor_tmb_status
	ELSE '' END  as RawResult_txopm
,CASE 
	--WHEN 'Unable to Analyze' in (tmp.mychoice_hrd_status,tmp.mychoice_gis_status) then 'Not reported by lab'
	--WHEN 'Inconclusive' in (tmp.mychoice_hrd_status,tmp.mychoice_gis_status) then 'Not detected'
	--WHEN tmp.Biomarker = 'HRD' THEN tmp.mychoice_hrd_status
	--WHEN tmp.Biomarker = 'GIS' THEN tmp.mychoice_gis_status
	--WHEN tmp.Biomarker = 'BRCA1' and tmp.mychoice_tumor_mutation_brca1_brca2_genes like '%BRCA%' Then 'Detected'
	--WHEN tmp.Biomarker = 'BRCA1' then tmp.mychoice_tumor_mutation_brca1_brca2_genes
	--WHEN tmp.Biomarker = 'BRCA2' and tmp.mychoice_tumor_mutation_brca1_brca2_genes like '%BRCA%' Then 'Detected'
	--WHEN tmp.Biomarker = 'BRCA2' then tmp.mychoice_tumor_mutation_brca1_brca2_genes
	--WHEN tt.order_subtype = 'Myriad Precise - Tumor test' and 'Expression' in (tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status) Then 'Detected'
	--WHEN tt.order_subtype = 'Myriad Precise - Tumor test' and 'High' in (tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status) Then 'HIGH'
	--WHEN tt.order_subtype = 'Myriad Precise - Tumor test' and 'Pending' in (tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status) Then 'TBD'
	--WHEN tt.order_subtype = 'Myriad Precise - Tumor test' and 'Not Performed' in (tmp.precisetumor_msi_status,tmp.precisetumor_pdl1_status,tmp.precisetumor_tmb_status) Then 'Test not performed'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='Positive' then 'Detected'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='High' then 'High'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='Indeterminate' then 'Results not known'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='Deleterious' then 'Detected'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status ='Stable' then 'Stable'
	WHEN tmp.Biomarker = 'MSI' and tmp.precisetumor_msi_status = 'negative' then 'negative'
	WHEN tmp.Biomarker = 'MSI'  and len(tmp.precisetumor_msi_status)>0 then 'Mapping Needed'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='High' then 'High'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='No Expression' then 'Not Detected'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Expression' then 'Detected'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Indeterminate' then 'Results not known'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Insufficient' then 'Testing not performed'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Missing Data' then 'Trey investigating'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Negative' then 'Not Detected'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Not Performed' then 'Testing not performed'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Pending' then 'Trey investigating'
	WHEN tmp.Biomarker = 'PDL1' and tmp.precisetumor_pdl1_status='Positive' then 'Detected'
	WHEN tmp.Biomarker = 'TMB' and tmp.precisetumor_tmb_status='Pending' then 'Trey investigating'
	WHEN tmp.Biomarker = 'TMB' and tmp.precisetumor_tmb_status='Indeterminate' then 'Results not known'
	WHEN tmp.Biomarker = 'TMB' then tmp.precisetumor_tmb_status
	ELSE '' END  as RawResult_Viz_txopm
,Case
	WHEN ptv.precise_tumor_reported_variant_name like 'c.%' and CHARINDEX('(',ptv.precise_tumor_reported_variant_name)>1 then left(tmp.mychoice_tumor_mutation_brca1_brca2_variants,charindex('(',tmp.mychoice_tumor_mutation_brca1_brca2_variants))
	WHEN ptv.precise_tumor_reported_variant_name like ('c.%') then ptv.precise_tumor_reported_variant_name
	ELSE cast(NULL as varchar)
 End as DNAAlteration
,Case
	WHEN ptv.precise_tumor_reported_variant_name like 'c.%' and CHARINDEX('(',ptv.precise_tumor_reported_variant_name)>1 then left(tmp.mychoice_tumor_mutation_brca1_brca2_variants,charindex('(',tmp.mychoice_tumor_mutation_brca1_brca2_variants))
	WHEN ptv.precise_tumor_reported_variant_name like ('c.%') then ptv.precise_tumor_reported_variant_name
	ELSE cast(NULL as varchar)
 End  as DNAAlteration_txopm
,Case
    WHEN charindex('(p.',ptv.precise_tumor_reported_variant_name)>0  then REPLACE(Right(ptv.precise_tumor_reported_variant_name,len(ptv.precise_tumor_reported_variant_name)-charindex('(p.',ptv.precise_tumor_reported_variant_name)),')','')
	ELSE cast(NULL as varchar)
 End as ProteinAlteration
,cast(NULL as varchar) as ProteinAlteration_3lc_txopm
,cast(NULL as varchar) as ProteinAlteration_1LC_txopm
,'Somatic' as VariantOrigin
,cast(NULL as varchar) ClinicalSignificance
,precise_tumor_reported_variant_class as ClinicalTier
,cast(NULL as varchar) as ClinicalTier_LOE
,cast(NULL as varchar) ClinicalSignificance_txopm
,ptv.[precise_tumor_reported_variant_class]  ClinicalTier_txopm
,cast(NULL as varchar(max)) as Interpretation
,CASE when ptv.precise_tumor_reported_variant_name like '%Fusion%' then 'Fusion'
 WHEN ptv.precise_tumor_reported_variant_name like '%Copy Number Gain%' then 'Copy Number Gain'
 ELSE cast(NULL as varchar) END as VariantType
--,Case when ptv.precise_tumor_reported_variant_name like '%Fusion%' then 'Fusion'
-- WHEN ptv.precise_tumor_reported_variant_name like '%Copy Number Gain%' then uV.VariantType_txopm
-- ELSE cast(NULL as varchar) END as VariantType_txopm
,cast(NULL as varchar) VariantType_txopm
,Case when ptv.precise_tumor_reported_variant_name like '%Fusion%' or ptv.precise_tumor_reported_variant_name like '%Copy Number Gain%' then ptv.precise_tumor_reported_variant_name
 ELSE cast(NULL as varchar) END as VariantDescription
--,Case when ptv.precise_tumor_reported_variant_name like '%Fusion%' or ptv.precise_tumor_reported_variant_name like '%Copy Number Gain%' then uv.VariantDescription_Txopm
-- ELSE cast(NULL as varchar) END as VariantDescription_txopm
,cast(NULL as varchar) as VariantDescription_txopm
,cast(NULL as varchar) as ReadDepth
,cast(NULL as varchar) as AlleleFrequency
,cast(NULL as varchar) as StartPosition_txopm
,cast(NULL as varchar) as StopPosition_txopm
,cast(NULL as varchar) as ReferenceAllele
,cast(NULL as varchar) as VariantAllele
,cast(NULL as varchar) as Position
,cast(NULL as varchar) as Exon
,cast(NULL as varchar) as TMB_Tumor_Fraction
,cast(NULL as varchar) as TMB_Change_Per_MB
,cast(NULL as varchar) as MSI_Protein_Change
,cast(NULL as varchar) as IHC_PositiveScore
,cast(NULL as varchar) as IHC_TumorPurportionScore
,cast(NULL as varchar) as IHC_PercentImmuneCellStaining
,cast(NULL as varchar) as IHC_PercentTumorCellStaining
,CASE WHEN tt.[endopredict_clin_risk_low high] IS NOT Null and tt.[endopredict_clin_risk_low high]<>'' THEN 'Endopredict Clin Risk Low High' else '' END as AdditionalTestResult_1_Measure
,tt.[endopredict_clin_risk_low high] as AdditionalTestResult_1_Value
,CASE WHEN tt.[endopredict_ten_year_distant_recurrence_risk] is not Null and tt.[endopredict_ten_year_distant_recurrence_risk] <> '' then 'Endoprdict ten year distant recurrance risk' else '' end as AdditionalTestResult_2_Measure
,tt.[endopredict_ten_year_distant_recurrence_risk] as AdditionalTestResult_2_Value
,Case when tt.endopredict_molecular_score is not Null and tt.endopredict_molecular_score<>'' then 'Endopredict Molecular Score' else '' end  as AdditionalTestResult_3_Measure
,tt.endopredict_molecular_score as AdditionalTestResult_3_Value
,Case when tt.endopredict_epclin_risk_score is not Null and tt.endopredict_epclin_risk_score <> '' then 'Endopredict Epiclin Risk Score' else '' end as AdditionalTestResult_4_Measure
,tt.endopredict_epclin_risk_score as AdditionalTestResult_4_Value
,cast(NULL as varchar) as AdditionalTestResult_5_Measure
,cast(NULL as varchar) as AdditionalTestResult_5_Value
,cast(NULL as varchar) as AdditionalTestResult_6_Measure
,cast(NULL as varchar) as AdditionalTestResult_6_Value
,cast(NULL as varchar) as AdditionalTestResult_7_Measure
,cast(NULL as varchar) as AdditionalTestResult_7_Value
,cast(NULL as varchar) as TranscriptID
,cast(NULL as varchar) as Protein_id
,cast(NULL as varchar) as Chromosome
,cast(NULL as varchar) as ReferenceGenome
,cast(NULL as varchar) as Methodology
,'NGS' as Technology
,'NGS' as Technology_txopm
,cast(NULL as varchar) as SpecimenSite_normal
,tt.tumor_specimen_site as SpecimenSite_Tumor
,cast(NULL as varchar) as SpecimenSite_normal_txopm
,cast(NULL as varchar) as SpecimenSite_Tumor_txopm
,cast(NULL as varchar) as SpecimenType_Normal
,cast(NULL as varchar) as SpecimenType_Tumor
,cast(NULL as varchar) as SpecimenType_Normal_txopm
,cast(NULL as varchar) as SpecimenType_Tumor_txopm
,cast(NULL as varchar) as SpecimenID_Normal
,cast(NULL as varchar) as SpecimenID_Tumor
,cast(NULL as varchar) ProvID
,cast(NULL as varchar) as OrderingPhysicianNPI
,cast(NULL as varchar) as OrderingPhysicianFullName_txopm
,tt.ordering_provider_name as OrderingPhysicianFullName
,cast(NULL as varchar) as OrderingPhysicianLastName
,cast(NULL as varchar) as orderingPhysicianFirstName
,cast(NULL as varchar) as OrderingPhysicianMiddleName
,cast(NULL as varchar) as referringPhysician_MDWID
,cast(NULL as varchar) as referringPhysicianNPI
,cast(NULL as varchar) as ReferringPhysicianFullName_txopm
,cast(NULL as varchar) as ReferringPhysicianFullName
,cast(NULL as varchar) as ReferringPhysicianLastName
,cast(NULL as varchar) as ReferringPhysicianFirstName
,cast(NULL as varchar) as ReferringPhysicianMiddleName
,tt.Ordering_Provider_institution_Name as LocationName
,cast(NULL as varchar) as LocationZip
,cast(NULL as varchar) as LocationIKM
,cast(NULL as varchar) as BenefitDrugs
,cast(NULL as varchar) as LackofBenefitDrugs
,cast(NULL as varchar) as Notes_txopm
,cast(NULL as varchar) as Pat_MDWID
,tt.patient_last_name+','+tt.patient_first_name+'-'+CONVERT(VARCHAR(8),CAST(tt.patient_date_of_birth as Date),112) as PatientKey
,tt.patient_Last_Name+','+tt.patient_first_name+'-'+CONVERT(VARCHAR(8),CAST(tt.patient_date_of_birth as Date),112) as PatientKeywMiddleName
,CONVERT(VARCHAR(8),getdate(),112) as LoadID
,Cast(tt.Data_Provided_Date as Date) as Staging_Load_Name
,tt.FilePath as Staging_file_Name
from br.Myriad_Tumor_Test tt
left join #BiomarkerBreakout2 tmp on tt.myriad_test_id=tmp.myriad_test_id
INNER JOIN br.Myriad_Precise_Tumor_Variant ptv on tt.myriad_test_id=ptv.myriad_test_id
WHERE NOT (tT.patient_first_name is Null or tt.patient_first_name='' or tt.patient_last_name is Null or tt.patient_last_name=''
or tt.patient_date_of_birth is Null or cast(tt.patient_date_of_birth as date)< '1/2/1900' or isdate(tt.patient_date_of_birth)=0)


--update si.MDW_Std_MyriadPreciseTumor
--set ProteinAlteration_1LC_txopm=
--replace(case when(ProteinAlteration like '[A-Z][0-9]%[A-Z]' breastor ProteinAlteration like '[A-Z][0-9]%*')then concat('p.',ProteinAlteration)
--when(ProteinAlteration like 'p.%')then ProteinAlteration
--end,'X','*') where ProteinAlteration_1LC_txopm is cast(NULL as varchar)

--update si.MDW_Std_MyriadPreciseTumor
--set ProteinAlteration_3LC_txopm=
--Green_Hornet.dbo.Convert_1LC_3LC_Protein_txopm(ProteinAlteration_1LC_txopm)
--where len(ProteinAlteration_1LC_txopm)<14 --and  Staging_load_date=(select max(Staging_load_date) from Green_Hornet.dbo.Caris_Daily_Refresh) --and  len(ProteinAlteration_3LC_txopm)=0

