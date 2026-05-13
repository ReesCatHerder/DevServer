-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [BR].[Driver_Natera]

AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;
	exec MDW.[BR].[Validation_Natera]
	exec MDW.[BR].[Promote_Prod_Natera]
	exec MDW.[BR].[Promote_Prod_Std_Natera]
END
