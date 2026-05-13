CREATE Procedure [BR].[CVP_01_DATAPOINT_USON] as 
--declare @batch_id varchar(50) 
--set @batch_id=(SELECT 
--    FORMAT(GETDATE(), 'yyyyMMddHHmmss') AS FormattedDateTime)
Delete from [si].[CVP_DATAPOINT_USON] where DECISION_ID in ( select DECISION_ID from  br.CVP_DATAPOINT_USON)
insert into [si].[CVP_DATAPOINT_USON]

SELECT        DECISION_ID, TREATMENT_NAME, DATAPOINT_NAME, DATAPOINT_VAL, ETL_DATE, File_name, batch_id
FROM            (SELECT  row_number() over (partition by  DECISION_ID,TREATMENT_NAME,DATAPOINT_NAME,DATAPOINT_VAL order by [File_name] desc) as rn ,   -- incase of mltiple file loads Consider latest file only
    TRIM(DECISION_ID) AS DECISION_ID, TRIM(TREATMENT_NAME) AS TREATMENT_NAME, TRIM(DATAPOINT_NAME) AS DATAPOINT_NAME, TRIM(DATAPOINT_VAL) AS DATAPOINT_VAL, ETL_DATE, TRIM(File_name) 
                                                    AS File_name, batch_id
                          FROM            BR.CVP_DATAPOINT_USON) AS a


						  where rn=1
