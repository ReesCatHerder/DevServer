


CREATE proc [BR].[Promote_Prod_IKM]
as
/*
Modifided By: SOM
Modified Date: 10/16/2025
Modifications: OPtimized Query, Standard Format Implementation,Created Index on Joining Keys,Removed OrderingPhysician_MDWID Mapping to removed redundency.
*/

---Cleanup Biomarkers
drop table if exists #clean_Biomarker
select distinct ltrim(rtrim(replace(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(
            REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(
            REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(
                LOWER(pri.INFERENCEGROUPDISPLAYNAME),
                ' status', NULL), ' result', NULL), ' value', NULL), ' test result', NULL), 
                ' gene', NULL), ' mutation', NULL), ' rearrangement', NULL), 
                ' expression', NULL), ' testing', NULL), ' test', NULL),
                ' panel', NULL), ' overexpression', NULL), ' translocation', NULL), 
                ' by ihc', NULL), ' by ish', NULL), ' via ngs', NULL), ' via ish', NULL), 
                ' via ngs, ish, etc.', NULL), ' via ish, ngs, etc.', NULL),
                '(fish)', NULL), '(cps)', NULL), '(her2)', NULL), 
                '(folate receptor alpha)', NULL), '(estrogen receptor 1)', NULL),
                '[apl subtype]', NULL), '[mlt3-mll]', NULL), '[pml-rara]', NULL),
                '[ews and erg]', NULL), '[ews and fli-1]', NULL), '[tel-aml1 gene]', NULL),
                '[mlt3-mll]', NULL)))Biomarker,pri.INFERENCEGROUPDISPLAYNAME into #clean_Biomarker from Ontada_Incremental.Reporting.pat_regimen_inference pri (nolock)
