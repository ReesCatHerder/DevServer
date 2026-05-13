-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [BR].[GreatDB_01_Truncate_remove]
	-- Add the parameters for the stored procedure here
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;
truncate table br.GreatDB_appointment
truncate table br.GreatDB_completedappointment
truncate table br.GreatDB_completedgoldenappointment
truncate table br.GreatDB_disease
truncate table br.GreatDB_genetictest
truncate table br.GreatDB_genetictestgene
truncate table br.GreatDB_goldenappointment
truncate table br.GreatDB_recommendation
truncate table br.GreatDB_relative
truncate table br.GreatDB_relativedisease
truncate table br.GreatDB_riskdata
truncate table br.GreatDB_testpanelgene
truncate table br.GreatDB_genetictest_RAW
truncate table br.GreatDB_genetictestgene_RAW

truncate table br.Err_GreatDB_appointment
truncate table br.Err_GreatDB_completedappointment
truncate table br.Err_GreatDB_completedgoldenappointment
truncate table br.Err_GreatDB_disease
truncate table br.Err_GreatDB_genetictest
truncate table br.Err_GreatDB_genetictestgene
truncate table br.Err_GreatDB_goldenappointment
truncate table br.Err_GreatDB_recommendation
truncate table br.Err_GreatDB_relative
truncate table br.Err_GreatDB_relativedisease
truncate table br.Err_GreatDB_riskdata
truncate table br.Err_GreatDB_testpanelgene
  

END
