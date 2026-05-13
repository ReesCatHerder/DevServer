-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [BR].[Driver_CVP]

AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;
	exec MDW.[BR].[Validation_CVP]
	exec MDW.[BR].[Promote_Prod_CVP]
	exec MDW.[BR].[Promote_Prod_Std_CVP]
END
