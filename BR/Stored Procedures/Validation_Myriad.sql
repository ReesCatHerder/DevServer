-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [BR].[Validation_Myriad]
AS
BEGIN
Set Nocount ON

DECLARE @Today Date=cast(getdate() as date)
Declare @maxGermline date = (Select Max(errRaisedDate) from br.err_Myriad_Germline_Test)
Declare @MaxGermVar date = (Select Max(ErrDate) from br.err_Myriad_Germline_Variant)
Declare @MaxPreTumor date = (Select max(errdate) from br.err_myriad_precise_tumor_variant)
Declare @MaxTumor date = (Select max(errdate) from br.err_myriad_tumor_test)

Insert into br.err_Myriad_Germline_Test Select  a.*,'c', 'Key elements missing', @today, '', ''
from br.Myriad_germline_test a
WHERE cast(data_provided_date as date)>@maxGermline and (patient_first_name is null or patient_first_name = ''
or patient_last_name is null or patient_last_name = ''
or patient_date_of_birth is null or patient_date_of_birth = '')

Insert into br.err_Myriad_Germline_Test select a.*,'i', 'Date elements missing', @today, '',''
from br.Myriad_Germline_Test a
WHERE cast(data_provided_date as date)>@maxGermline and (specimen_collection_date = '' or 
isdate(specimen_collection_date)=0 or original_report_release_date = '' or isdate(original_report_release_Date)=0
or latest_report_release_date = '' or isdate(latest_report_release_date)=0 or order_created_at_myriad_date = ''
or isdate(order_created_at_myriad_date)=0 or specimen_received_date='' or isdate(specimen_received_date)=0)

update br.Myriad_Germline_Test set specimen_collection_date = NULL where specimen_collection_date='' or isdate(specimen_collection_date)=0
update br.Myriad_Germline_Test set original_report_release_date = NULL where original_report_release_date='' or isdate(original_report_release_date)=0
update br.Myriad_Germline_Test set latest_report_release_date = NULL where latest_report_release_date='' or isdate(latest_report_release_date)=0
update br.Myriad_Germline_Test set order_created_at_myriad_date = NULL where order_created_at_myriad_date='' or isdate(order_created_at_myriad_date)=0
update br.Myriad_Germline_Test set specimen_received_date = NULL where specimen_received_date='' or isdate(specimen_received_date)=0

Insert into br.err_Myriad_Germline_Test select a.*,'i', 'Date elements missing', @today, '',''
from br.Myriad_Germline_Test a
WHERE cast(data_provided_date as date)>@maxGermline and (myriad_test_id = '' or 
myriad_test_id = '' or myriad_accession_id = '' or myriad_accession_id is null)

update br.Myriad_Germline_Test set myriad_test_id = NULL where myriad_test_id=''
update br.Myriad_Germline_Test set myriad_accession_id = NULL where myriad_accession_id=''
-----------------------------------------------------------------------------------------------------------

Insert into br.err_Myriad_Germline_Variant Select  a.*,'c', 'Key elements missing', @today, '', ''
from br.Myriad_Germline_Variant a
WHERE cast(data_provided_date as date)>@MaxGermVar and (patient_first_name is null or patient_first_name = ''
or patient_last_name is null or patient_last_name = ''
or patient_date_of_birth is null or patient_date_of_birth = '')

Insert into br.err_Myriad_Germline_Variant select a.*,'i', 'Date elements missing', @today, '',''
from br.Myriad_Germline_Variant a
WHERE cast(data_provided_date as date)>@MaxGermVar and (original_report_release_date = '' or isdate(original_report_release_Date)=0
or latest_report_release_date = '' or isdate(latest_report_release_date)=0)

update br.Myriad_Germline_Test set original_report_release_date = NULL where original_report_release_date='' or isdate(original_report_release_date)=0
update br.Myriad_Germline_Test set latest_report_release_date = NULL where latest_report_release_date='' or isdate(latest_report_release_date)=0