where pri.INFERENCEGROUPDISPLAYNAME in ('AFP Result','AKT1 gene status','AKT1 status','ALK','ALK (FISH)','ALK rearrangement status','ANA Result',
'BCL2 Gene Rearrangement','BCL6 Gene Rearrangement','BCR-ABL Translocation','BRAF Mutation','BRAF status',
'BRAF V600 status','BRAF V600E status','BRAF-V600E Mutation','BRCA Panel','BRCA1','BRCA1 mutation status',
'BRCA2','BRCA2 mutation status','C-KIT Mutation','c-Met overexpression status','CALR Mutation','CD20 Result',
'CD30 Result','CD38 Result','CEBPA Mutation','Classical TP53 status','CLDN18.2 expression','CTNNB1 Mutation',
'del(11q)','del(13)','del(13q)','del(17)','del(17p)','del(17p)/TP53 mutation','del(5q)','Deletion of 17p / mut TP53',
'E255K/V Mutations (any)','EGFR Expression','EGFR sensitizing mutation type','EGFR status','ER Status','ER-Allred',
'ERBB2 (HER2)','ERBB2 (HER2) mutation status','ERBB2 (HER2) mutation testing result','ESR Range',
'ESR1 (estrogen receptor 1) mutation','ESR1 mutation','Estrogen receptor 1 (ESR1) status',
'F317L/V/I/C Mutations (any)','F359V/C/I Mutations (any)','FGFR 1-4 status','FGFR1-4 status','FGFR2 Gene','FGFR2 status',
'FGFR3 Gene','FGFR3 status','FLT3-ITD Gene Mutation','FLT3-TDK Gene Mutation','FLT3-TKD Gene Mutation',
'Folate receptor alpha (FOLR1) expression','FOLR1 (Folate receptor alpha)','FOLR1 (Folate receptor alpha) expression',
'FOLR1 expression','Germline BRCA1 status','Germline BRCA2 status','Germline PALB2 status','Germline RET Oncogene Mutation',
'HER-2/neu Status','HER-2/neu Value-IHC','HER-2/neu Value-ISH','HER2 by IHC','HER2 by ISH','HER2 by ISH or NGS',
'HER2 status','HER2/neu (IHC) results','HER2/neu results','HER2/neu results (via NGS, ISH, etc.)','HLA-A*02:01',
'Homologous recombination (HR) status','HPV','HR status','HRD status','HRR / HRD mutation status (other than BRCA1/2 positive)',
'HRR mutation','IDH1 Gene Mutation','IDH2 Gene Mutation','IGHV Expression','JAK2 Mutation','Ki-67 LI Status','KIT Mutation',
'KIT status','KRAS gene','KRAS Mutation','KRAS status','KRAS test results','LVSI status',
'MET exon 14 skipping status','MET gene mutation','Microsatellite Instability (MSI)','Microsatellite instability (MSI) status',
'Mismatch Repair (MMR)','Mismatch Repair (MMR) status','MMR (Mismatch Repair)','MPL Mutation','MSI (Microsatellite Instability)',
'NPM1 mutation','NRAS Mutation','NRAS status','NRG1 fusion status','NTRK Gene Fusion Status','NTRK1/2/3 gene fusion status',
'PALB2 gene','PALB2 status','PD-L1','PD-L1 (CPS)','PD-L1 status','PDGFR-B Gene Rearrangements','PDGFRA mutation',
'PIK3CA gene','PIK3CA status','POLD1 mutation','POLD1 status with ultra-hypermutated phenotype','POLD1 test status',
'POLE mutation','POLE status with ultra-hypermutated phenotype','POLE test status','PR Status','PSA','PT Result (sec)',
'PTEN alteration status','PTEN gene status','RET fusion status','RET gene fusion status','RET gene mutation','RF Result',
'ROS1 fusion status','ROS1 Gene','ROS1 gene rearrangement testing result','Somatic BRCA1 status','Somatic BRCA2 status',
'SSTR Expression','t(1;19)(q23;p13.3)[E2A-PBX1 Gene]','t(1;22)(p13;q13)[RBM15-MLK1]','t(11;14)','t(11;17)',
't(11;22)(q24;q12) [EWS and FLI-1]','t(11q;v)','t(12;21) (p13;q22)[TEL-AML1 Gene]','t(14;16)','t(14;20)',
't(15;17)(q22;q12)  [APL subtype]','t(15;17)(q22;q12)[APL subtype][PML-RARA]','t(16;16) (p13.1;q22)[CBFB-MYH11]',
't(21;22)(q22;q12) [EWS and ERG]','t(3.3)(q21q26.2)[RPN1-EVI1]','t(4;14)','t(5;14)(q31;q32)[IL3-IGH Gene]',
't(5q31-33)','t(6;14)','t(6;9)(p23;q34)[DEK-NUP214]','t(8;21)(q22;q22)[RUNX1-RUNX1T1]',
't(9;11)(p22;q23)[MLLT3-MLL]','t(9;22) (q34;q11) [Ph+]','t(v;11q23)[MLL Gene]','T315A Mutation','T315I Mutation',
'TP53','TP53 Gene','Y253H Mutation')
union all
select distinct replace(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(
            REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(
            REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(
                LOWER(ppi.INFERENCEGROUPDISPLAYNAME),
                ' status', NULL), ' result', NULL), ' value', NULL), ' test result', NULL), 
                ' gene', NULL), ' mutation', NULL), ' rearrangement', NULL), 
                ' expression', NULL), ' testing', NULL), ' test', NULL),
                ' panel', NULL), ' overexpression', NULL), ' translocation', NULL), 
                ' by ihc', NULL), ' by ish', NULL), ' via ngs', NULL), ' via ish', NULL), 
                ' via ngs, ish, etc.', NULL), ' via ish, ngs, etc.', NULL),
                '(fish)', NULL), '(cps)', NULL), '(her2)', NULL), 
                '(folate receptor alpha)', NULL), '(estrogen receptor 1)', NULL),
                '[apl subtype]', NULL), '[mlt3-mll]', NULL), '[pml-rara]', NULL),
                '[ews and erg]', NULL), '[ews and fli-1]', NULL), '[tel-aml1 gene]', NULL),
                '[mlt3-mll]', NULL)Biomarker,ppi.INFERENCEGROUPDISPLAYNAME from Ontada_Incremental.Reporting.pat_problem_inference ppi (nolock)
