



CREATE Procedure [BR].[CVP_02_cvp_decision_uson] as 
--declare @batch_id varchar(50) 
--set @batch_id=(SELECT 
--    FORMAT(GETDATE(), 'yyyyMMddHHmmss') AS FormattedDateTime)
Delete from [si].[cvp_decision_uson] where ID in ( select ID from  br.cvp_decision_uson)
insert into si.[cvp_decision_uson]

SELECT      [DECIDED_ON]
      ,[PRACTICE_NAME]
      ,[SITE_NAME]
      ,[DISEASE_NAME]
      ,[PATIENT_LAST_NAME]
      ,[PATIENT_FIRST_NAME]
      ,[PATIENT_MRN]
      ,[PATIENT_DOB]
      ,[PROVIDER_LAST_NAME]
      ,[PROVIDER_FIRST_NAME]
      ,[INS_MBR_NUMBER]
      ,[PAYER_NAME]
      ,[TREATMENT_NAME]
      ,[CUSTOM_NAME]
      ,[TREATMENT_IDENTIFIER]
      ,[DISCORDANCY_REASON]
      ,[DISCORDANCY_EXPLANATION]
      ,[EMETIC_RISK]
      ,[FEBRILE_NEUTROPENIC_RISK]
      ,[NCCN]
      ,[VALUE_PATHWAYS]
      ,[ANTHEM_PATHWAY]
      ,[NCCN_CATEGORY_OF_EVIDENCE]
      ,[UNITED_PATHWAY]
      ,[STATUS]
      ,[REACHED_DECISION]
      ,[CLINICAL_TRIAL]
      ,[DECIDED_BY]
      ,[APPENDED_BY]
      ,[ID]
      ,[PT_PREFERRED]
      ,[INS_PLAN_NAME]
      ,[ETL_DATE]
      ,[FILE_NAME]
      ,batch_id
FROM            (
SELECT  row_number() over (partition by  id order by [File_name] desc) as rn ,   -- incase of mltiple file loads Consider latest file only
    ([DECIDED_ON]) AS [DECIDED_ON],
      TRIM([PRACTICE_NAME]) AS [PRACTICE_NAME],
      TRIM([SITE_NAME]) AS [SITE_NAME],
      TRIM([DISEASE_NAME]) AS [DISEASE_NAME],
      TRIM([PATIENT_LAST_NAME]) AS [PATIENT_LAST_NAME],
      TRIM([PATIENT_FIRST_NAME]) AS [PATIENT_FIRST_NAME],
      TRIM([PATIENT_MRN]) AS [PATIENT_MRN],
      ([PATIENT_DOB]) AS [PATIENT_DOB],
      TRIM([PROVIDER_LAST_NAME]) AS [PROVIDER_LAST_NAME],
      TRIM([PROVIDER_FIRST_NAME]) AS [PROVIDER_FIRST_NAME],
      TRIM([INS_MBR_NUMBER]) AS [INS_MBR_NUMBER],
      TRIM([PAYER_NAME]) AS [PAYER_NAME],
      TRIM([TREATMENT_NAME]) AS [TREATMENT_NAME],
      TRIM([CUSTOM_NAME]) AS [CUSTOM_NAME],
      TRIM([TREATMENT_IDENTIFIER]) AS [TREATMENT_IDENTIFIER],
      TRIM([DISCORDANCY_REASON]) AS [DISCORDANCY_REASON],
      TRIM([DISCORDANCY_EXPLANATION]) AS [DISCORDANCY_EXPLANATION],
      TRIM([EMETIC_RISK]) AS [EMETIC_RISK],
      TRIM([FEBRILE_NEUTROPENIC_RISK]) AS [FEBRILE_NEUTROPENIC_RISK],
      TRIM([NCCN]) AS [NCCN],
      TRIM([VALUE_PATHWAYS]) AS [VALUE_PATHWAYS],
      TRIM([ANTHEM_PATHWAY]) AS [ANTHEM_PATHWAY],
      TRIM([NCCN_CATEGORY_OF_EVIDENCE]) AS [NCCN_CATEGORY_OF_EVIDENCE],
      TRIM([UNITED_PATHWAY]) AS [UNITED_PATHWAY],
      TRIM([STATUS]) AS [STATUS],
      TRIM([REACHED_DECISION]) AS [REACHED_DECISION],
      TRIM([CLINICAL_TRIAL]) AS [CLINICAL_TRIAL],
      TRIM([DECIDED_BY]) AS [DECIDED_BY],
      TRIM([APPENDED_BY]) AS [APPENDED_BY],
      TRIM([ID]) AS ID,  
      [PT_PREFERRED],  
      TRIM([INS_PLAN_NAME]) AS [INS_PLAN_NAME],
      ([ETL_DATE]) AS [ETL_DATE],
      TRIM([FILE_NAME]) AS [FILE_NAME],
	  BATCH_ID
                          FROM            br.cvp_decision_uson) AS a


						  where rn=1







						

