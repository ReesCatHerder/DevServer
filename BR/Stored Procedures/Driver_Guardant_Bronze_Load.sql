-- =============================================
-- Author:		Rees	
-- Create date: 2/3/2026
-- Description:	Load Data from XML DB to Bronze layer
-- =============================================
CREATE PROCEDURE [BR].[Driver_Guardant_Bronze_Load]
	-- Add the parameters for the stored procedure here
	
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

--Step 0 Truncate tables **replaced with determining last load date)
Declare @maxload Date
Set @maxload = (Select Max(Cast(ETL_Loaded_At_UTC as Date)) from br.Guardant_Report_Table)
--Truncate Table br.Guardant_Biomarkers
--Truncate Table br.Guardant_Gene
--Truncate Table br.Guardant_Report_Definition
--Truncate Table br.Guardant_Report_References
--Truncate Table br.Guardant_Report_table
--Truncate Table br.Guardant_Trm_data
--Truncate Table br.Guardant_Clinical_Trials
--Truncate table br.Guardant_Therapy_Treatment

--Step 1 Load Report level



Insert into br.Guardant_Report_Table

Select Distinct
RA.report_id,
RA.accession_id,
AR.name,
AR.phone,
AR.fax,
C.name,
C.phone,
C.fax,
I.description,
P.mrn,
P.first_name,
P.last_name,
P.dob,
P.gender,
DR.npi,
DR.first_name,
DR.last_name,
DR.phone,
DR.fax,
RA.description,
RA.processing_site_name,
RA.processing_site_info,
RA.test_site_name,
RA.test_site_info,
RM.accession_date,
RM.report_number,
RM.report_date,
RM.report_revision_date,
RM.report_version,
RM.export_version,
RM.status,
RM.reviewer,
RM.sample_id,
RM.specimen,
RM.test_name,
RM.tx,
RM.test_result_name,
RM.test_result_value,
RM.test_result_display_value,
RM.alteration_detected,
RM.clinically_significant,
RM.collection_date,
RM.receive_date,
RM.surgery_date,
RM.baseline_date,
RM.timepoint,
RM.barcode,
RM.comment,
TS.name,
TS.director,
TS.clia,
TS.cap,
TS.address1,
Ts.city,
TS.state,
TS.postal_code,
TS.country,
ICD.icd_code,
'','','','',
Dx.Name,
RM.etl_run_id,
RM.source_file,
RM.etl_loaded_at_utc,
RM.file_path
From MDW_XML_Staging.Guardant.report_about RA
Left Join MDW_XML_Staging.Guardant.additional_recipient AR on RA.report_id=AR.report_id
Left Join MDW_XML_Staging.Guardant.interpretation I on RA.report_id=I.report_id
Left Join MDW_XML_Staging.Guardant.patient P on P.report_id=RA.report_id
Left Join MDW_XML_Staging.Guardant.physician Dr on RA.report_id=Dr.report_id
Left Join MDW_XML_Staging.Guardant.report_Master RM on RA.report_id=RM.report_id
Left Join MDW_XML_Staging.Guardant.test_site TS on RA.report_id=TS.report_id
Left Join MDW_XML_Staging.Guardant.icd_code ICD on RA.report_id=ICD.report_id
Left Join MDW_XML_Staging.Guardant.disease Dx on RA.report_id=Dx.report_id
Left Join MDW_XML_Staging.Guardant.client C on RA.report_id=C.report_id
Where Cast(RA.etl_loaded_at_utc as Date)>@maxload
/***********************************************************************************************/
--Step 2 Load References
--Add Accession # and Gene/biomarker to properly align.
INSERT INTO BR.guardant_Report_References
SELECT DISTINCT 
Ra.report_id,
RA.accession_id,
REF.title,
REF.journal,
Ref.year,
Ref.issue,
REF.page,
REF.authors
From MDW_XML_Staging.Guardant.report_about RA
Left Join MDW_XML_Staging.Guardant.reference REF on RA.report_id=REF.report_id
Where Cast(RA.etl_loaded_at_utc as Date)>@maxload
/**************************************************************************************************/
--Step 3 Load Definitions
INSERT INTO BR.guardant_Report_Definition
SELECT DISTINCT 
RA.report_id,
RA.Accession_ID,
LEFT (RM.source_file,Charindex('-',RM.source_file)-1),
DEF.term,
DEF.description,
ML.description,
P.description
From MDW_XML_Staging.Guardant.report_about RA
INNER JOIN MDW_XML_Staging.Guardant.report_master RM on RA.report_id=RM.report_id
Left Join MDW_XML_Staging.Guardant.definition DEF on RA.report_id=DEF.report_id
Left Join MDW_XML_Staging.Guardant.Method_and_Limitations ML on RA.report_id=ML.report_id
Left Join MDW_XML_Staging.Guardant.method_and_limitations_coverage_region P on P.report_id=RA.report_id
Where Cast(RA.etl_loaded_at_utc as Date)>@maxload
/************************************************************************************************/
--Step 4 Load TRM