where ppi.INFERENCEGROUPDISPLAYNAME in ('AFP Result','AFP Value','AFP Value-Post-operative','AFP Value-Pre-operative','AKT1 gene status','AKT1 status',
'ALK','ALK (FISH)','ALK rearrangement status','ANA Result','ANA Value (U)','ASCA-IgA Result','ASCA-IgG Result',
'BCL2 Gene Rearrangement','BCL6 Gene Rearrangement','BRAF Mutation','BRAF V600 status','BRAF V600E status',
'BRAF-V600E Mutation','BRCA Panel','BRCA1','BRCA2','C-ANCA Result','C-KIT Mutation','CALR Mutation','CD20 Result',
'CD30 Result','CD38 Result','CEBPA Mutation','CLDN18.2 expression','CRP Range','CTNNB1 Mutation','del(11q)','del(13)',
'del(13q)','del(17)','del(17p)','del(17p)/TP53 mutation','del(5q)','E255K/V Mutations (any)','EGFR Expression','EGFR status',
'ER Status','ER-%','ER-Allred','ERBB2 (HER2)','ERBB2 (HER2) mutation status','ERBB2 (HER2) mutation testing result',
'ESR1 mutation','Estrogen receptor 1 (ESR1) status','F317L/V/I/C Mutations (any)','F359V/C/I Mutations (any)',
'FGFR1-4 status','FGFR2 Gene','FGFR2 status','FGFR3 Gene','FGFR3 status','FLT3-ITD Gene Mutation','FLT3-TDK Gene Mutation',
'FLT3-TKD Gene Mutation','FOLR1 (Folate receptor alpha)','FOLR1 (Folate receptor alpha) expression','FOLR1 expression',
'Germline BRCA1 status','Germline BRCA2 status','Germline PALB2 status','Germline RET Oncogene Mutation',
'Germline VHL (von Hippel Lindau) Alteration Status','HER-2/neu Status','HER-2/neu Value-IHC','HER-2/neu Value-ISH',
'HER-2/neu Value-Other method','HER2 by IHC','HER2 by ISH','HER2 by ISH or NGS','HER2 status',
'HER2/neu results (via NGS, ISH, etc.)','HLA-A*02:01','HPV','HR status','HRD status','HRR mutation','IDH1 Gene Mutation',
'IDH2 Gene Mutation','IGHV Expression','INR Result','INR Value','JAK2 Mutation','Ki-67 LI %','Ki-67 LI Status',
'KIT Immunohistochemistry','KIT Mutation','KIT status','KRAS gene','KRAS Mutation','KRAS status','MET exon 14 skipping status',
'MET gene mutation','Microsatellite instability (MSI) status','Mismatch Repair (MMR) status','MMR (Mismatch Repair)',
'MPL Mutation','MSI (Microsatellite Instability)','NPM1 mutation','NRAS Mutation','NRAS status','NRG1 fusion status',
'NTRK1/2/3 gene fusion status','P-ANCA Result','PALB2 gene','PALB2 status','PD-L1','PD-L1 (CPS)','PD-L1 status',
'PDGFR-B Gene Rearrangements','PDGFRA mutation','PIK3CA gene','PIK3CA status','POLD1 mutation',
'POLD1 status with ultra-hypermutated phenotype','POLE','POLE mutation','POLE status with ultra-hypermutated phenotype',
'PR Status','PR-%','PTEN alteration status','PTEN gene status','RET fusion status','RET gene mutation','ROS1 fusion status',
'ROS1 Gene','Somatic BRCA1 status','Somatic BRCA2 status','t(1;19)(q23;p13.3)[E2A-PBX1 Gene]','t(1;22)(p13;q13)[RBM15-MLK1]',
't(11;14)','t(11;17)','t(11;22)(q24;q12) [EWS and FLI-1]','t(11q;v)','t(12;21) (p13;q22)[TEL-AML1 Gene]','t(14;16)',
't(14;20)','t(15;17)(q22;q12)  [APL subtype]','t(15;17)(q22;q12)[APL subtype][PML-RARA]','t(16;16) (p13.1;q22)[CBFB-MYH11]',
't(21;22)(q22;q12) [EWS and ERG]','t(3.3)(q21q26.2)[RPN1-EVI1]','t(4;14)','t(5;14)(q31;q32)[IL3-IGH Gene]','t(5q31-33)',
't(6;14)','t(6;9)(p23;q34)[DEK-NUP214]','t(8;21)(q22;q22)[RUNX1-RUNX1T1]','t(9;11)(p22;q23)[MLLT3-MLL]',
't(9;22) (q34;q11) [Ph+]','t(v;11q23)[MLL Gene]','T315A Mutation','T315I Mutation','TP53','TP53 Gene','TRK gene',
'V299L Mutation','WT1 Mutation (11p13)','WT2 Mutation (11p15)','Y253H Mutation')