Insert into br.err_Myriad_Germline_Variant select a.*,'i', 'Date elements missing', @today, '',''
from br.Myriad_Germline_Variant a
WHERE cast(data_provided_date as date)>@MaxGermVar and (myriad_test_id = '' or 
myriad_test_id = '' or myriad_accession_id = '' or myriad_accession_id is null)

update br.Myriad_Germline_Variant set myriad_test_id = NULL where myriad_test_id=''
update br.Myriad_Germline_Variant set myriad_accession_id = NULL where myriad_accession_id=''

--------------------------------------------------------------------------------------------------------------

Insert into br.err_Myriad_Precise_Tumor_Variant Select  a.*,'c', 'Key elements missing', @today, '', ''
from br.Myriad_Precise_Tumor_Variant a
WHERE cast(data_provided_date as date)>@MaxPreTumor and (patient_first_name is null or patient_first_name = ''
or patient_last_name is null or patient_last_name = ''
or patient_date_of_birth is null or patient_date_of_birth = '')

Insert into br.err_Myriad_Precise_Tumor_Variant select a.*,'i', 'Date elements missing', @today, '',''
from br.Myriad_Precise_Tumor_Variant a
WHERE cast(data_provided_date as date)>@MaxPreTumor and (original_report_release_date = '' or isdate(original_report_release_Date)=0
or latest_report_release_date = '' or isdate(latest_report_release_date)=0)

update br.Myriad_Precise_Tumor_Variant set original_report_release_date = NULL where original_report_release_date='' or isdate(original_report_release_date)=0
update br.Myriad_Precise_Tumor_Variant set latest_report_release_date = NULL where latest_report_release_date='' or isdate(latest_report_release_date)=0

Insert into br.err_Myriad_Germline_Variant select a.*,'i', 'Date elements missing', @today, '',''
from br.Myriad_Germline_Variant a
WHERE cast(data_provided_date as date)>@MaxGermVar and (myriad_test_id = '' or 
myriad_test_id = '' or myriad_accession_id = '' or myriad_accession_id is null)

update br.Myriad_Germline_Variant set myriad_test_id = NULL where myriad_test_id=''
update br.Myriad_Germline_Variant set myriad_accession_id = NULL where myriad_accession_id=''

----------------------------------------------------------------------------------------------------------------------

Insert into br.err_Myriad_Tumor_test Select  a.*,'c', 'Key elements missing', @today, '', ''
from br.Myriad_tumor_test a
WHERE cast(data_provided_date as date)>@MaxPreTumor and (patient_first_name is null or patient_first_name = ''
or patient_last_name is null or patient_last_name = ''
or patient_date_of_birth is null or patient_date_of_birth = '')

Insert into br.err_Myriad_tumor_test select a.*,'i', 'Date elements missing', @today, '',''
from br.Myriad_tumor_test a
WHERE cast(data_provided_date as date)>@MaxPreTumor and (original_report_release_date = '' or isdate(original_report_release_Date)=0
or latest_report_release_date = '' or isdate(latest_report_release_date)=0)

update br.Myriad_tumor_test set original_report_release_date = NULL where original_report_release_date='' or isdate(original_report_release_date)=0
update br.Myriad_tumor_test set latest_report_release_date = NULL where latest_report_release_date='' or isdate(latest_report_release_date)=0

Insert into br.err_Myriad_Germline_Variant select a.*,'i', 'Date elements missing', @today, '',''
from br.Myriad_Germline_Variant a
WHERE cast(data_provided_date as date)>@MaxGermVar and (myriad_test_id = '' or 
myriad_test_id = '' or myriad_accession_id = '' or myriad_accession_id is null)

update br.Myriad_Germline_Variant set myriad_test_id = NULL where myriad_test_id=''
update br.Myriad_Germline_Variant set myriad_accession_id = NULL where myriad_accession_id=''
END
----------------------------------------------------------------------------------------------------------------------
