-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [BR].[Driver_IKM]

AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;
	exec MDW.[BR].[IKM_Validation]
	exec MDW.[BR].[Promote_Prod_IKM]
	exec MDW.[BR].[Promote_Prod_Std_IKM]
END
