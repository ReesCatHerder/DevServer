


CREATE proc [BR].[Promote_Prod_CVP]
as

/*
Modifided By: SOM
Modified Date: 10/15/2025
Modifications: OPtimized Query, Standard Format Implementation,Created Index on Joining Keys,Removed OrderingPhysician_MDWID Mapping to removed redundency.
*/

DECLARE @MaxStagingDate DATE = (
    SELECT MAX(CAST([Staging_load_date] AS date))
    FROM MDW.SI.CVP
);
---Cleanup Biomarkers
drop table if exists  #clean_Biomarker
select distinct ltrim(rtrim(REPLACE(
            REPLACE(
            REPLACE(
            REPLACE(
            REPLACE(
            REPLACE(
            REPLACE(
            REPLACE(
            REPLACE(
            REPLACE(
            REPLACE(
            REPLACE(
            REPLACE(
            REPLACE(
            REPLACE(
            REPLACE(replace(replace(replace(replace(
			replace(
			replace(
			replace(
			replace(CDA.DATAPOINT_NAME,'gene rearrangement ',NULL),'doubling time',NULL),'test',NULL),'(from any source)',NULL)
			,'Gene Fusion',NULL),'gene',NULL),'sensitizing mutation type',NULL),'Germline',NULL) ,'gene status', NULL),
        'mutation status', NULL),
        'mutation testing result', NULL),
        'testing result', NULL),
        'test results', NULL),
        'test result', NULL),
        'alteration status', NULL),
        'status', NULL),
        'expression', NULL),
        'overexpression', NULL),
        'results (via NGS, ISH, etc.)', NULL),
        'results (via NGS ISH etc.)', NULL),
        'results (via ISH, NGS, etc)', NULL),
        'results (via ISH NGS etc)', NULL),
        'results', NULL),
        'by IHC', NULL)))Biomarker,CDA.DATAPOINT_NAME into #clean_Biomarker 
				from TXO_CVP.dbo.CVP_DATAPOINT_USON CDA (nolock)
				where CDA.DATAPOINT_NAME in ('AFP value ','AKT1 gene status','AKT1 status','ALK rearrangement status','ALK testing result','BCG Status','BRAF status',
'BRAF V600E status','BRCA1 mutation status','BRCA2 mutation status','c-KIT','c-Met overexpression status','CD20 status',
'CD30 status','Classical TP53 status','Deletion of 11q','Deletion of 17p / mut TP53','EGFR sensitizing mutation type',
'EGFR status','EGFR test result','EGFR testing result','ER status','ERBB2 (HER2) mutation status',
'ERBB2 (HER2) mutation testing result','ESR1 (estrogen receptor 1) mutation','Estrogen receptor 1 (ESR1) status',
'FGFR 1-4 status','FGFR1-4 status','FGFR2 gene','FGFR2 status','FGFR3 gene','FGFR3 status',
'Folate receptor alpha (FOLR1) expression','FOLR1 expression','Germline BRCA1 status','Germline BRCA2 status',
'Germline PALB2 status','Germline VHL alteration status','HER 2/neu results','HER2 by IHC','HER2 by ISH',
'HER2 by ISH or NGS','HER2 status','HER2/neu (IHC) results','HER2/neu (ISH) results','HER2/neu results',
'HER2/neu results (via ISH NGS etc)','HER2/neu results (via ISH, NGS, etc)','HER2/neu results (via NGS ISH etc.)',
'HER2/neu results (via NGS, ISH, etc.)','HPV status','HRR / HRD mutation status (from any source)',
'HRR / HRD mutation status (other than BRCA1/2 positive)','IDH1 gene mutation','IGHV Expression','Ki-67 Status',
'KIT status','KRAS status','KRAS test results','LVSI status','MET exon 14 skipping status','MET gene status',
'Microsatellite Instability (MSI)','Microsatellite instability (MSI) status','N-value','N-value - Glottis',
'N-value - HPV-16 positive Oropharynx','N-value - Hypopharynx','N-value - Oropharynx','N-value - Supraglottis',
'NRAS status','NRAS test results','NRG1 fusion status','NTRK Gene Fusion Status','NTRK1/2/3 gene fusion status',
'PALB2 status','PD-L1','PD-L1 expression','PD-L1 status','PIK3CA gene status','PIK3CA status','POLD1 test status',
'POLE test status','PR status','PSA doubling time','PTEN alteration status','PTEN gene status','RET fusion status',
'RET gene fusion status','ROS1 fusion status','ROS1 gene rearrangement testing result','Somatic BRCA1 status',
'Somatic BRCA2 status','T315I mutation status')

---Column structure is updated according to the Data Dictionary in path:\\10.255.249.30\PM_Data\Precision Medicine BI\12_MDW Refresh\Data Dictionary\MDW_DataDictionary and Layout_072025_V2 1.xlsx

