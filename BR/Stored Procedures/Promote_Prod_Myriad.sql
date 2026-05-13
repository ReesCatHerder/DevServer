

-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [BR].[Promote_Prod_Myriad]
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;
--*********************************************************************************
--mdw.si.Myriad_Germline_test
--*********************************************************************************

insert into [SI].[Myriad_Germline_Test] select * from br.Myriad_Germline_Test where cast(Data_Provided_Date as date) = cast(getdate() as date)
and not (patient_first_name is null or patient_first_name='' or
patient_last_name is null or patient_last_name = '' or
patient_date_of_birth is null or cast(patient_date_of_birth as date) <'1/2/1900')




--*********************************************************************************
--mdw.si.[Germline_Variant]
--*********************************************************************************

insert into [SI].[Myriad_Germline_variant] select * from br.Myriad_Germline_Variant where cast(Data_Provided_Date as date) = cast(getdate() as date)
and not (patient_first_name is null or patient_first_name='' or
patient_last_name is null or patient_last_name = '' or
patient_date_of_birth is null or cast(patient_date_of_birth as date) <'1/2/1900')


--*********************************************************************************
--mdw.si.[Tumor_Test]
--*********************************************************************************
insert into [SI].[Myriad_Tumor_Test] select * from br.Myriad_Tumor_Test where cast(Data_Provided_Date as date) = cast(getdate() as date)
and not (patient_first_name is null or patient_first_name='' or
patient_last_name is null or patient_last_name = '' or
patient_date_of_birth is null or cast(patient_date_of_birth as date) <'1/2/1900')

--*********************************************************************************
--Myriad.[dbo].[Precise_Tumor_Test]
--*********************************************************************************

insert into [SI].[Myriad_Precise_Tumor_Variant] select * from br.Myriad_Precise_Tumor_Variant where cast(Data_Provided_Date as date) = cast(getdate() as date)
and not (patient_first_name is null or patient_first_name='' or
patient_last_name is null or patient_last_name = '' or
patient_date_of_birth is null or cast(patient_date_of_birth as date) <'1/2/1900')

END