--Column structure is updated according to the Data Dictionary in path:\\10.255.249.30\PM_Data\Precision Medicine BI\12_MDW Refresh\Data Dictionary\MDW_DataDictionary and Layout_072025_V2 1.xlsx
--drop table if exists MDW.SI.MDW_Std_IKM
truncate table MDW.SI.IKM
insert into MDW.SI.IKM
select [ReferenceLab]
      ,[InputFile]
      ,[AccessionNumber]
      ,[AccessionNumber_TXO]
      ,[ReportType]
      ,try_Cast(OrderDate as date) as OrderDate,
try_Cast(OrderDate_txopm as date) as OrderDate_txopm,
try_Cast(CollectionDate_normal as date) as CollectionDate_normal,
try_Cast(CollectionDate_tumor as date) as CollectionDate_tumor,
try_Cast(ReceiveDate_normal as date) as ReceiveDate_normal,
try_Cast(ReceiveDate_tumor as date) as ReceiveDate_tumor,
try_Cast(ApproveDate as date) as ApproveDate,
try_Cast(ReportDate as date) as ReportDate,
try_Cast(ApproveOrReportDate_txopm as date) as ApproveOrReportDate_txopm,
      [PatientFullName_txopm]
      ,[PatientFullName]
      ,[PatientLastName]
      ,[PatientFirstName]
      ,[PatientMiddleName]
      ,[MRN]
      ,[DOB]
      ,[Gender]
      ,[CancerType_txopm]
      ,[Diagnosis]
      ,[DiagnosisCode_txopm]
      ,[Lineage]
      ,[PrimaryTumorSite]
      ,[PanelName]
      ,[TestName]
      ,INFERENCEGROUPDISPLAYNAME [Biomarker]
      ,Null [Biomarker_HUGO_txopm]
      ,Null [BiomarkerType_txopm]
      ,[RawResult]
      ,[RawResult_txopm]
      ,[RawResult_Viz_txopm]
      ,[DNAAlteration]
      ,[DNAAlteration_txopm]
      ,[ProteinAlteration]
      ,[ProteinAlteration_3LC_txopm]
      ,[ProteinAlteration_1LC_txopm]
      ,[VariantOrigin]
      ,[ClinicalSignificance]
      ,[ClinicalTier]
      ,[ClinicalTier_LOE]
      ,[ClinicalSignificance_txopm]
      ,[ClinicalTier_txopm]
      ,[AdditionalTestResult_1_Measure]
      ,[AdditionalTestResult_1_Value]
      ,[AdditionalTestResult_2_Measure]
      ,[AdditionalTestResult_2_Value]
      ,[AdditionalTestResult_3_Measure]
      ,[AdditionalTestResult_3_Value]
      ,[AdditionalTestResult_4_Measure]
      ,[AdditionalTestResult_4_Value]
      ,[AdditionalTestResult_5_Measure]
      ,[AdditionalTestResult_5_Value]
      ,[AdditionalTestResult_6_Measure]
      ,[AdditionalTestResult_6_Value]
      ,[AdditionalTestResult_7_Measure]
      ,[AdditionalTestResult_7_Value]
      ,[Interpretation]
      ,[VariantType]
      ,[VariantType_txopm]
      ,[VariantDescription]
      ,[VariantDescription_txopm]
      ,[ReadDepth]
      ,[AlleleFrequency]
      ,[StartPositon_txopm]
      ,[StopPosition_txopm]
      ,[ReferenceAllele]
      ,[VariantAllele]
      ,[Position]
      ,[Exon]
	  ,NULL TMB_Tumor_Fraction
      ,NULL TMB_Change_Per_MB
      ,NULL MSI_Protein_Change
      ,NULL IHC_PositiveScore
      ,NULL IHC_TumorPurportionScore
      ,NULL IHC_PercentImmuneCellStaining
      ,NULL IHC_PercentTumorCellStaining
	  ,NULL hrdScore
	  ,NULL Percentage_Genome_wide_LOH
      ,[Transcript_ID]
      ,[Protein_ID]
      ,a.[Chromosome]
      ,[ReferenceGenome]
      ,[Methodology]
      ,[Technology]
      ,[Technology_txopm]
      ,[SpecimenSite_normal]
      ,[SpecimenSite_tumor]
	  ,[SpecimenSite_normal_TXOPM]
      ,[SpecimenSite_tumor_TXOPM]
      ,[SpecimenType_normal]
      ,[SpecimenType_tumor]
	  ,NULL SpecimenType_normal_txopm
	  ,NULL SpecimenType_tumor_txopm
      ,NULL[SpecimenID_normal]
      ,NULL[SpecimenID_tumor]
      ,[OrderingPhysicianNPI]
      ,[OrderingPhysicianFullName_txopm]
      ,[OrderingPhysicianFullName]
      ,[OrderingPhysicianLastName]
      ,[OrderingPhysicianFirstName]
      ,[OrderingPhysicianMiddleName]
      ,[ReferringPhysicianNPI]
      ,[ReferringPhysicianFullName_txopm]
      ,[ReferringPhysicianFullName]
      ,[ReferringPhysicianLastName]
      ,[ReferringPhysicianFirstName]
      ,[ReferringPhysicianMiddleName]
      ,[LocationName]
      ,[LocationZip]
      ,[LocationIKM]
      ,[BenefitDrugs]
      ,[LackOfBenefitDrugs]
      ,[Notes_txopm]
      ,[PatientKey]
      ,[PatientKeyMiddlename]
      ,[LoadID]
      ,[Staging_load_date]
      ,[Staging_file_name]
	  ,NULL MDW_PatID 
	 
