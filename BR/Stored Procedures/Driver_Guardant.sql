-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [BR].[Driver_Guardant]

AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;
	Exec MDW.[BR].[Driver_Guardant_Bronze_Load]
	exec MDW.[BR].[Validation_Guardant]
	exec MDW.[BR].[Promote_Prod_Guardant]
	Exec MDW.[BR].[Promote_Prod_Std_Guardant]
END