--drop table if exists MDW.SI.CVP
insert into MDW.SI.CVP
select 'CVP' [ReferenceLab]
,Null ReferralLab
      ,CDE.FILE_NAME [InputFile]
      ,CDE.ID [AccessionNumber]
      ,NULL[AccessionNumber_TXO]
      ,CDE.STATUS [ReportType]
      ,CDE.DECIDED_ON [OrderDate]
      ,CDE.DECIDED_ON[OrderDate_txopm]
      ,CDE.DECIDED_ON[CollectionDate_normal]
      ,CDE.DECIDED_ON[CollectionDate_tumor]
      ,CDE.DECIDED_ON[ReceiveDate_normal]
      ,CDE.DECIDED_ON[ReceiveDate_tumor]
      ,CDE.DECIDED_ON[ApproveDate]
      ,CDE.DECIDED_ON[ReportDate]
      ,CDE.DECIDED_ON[ApproveOrReportDate_txopm]
      ,concat(Concat(CDE.PATIENT_LAST_NAME,','),CDE.PATIENT_FIRST_NAME) [PatientFullName_txopm]
      ,concat(Concat(CDE.PATIENT_LAST_NAME,','),CDE.PATIENT_FIRST_NAME)[PatientFullName]
      ,CDE.PATIENT_LAST_NAME [PatientLastName]
      ,CDE.PATIENT_FIRST_NAME [PatientFirstName]
      ,NULL[PatientMiddleName]
      ,CDE.PATIENT_MRN [MRN]
      ,CDE.PATIENT_DOB [DOB]
      ,NULL [Gender]
      ,NULL[CancerType_txopm]
      ,CDE.DISEASE_NAME [Diagnosis]
      ,NULL[DiagnosisCode_txopm]
      ,NULL[Lineage]
      ,NULL[PrimaryTumorSite]
      ,NULL [PanelName]
      ,NULL [TestName]
      ,CDA.DATAPOINT_NAME [Biomarker]
      ,NULL [Biomarker_HUGO_txopm] ---Load new biomarker table an map it to the data point name
      ,NULL [BiomarkerType_txopm]---Load new biomarker table an map it to the data point name, unmapped we need to design a logic ER vs PR status, 
      ,CDA.DATAPOINT_VAL [RawResult]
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
	  ,NULL hrdScore
	  ,NULL Percentage_Genome_wide_LOH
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
	  ,NULL SpecimenType_normal_txopm
      ,NULL SpecimenType_Tumor_Txopm
      ,NULL[SpecimenID_normal]
      ,NULL[SpecimenID_tumor]
	  ,NULL orderingPhysician_MDWID
      ,NULL[OrderingPhysicianNPI]
      ,NULL[OrderingPhysicianFullName_txopm]
      ,NULL[OrderingPhysicianFullName]
      ,NULL[OrderingPhysicianLastName]
      ,NULL[OrderingPhysicianFirstName]
      ,NULL[OrderingPhysicianMiddleName]
	  ,NULL ReferringPhysician_MDWID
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
      ,lower(concat(CDE.PATIENT_LAST_NAME,',',CDE.PATIENT_FIRST_NAME,'-',convert(varchar(8),cast(CDE.PATIENT_DOB as date),112)))[PatientKey]
      ,NULL[PatientKeyMiddlename]
      ,concat('CVP',convert(varchar(8),cast(CDE.ETL_DATE as date),112))[LoadID]
      ,convert(varchar(8),cast(CDE.ETL_DATE as date),112)[Staging_load_date]
      ,concat('CVP',convert(varchar(8),cast(CDE.ETL_DATE as date),112))[Staging_file_name]
	  ,NULL MDW_PatID 
	   from  TXO_CVP.dbo.CVP_DECISION_USON CDE with (nolock)
INNER JOIN TXO_CVP.dbo.CVP_DATAPOINT_USON CDA with (nolock) on CDE.ID = CDA.DECISION_ID
INNER JOIN MDW.dbo.MDW_patient mp with (nolock) on CDE.PATIENT_MRN = mp.MRN
inner join #clean_Biomarker cb with (nolock) on cb.DATAPOINT_NAME=CDA.DATAPOINT_NAME
where Cast(CDE.ETL_DATE as date)> @MaxStagingDate


--CREATE NONCLUSTERED INDEX IX_CVP_DECISION_ETL_DATE 
--    ON TXO_CVP.dbo.CVP_DECISION_USON(ETL_DATE) 
--    INCLUDE (ID, PATIENT_MRN, PATIENT_LAST_NAME, PATIENT_FIRST_NAME, PATIENT_DOB, 
--             FILE_NAME, STATUS, DECIDED_ON, DISEASE_NAME);

--CREATE NONCLUSTERED INDEX IX_CVP_DATAPOINT_DECISION_ID 
--    ON TXO_CVP.dbo.CVP_DATAPOINT_USON(DECISION_ID, DATAPOINT_NAME) 
--    INCLUDE (DATAPOINT_VAL);

--CREATE NONCLUSTERED INDEX IX_MDW_patient_MRN 
--    ON MDW.dbo.MDW_patient(MRN);

--CREATE NONCLUSTERED INDEX IX_MDW_Std_CVP_Staging_Date 
--    ON MDW.SI.MDW_Std_CVP(Staging_load_date);


