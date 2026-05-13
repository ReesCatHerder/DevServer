/****** Script for SelectTopNRows command from SSMS  ******/
CREATE Proc [BR].[Natera_Update_and_Validate]
as


Drop table if exists #temp
SELECT [NATERA_PATIENT_ID]
      ,[PATIENTNAME]
      ,[PATIENTDOB]
      ,[TISSUE_SAMPLE_BARCODE]
      ,[MATCHNORMAL_CASEFILE_ID]
	  ,value as CASEFILE_ID
      ,[Path]
      ,[Loaded_date]
      ,[FileName]
	  into #temp
  FROM [MDW].[BR].[Natera_TXO_Transfer_Manifest]
  cross apply string_split([MATCHNORMAL_CASEFILE_ID],',')
  where MATCHNORMAL_CASEFILE_ID like '%,%'
  union 
  SELECT [NATERA_PATIENT_ID]
      ,[PATIENTNAME]
      ,[PATIENTDOB]
      ,[TISSUE_SAMPLE_BARCODE]
      ,[MATCHNORMAL_CASEFILE_ID]
	  ,[MATCHNORMAL_CASEFILE_ID] as CASEFILE_ID
      ,[Path]
      ,[Loaded_date]
      ,[FileName]
	  --into #temp
  FROM [MDW].[BR].[Natera_TXO_Transfer_Manifest]
  where MATCHNORMAL_CASEFILE_ID not like '%,%'

SELECT  distinct NATERA_PATIENT_ID
   FROM [MDW].[BR].[Natera_MAF] a
  left join  [MDW].[BR].[Natera_JSON] b
  on a.FolderName=replace(b.filename,'.json','')
  inner join #temp c
  on c.CASEFILE_ID=a.FolderName
  --where c.NATERA_PATIENT_ID='63570161'
 -- order by Hugo_Symbol

---------------------------------------------Validate Fields---------------------------
Truncate table MDW.BR.[Err_Natera_Staging] 
INSERT INTO MDW.BR.Err_Natera_Staging 
SELECT a.*, 'I' as InfoOrCrit, 
case 
when((Hugo_Symbol is null or Hugo_Symbol = 'NULL' or Hugo_Symbol = '' or len(Hugo_Symbol)=0))
then 'Biomarker_Exception'
when(([Match_Norm_Seq_Allele2] is null or [Match_Norm_Seq_Allele2] = 'NULL' or [Match_Norm_Seq_Allele2] = '' or len([Match_Norm_Seq_Allele2])=0))
then 'DNAAlteration_Exception'
when(([NATERA_PATIENT_ID] is null or [NATERA_PATIENT_ID] = 'NULL' or [NATERA_PATIENT_ID] = '' or len([NATERA_PATIENT_ID])=0))
then 'NATERA_PATIENT_ID_Exception'
when(([PATIENTNAME] is null or [PATIENTNAME] = 'NULL' or [PATIENTNAME] = '' or len([PATIENTNAME])=0)
or ([PATIENTDOB] is null or [PATIENTDOB] = 'NULL' or [PATIENTDOB] = '' or len([PATIENTDOB])=0))
then 'Patient_Exception'
when(([CASEFILE_ID] is null or [CASEFILE_ID] = 'NULL' or [CASEFILE_ID] = '' or len([CASEFILE_ID])=0))
then 'CASEID_Exception'
else
'Source_Exceptions' end as Error,
'Natera_Stage' as 'Source',
'Natera_MAF_Staging_Data' as TableName
--INTO MDW.BR.Err_Natera_Staging 
from MDW.BR.Natera_MAF_Staging_Data a
WHERE ([PATIENTDOB] is null or [PATIENTDOB] = 'NULL' or [PATIENTDOB] = '' or ISDate([PATIENTDOB])=0)
OR (Hugo_Symbol is null or Hugo_Symbol = 'NULL' or Hugo_Symbol = '' or len(Hugo_Symbol)=0)
OR ([CASEFILE_ID] is null or [CASEFILE_ID] = 'NULL' or [CASEFILE_ID] = '' or len([CASEFILE_ID])=0)
OR ([PATIENTNAME] is null or [PATIENTNAME] = 'NULL' or [PATIENTNAME] = '' or len([PATIENTNAME])=0)
OR ([NATERA_PATIENT_ID] is null or [NATERA_PATIENT_ID] = 'NULL' or [NATERA_PATIENT_ID] = '' or len([NATERA_PATIENT_ID])=0)
OR ([Match_Norm_Seq_Allele2] is null or [Match_Norm_Seq_Allele2] = 'NULL' or [Match_Norm_Seq_Allele2] = '' or len([Match_Norm_Seq_Allele2])=0)



-------------------------------------------------------------------------