INSERT INTO BR.guardant_trm_Data
SELECT DISTINCT 
RA.report_id,
RA.accession_id,
ttt.timepoint_seq,
ttt.collection_date,
ttt.report_date,
ttt.name,
ttt.description,
ttt.frequency,
ttt.value,
ttt.weeks_since_surgery_date,
tt.trendline_seq,
tt.gene,
tt.type
From MDW_XML_Staging.Guardant.report_about RA
LEFT Join MDW_XML_Staging.Guardant.trm_trendline tt on RA.report_id=tt.report_id
Left Join MDW_XML_Staging.Guardant.trm_trendline_timepoint ttt on tt.trendline_id=ttt.trendline_id
Where Cast(RA.etl_loaded_at_utc as Date)>@maxload
/*****************************************************************************************************/
--Step 5 Biomarkers
INSERT INTO BR.guardant_Biomarkers
SELECT DISTINCT 
RA.report_id,
RA.accession_id,
BIO.biomarker_seq,
BIO.name,
BIO.type,
Bio.category,
BIO.detected,
BIO.score,
BIO.value,
BIO.units,
BIO.description,
BIO.categorical_call,
BT.tier,
BT.trial_available,
BTAT.name,
BTAT.tag,
BTBS.content,
BTBS.incidence,
BTBS.molecular_function,
BTCR.drug_resistance,
BTCR.drug_sensitivity,
BTCR.role_in_disease,
BTCT.trial_seq,
BTCT.trial_id,
BTCT.title,
BTCT.phase,
BTCT.contact,
BTCTS.trial_id,
BTCTS.site_seq,
BTCTS.center,
BTCTS.investigator,
BTCTS.contact,
BTCTS.prioritization,
BTCTS.status,
BTCTS.city,
BTCTS.state,
BTCTS.postal_code,
BTCTS.country,
BWT.status,
BWT.disease_category,
BWT.gene_set,
BWT.is_evaluable,
BWT.is_therapy_eligible,
BWT.negative_probability,
BWT.negative_probability_confidence,
BWT.negative_probability_name,
BWT.negative_probability_percent,
BWT.negative_probability_percent_confidence,
BWT.negative_probability_raw,
BWTV.tag,
BWTV.variant,
P.Value
From MDW_XML_Staging.Guardant.report_about RA
LEFT Join MDW_XML_Staging.Guardant.biomarker Bio on RA.report_id=Bio.report_id
Left Join MDW_XML_Staging.Guardant.biomarker_treatment BT on Bio.biomarker_id=BT.biomarker_id
LEFT JOIN MDW_XML_Staging.Guardant.biomarker_treatment_approved_therapy BTAT on BTAT.biomarker_id=Bio.biomarker_id
LEFT JOIN MDW_XML_Staging.Guardant.biomarker_treatment_biological_significance BTBS on BTBS.biomarker_id=Bio.biomarker_id
LEFT JOIN MDW_XML_Staging.Guardant.biomarker_treatment_clinical_relevance BTCR on BTCR.biomarker_id=Bio.biomarker_id
LEFT JOIN MDW_XML_Staging.Guardant.biomarker_treatment_clinical_trial BTCT on BTCT.biomarker_id=Bio.biomarker_id
LEFT JOIN MDW_XML_Staging.Guardant.biomarker_treatment_clinical_trial_site BTCTS on BTCTS.biomarker_id=Bio.biomarker_id
LEFT JOIN MDW_XML_Staging.Guardant.biomarker_wild_type BWT on BWT.biomarker_id=BIO.biomarker_id
LEFT JOIN MDW_XML_Staging.Guardant.biomarker_wild_type_variant BWTV on BWTV.biomarker_id=bio.biomarker_id
LEFT JOIN MDW_XML_Staging.Guardant.biomarker_treatment_therapy BTT on BTT.biomarker_id=Bio.biomarker_id
LEFT JOIN MDW_XML_Staging.Guardant.biomarker_treatment_other_therapy BToT on BToT.biomarker_id=bio.biomarker_id
LEFT JOIN MDW_XML_Staging.Guardant.PDL1 P on P.report_id=RA.report_id
Where Cast(RA.etl_loaded_at_utc as Date)>@maxload
/*****************************************************************************************************************/
--Step 6 Load Gene
INSERT INTO BR.guardant_Gene
SELECT DISTINCT 
RA.report_id,
RA.accession_id,
G.gene_name,
G.category,
G.dna,
G.rna,
G.protein,
A.alt_seq,
A.name,
A.gene,
A.type,
A.value,
A.method,
A.detected,
A.description,
A.germline,
A.Chip,
A.synonymous,
CNV.amplification,
CNV.copy_number,
AD.alteration_deletion_id,
AD.mutant_allele_status,
ADF.cfdna_percentage,
ADF.chromosome,
ADF.gene,
ADF.position,
ADF.downstream_chromosome,
ADF.downstream_gene,
ADF.downstream_position,
ADF.exon,
ADF.somatic_call,
FUS.cfdna_percentage,
FUS.chromosome,
FUS.gene,
FUS.position,
FUS.downstream_chromosome,
FUS.downstream_gene,
FUS.downstream_position,
FUs.exon,
IND.amino_acid_mutation,
IND.cdna,
IND.cfdna_percentage,
IND.chromosome,
IND.exon,
INd.length,
IND.nucleotide_mutation,
IND.position,
IND.reporting_category,
IND.somatic_call,
IND.splice_effect,
IND.transcript_id,
ARES.chromosome_a,
ARES.chromosome_b,
ARES.gene_a,
ARES.gene_b,
ARES.position_a,
ARES.position_b,
ARES.exon_a,
ARES.exon_b,
ARES.transcripts_per_million,
RFUS.chromosome,
RFUS.chromosome_a,
RFUS.chromosome_b,
RFUS.gene,
RFUS.gene_a,
RFUS.gene_b,
RFUS.position,
RFUS.position_a,
RFUS.position_b,
RFUS.exon,
RFUS.exon_a,
RFUS.exon_b,
RFUS.downstream_chromosome,
RFUS.downstream_gene,
RFUS.downstream_position,
RFUS.downstream_exon,
RFUS.transcripts_per_million,
ASM.call,
SNV.amino_acid_mutation,
SNV.cdna,
SNV.cfdna_percentage,
SNV.chromosome,
SNV.exon,
SNV.nucleotide_mutation,
SNV.position,
SNV.reporting_category,
SNV.somatic_call,
SNV.splice_effect,
SNV.transcript_id,
ATr.tier,
ATr.trial_available,
ATr.therapeutic_resistance,
ATr.VUS,
ApT.name,
ApT.tag,
ATBS.content,
ATBS.incidence,
ATBS.molecular_function,
ATCR.drug_resistance,
ATCR.drug_sensitivity,
ATCR.role_in_disease
From MDW_XML_Staging.Guardant.report_about RA
left join MDW_XML_Staging.Guardant.gene G on RA.report_id=G.report_id
left join MDW_XML_Staging.Guardant.alteration A on A.Gene=G.gene_name and A.report_id=G.report_id
left join MDW_XML_Staging.Guardant.alteration_cnv CNV on CNV.alteration_id=a.alteration_id
left join MDW_XML_Staging.Guardant.alteration_deletion AD on AD.alteration_id=A.alteration_id
left join MDW_XML_Staging.Guardant.alteration_denovo_fusion ADF on ADF.alteration_id=a.alteration_id
left join MDW_XML_Staging.Guardant.alteration_fusion FUS on FUS.alteration_id=A.alteration_id
left join MDW_XML_Staging.Guardant.alteration_indel IND on IND.alteration_id=A.alteration_id
left join MDW_XML_Staging.Guardant.alteration_rna_exon_skipping ARES on ARES.alteration_id=A.alteration_id
left join MDW_XML_Staging.Guardant.alteration_rna_fusion RFUS on RFUS.alteration_id=A.alteration_id
left join MDW_XML_Staging.Guardant.alteration_single_methyl asm on asm.alteration_id=a.alteration_id
left join MDW_XML_Staging.Guardant.alteration_snv SNV on SNV.alteration_id=a.alteration_id
left join MDW_XML_Staging.Guardant.alteration_treatment ATr on ATr.alteration_id=A.alteration_id
left join MDW_XML_Staging.Guardant.alteration_treatment_approved_therapy ApT on Apt.alteration_id=a.alteration_id
left join MDW_XML_Staging.Guardant.alteration_treatment_biological_significance ATBS on ATBS.alteration_id=a.alteration_id
left join MDW_XML_Staging.Guardant.alteration_treatment_clinical_relevance ATCR on ATCR.alteration_id=a.alteration_id
Where Cast(RA.etl_loaded_at_utc as Date)>@maxload
/*****************************************************************************************************************/
--Step 7 Load Clinical_Trials
INSERT INTO br.guardant_clinical_trials
Select Distinct
RA.report_id,
RA.accession_id,
A.gene,
trial_seq,
ATCT.trial_id,
title,
phase,
ATCT.contact,
ATCS.trial_id,
ATCS.site_seq,
ATCS.Center,
ATCS.investigator,
AtCS.contact,
ATCS.prioritization,
ATCS.status,
ATCS.City,
ATCS.State,
ATCS.postal_code,
ATCS.country
From MDW_XML_Staging.Guardant.report_about RA
INNER JOIN MDW_XML_Staging.Guardant.Alteration A on Ra.Accession_ID=A.accession_id
Inner join MDW_XML_Staging.Guardant.alteration_treatment_clinical_trial ATCT on ATCT.alteration_id=a.alteration_id 
Inner join MDW_XML_Staging.Guardant.alteration_treatment_clinical_trial_site ATCS on ATCS.alteration_id=A.alteration_id and ATCT.accession_id=atcs.accession_id and atct.trial_id=atcs.trial_id
Where Cast(RA.etl_loaded_at_utc as Date)>@maxload
/*****************************************************************************************************************/
--Step 8 Load Clinical_Treatment_Therapies
INSERT INTO BR.Guardant_Therapy_Treatment
Select 
RA.report_id,
RA.accession_id,
A.Gene,
ATOT.Name,
ATot.Tag,
ATT.drug,
ATT.trade_name,
ATT.disease,
ATT.status,
ATT.rationale,
att.other_diseases,
Att.other_status
From MDW_XML_Staging.Guardant.report_about RA
INNER JOIN MDW_XML_Staging.Guardant.Alteration A on Ra.Accession_ID=A.accession_id
INNER join MDW_XML_Staging.Guardant.alteration_treatment_therapy ATT on ATT.alteration_id=A.alteration_id and att.accession_id=a.accession_id
LEFT join MDW_XML_Staging.Guardant.alteration_treatment_other_therapy AToT on ATot.alteration_id=A.alteration_id and atot.accession_id=a.accession_id
Where Cast(RA.etl_loaded_at_utc as Date)>@maxload
END