from
(SELECT NULL ID,'IKM' [ReferenceLab]
      ,NULL[InputFile]
      ,NULL[AccessionNumber]
      ,NULL[AccessionNumber_TXO]
      ,NULL[ReportType]
      ,try_Cast(pri.modifieddate as date) as OrderDate,
try_Cast(Null as date) as OrderDate_txopm,
try_Cast(Null as date) as CollectionDate_normal,
try_Cast(Null as date) as CollectionDate_tumor,
try_Cast(Null as date) as ReceiveDate_normal,
try_Cast(Null as date) as ReceiveDate_tumor,
try_Cast(Null as date) as ApproveDate,
try_Cast(Null as date) as ReportDate,
try_Cast(pri.modifieddate as date) as ApproveOrReportDate_txopm
      ,mp.PatientFullName [PatientFullName_txopm]
      ,mp.PatientFullName [PatientFullName]
      ,mp.[PatientLastName]
      ,mp.[PatientFirstName]
      ,mp.[PatientMiddleName]
      ,mp.[MRN]
      ,mp.DateOfBirth [DOB]
      ,mp.PatientGender [Gender]
      ,NULL[CancerType_txopm]
      ,pp.CONCEPTNAME [Diagnosis]
      ,NULL[DiagnosisCode_txopm]
      ,NULL[Lineage]
      ,NULL[PrimaryTumorSite]
      ,NULL[PanelName]
      ,NULL[TestName]
      ,pri.INFERENCEGROUPDISPLAYNAME,cb.Biomarker
      ,NULL[Biomarker_HUGO_txopm]
      ,NULL[BiomarkerType_txopm]
      ,pri.PREFERREDTERM [RawResult]
      ,NULL[RawResult_txopm]
      ,NULL[RawResult_Viz_txopm]
      ,NULL[DNAAlteration]
      ,NULL[DNAAlteration_txopm]
      ,NULL[ProteinAlteration]
      ,NULL[ProteinAlteration_3LC_txopm]
      ,NULL[ProteinAlteration_1LC_txopm]
      ,NULL[VariantOrigin]
      ,NULL[ClinicalSignificance]
      ,NULL[ClinicalTier]
      ,NULL[ClinicalTier_LOE]
      ,NULL[ClinicalSignificance_txopm]
      ,NULL[ClinicalTier_txopm]
      ,NULL[AdditionalTestResult_1_Measure]
      ,NULL[AdditionalTestResult_1_Value]
      ,NULL[AdditionalTestResult_2_Measure]
      ,NULL[AdditionalTestResult_2_Value]
      ,NULL[AdditionalTestResult_3_Measure]
      ,NULL[AdditionalTestResult_3_Value]
      ,NULL[AdditionalTestResult_4_Measure]
      ,NULL[AdditionalTestResult_4_Value]
      ,NULL[AdditionalTestResult_5_Measure]
      ,NULL[AdditionalTestResult_5_Value]
      ,NULL[AdditionalTestResult_6_Measure]
      ,NULL[AdditionalTestResult_6_Value]
      ,NULL[AdditionalTestResult_7_Measure]
      ,NULL[AdditionalTestResult_7_Value]
      ,NULL[Interpretation]
      ,NULL[VariantType]
      ,NULL[VariantType_txopm]
      ,NULL[VariantDescription]
      ,NULL[VariantDescription_txopm]
      ,NULL[ReadDepth]
      ,NULL[AlleleFrequency]
      ,NULL[StartPositon_txopm]
      ,NULL[StopPosition_txopm]
      ,NULL[ReferenceAllele]
      ,NULL[VariantAllele]
      ,NULL[Position]
      ,NULL[Exon]
	  ,NULL TMB_Tumor_Fraction
      ,NULL TMB_Change_Per_MB
      ,NULL MSI_Protein_Change
      ,NULL IHC_PositiveScore
      ,NULL IHC_TumorPurportionScore
      ,NULL IHC_PercentImmuneCellStaining
      ,NULL IHC_PercentTumorCellStaining
      ,NULL[Transcript_ID]
      ,NULL[Protein_ID]
      ,NULL[Chromosome]
      ,NULL[ReferenceGenome]
      ,NULL[Methodology]
      ,NULL[Technology]
      ,NULL[Technology_txopm]
      ,NULL[SpecimenSite_normal]
      ,NULL[SpecimenSite_tumor]
	  ,NULL[SpecimenSite_normal_TXOPM]
      ,NULL[SpecimenSite_tumor_TXOPM]
      ,NULL[SpecimenType_normal]
      ,NULL[SpecimenType_tumor]
      ,pri.id [SpecimenID_normal]
      ,NULL[SpecimenID_tumor]
      ,NULL[OrderingPhysicianNPI]
      ,NULL[OrderingPhysicianFullName_txopm]
      ,NULL[OrderingPhysicianFullName]
      ,NULL[OrderingPhysicianLastName]
      ,NULL[OrderingPhysicianFirstName]
      ,NULL[OrderingPhysicianMiddleName]
      ,NULL[ReferringPhysicianNPI]
      ,NULL[ReferringPhysicianFullName_txopm]
      ,NULL[ReferringPhysicianFullName]
      ,NULL[ReferringPhysicianLastName]
      ,NULL[ReferringPhysicianFirstName]
      ,NULL[ReferringPhysicianMiddleName]
      ,NULL[LocationName]
      ,NULL[LocationZip]
      ,NULL[LocationIKM]
      ,NULL[BenefitDrugs]
      ,NULL[LackOfBenefitDrugs]
      ,NULL[Notes_txopm]
      ,lower(concat(mp.PatientLastName,',',mp.PatientFirstName,'-',convert(varchar(8),cast(mp.DateOfBirth as date),112)))[PatientKey]
      ,concat(concat(concat(mp.PatientFirstName,mp.PatientMiddleName),mp.PatientLastName),mp.DateOfBirth)[PatientKeyMiddlename]
      ,concat('IKM',convert(varchar(8),getdate(),112))[LoadID]
      ,convert(varchar(8),getdate(),112) [Staging_load_date]
      ,concat('IKM',convert(varchar(8),getdate(),112))[Staging_file_name]
	  ,NULL MDW_PatID
  FROM Ontada_Incremental.Reporting.pat_regimen_inference pri with(nolock)
INNER JOIN Ontada_Incremental.Reporting.pat_regimen pr with(nolock) on pri.PATREGIMEN = pr.ID
INNER JOIN Ontada_Incremental.Reporting.pat_problem pp with(nolock) on pr.PATPROBLEM = pp.ID and pr.PATIENT = pp.PATIENT
INNER JOIN MDW.dbo.MDW_patient mp with(nolock) on pp.PATIENT = mp.[Patient_MDWID]
inner join #clean_Biomarker cb with(nolock) on cb.INFERENCEGROUPDISPLAYNAME=pri.INFERENCEGROUPDISPLAYNAME
union all

SELECT NULL ID,'IKM' [ReferenceLab]
      ,NULL[InputFile]
      ,NULL[AccessionNumber]
      ,NULL[AccessionNumber_TXO]
      ,NULL[ReportType]
     ,try_Cast(ppi.modifieddate as date) as OrderDate,
try_Cast(Null as date) as OrderDate_txopm,
try_Cast(Null as date) as CollectionDate_normal,
try_Cast(Null as date) as CollectionDate_tumor,
try_Cast(Null as date) as ReceiveDate_normal,
try_Cast(Null as date) as ReceiveDate_tumor,
try_Cast(Null as date) as ApproveDate,
try_Cast(Null as date) as ReportDate,
try_Cast(ppi.modifieddate as date) as ApproveOrReportDate_txopm
      ,mp.PatientFullName [PatientFullName_txopm]
      ,mp.PatientFullName [PatientFullName]
      ,mp.[PatientLastName]
      ,mp.[PatientFirstName]
      ,mp.[PatientMiddleName]
      ,mp.[MRN]
      ,mp.DateOfBirth [DOB]
      ,mp.PatientGender [Gender]
      ,NULL[CancerType_txopm]
      ,pp.CONCEPTNAME [Diagnosis]
      ,NULL[DiagnosisCode_txopm]
      ,NULL[Lineage]
      ,NULL[PrimaryTumorSite]
      ,NULL[PanelName]
      ,NULL[TestName]
      ,ppi.INFERENCEGROUPDISPLAYNAME,cb.Biomarker
      ,NULL[Biomarker_HUGO_txopm]
      ,NULL[BiomarkerType_txopm]
      ,ppi.PREFERREDTERM [RawResult]
      ,NULL[RawResult_txopm]
      ,NULL[RawResult_Viz_txopm]
      ,NULL[DNAAlteration]
      ,NULL[DNAAlteration_txopm]
      ,NULL[ProteinAlteration]
      ,NULL[ProteinAlteration_3LC_txopm]
      ,NULL[ProteinAlteration_1LC_txopm]
      ,NULL[VariantOrigin]
      ,NULL[ClinicalSignificance]
      ,NULL[ClinicalTier]
      ,NULL[ClinicalTier_LOE]
      ,NULL[ClinicalSignificance_txopm]
      ,NULL[ClinicalTier_txopm]
      ,NULL[AdditionalTestResult_1_Measure]
      ,NULL[AdditionalTestResult_1_Value]
      ,NULL[AdditionalTestResult_2_Measure]
      ,NULL[AdditionalTestResult_2_Value]
      ,NULL[AdditionalTestResult_3_Measure]
      ,NULL[AdditionalTestResult_3_Value]
      ,NULL[AdditionalTestResult_4_Measure]
      ,NULL[AdditionalTestResult_4_Value]
      ,NULL[AdditionalTestResult_5_Measure]
      ,NULL[AdditionalTestResult_5_Value]
      ,NULL[AdditionalTestResult_6_Measure]
      ,NULL[AdditionalTestResult_6_Value]
      ,NULL[AdditionalTestResult_7_Measure]
      ,NULL[AdditionalTestResult_7_Value]
      ,NULL[Interpretation]
      ,NULL[VariantType]
      ,NULL[VariantType_txopm]
      ,NULL[VariantDescription]
      ,NULL[VariantDescription_txopm]
      ,NULL[ReadDepth]
      ,NULL[AlleleFrequency]
      ,NULL[StartPositon_txopm]
      ,NULL[StopPosition_txopm]
      ,NULL[ReferenceAllele]
      ,NULL[VariantAllele]
      ,NULL[Position]
      ,NULL[Exon]
	  ,NULL TMB_Tumor_Fraction
      ,NULL TMB_Change_Per_MB
      ,NULL MSI_Protein_Change
      ,NULL IHC_PositiveScore
      ,NULL IHC_TumorPurportionScore
      ,NULL IHC_PercentImmuneCellStaining
      ,NULL IHC_PercentTumorCellStaining
      ,NULL[Transcript_ID]
      ,NULL[Protein_ID]
      ,NULL[Chromosome]
      ,NULL[ReferenceGenome]
      ,NULL[Methodology]
      ,NULL[Technology]
      ,NULL[Technology_txopm]
      ,NULL[SpecimenSite_normal]
      ,NULL[SpecimenSite_tumor]
	  ,NULL[SpecimenSite_normal_TXOPM]
      ,NULL[SpecimenSite_tumor_TXOPM]
      ,NULL[SpecimenType_normal]
      ,NULL[SpecimenType_tumor]
      ,ppi.id [SpecimenID_normal]
      ,NULL[SpecimenID_tumor]
      ,NULL[OrderingPhysicianNPI]
      ,NULL[OrderingPhysicianFullName_txopm]
      ,NULL[OrderingPhysicianFullName]
      ,NULL[OrderingPhysicianLastName]
      ,NULL[OrderingPhysicianFirstName]
      ,NULL[OrderingPhysicianMiddleName]
      ,NULL[ReferringPhysicianNPI]
      ,NULL[ReferringPhysicianFullName_txopm]
      ,NULL[ReferringPhysicianFullName]
      ,NULL[ReferringPhysicianLastName]
      ,NULL[ReferringPhysicianFirstName]
      ,NULL[ReferringPhysicianMiddleName]
      ,NULL[LocationName]
      ,NULL[LocationZip]
      ,NULL[LocationIKM]
      ,NULL[BenefitDrugs]
      ,NULL[LackOfBenefitDrugs]
      ,NULL[Notes_txopm]
      ,lower(concat(mp.PatientLastName,',',mp.PatientFirstName,'-',convert(varchar(8),cast(mp.DateOfBirth as date),112)))[PatientKey]
      ,concat(concat(concat(mp.PatientFirstName,mp.PatientMiddleName),mp.PatientLastName),mp.DateOfBirth)[PatientKeyMiddlename]
      ,concat('IKM',convert(varchar(8),getdate(),112))[LoadID]
      ,convert(varchar(8),getdate(),112) [Staging_load_date]
      ,concat('IKM',convert(varchar(8),getdate(),112))[Staging_file_name]
	  ,NULL MDW_PatID
  FROM Ontada_Incremental.Reporting.pat_problem_inference ppi with(nolock)
INNER JOIN Ontada_Incremental.Reporting.pat_problem pp with(nolock) on ppi.PATPROBLEM = pp.ID
INNER JOIN MDW.dbo.MDW_patient mp with(nolock) on pp.PATIENT = mp.[Patient_MDWID]
inner join #clean_Biomarker cb with(nolock) on cb.INFERENCEGROUPDISPLAYNAME=ppi.INFERENCEGROUPDISPLAYNAME

)a
