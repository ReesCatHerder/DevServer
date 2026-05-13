

-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [BR].[Ellkay_01_Truncate]
	-- Add the parameters for the stored procedure here
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;
truncate table  	br.ellkay_RptPatient
truncate table  	br.ellkay_Result
truncate table  	br.ellkay_RptTest
truncate table  	br.ellkay_LabReport
truncate table  	br.ellkay_Orders
truncate table  	br.ellkay_LabAccession
truncate table  	br.ellkay_Result_Comment
truncate table  	br.ellkay_ResultDetail
truncate table  	br.ellkay_ResultAdditionalValues
truncate table  	br.ellkay_RptPhys 
truncate table  	br.ellkay_Location
truncate table  	br.ellkay_Lab_Facility_Code


truncate table  	br.err_ellkay_RptPatient
truncate table  	br.err_ellkay_Result
truncate table  	br.err_ellkay_RptTest
truncate table  	br.err_ellkay_LabReport
truncate table  	br.err_ellkay_Orders
truncate table  	br.err_ellkay_LabAccession
truncate table  	br.err_ellkay_Result_Comment
truncate table  	br.err_ellkay_ResultDetail
truncate table  	br.err_ellkay_ResultAdditionalValues
truncate table  	br.err_ellkay_RptPhys 
truncate table  	br.err_ellkay_Location 
truncate table  	br.err_ellkay_Lab_Facility_Code



  

END
