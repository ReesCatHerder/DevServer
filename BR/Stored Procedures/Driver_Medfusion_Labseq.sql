-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [BR].[Driver_Medfusion_Labseq]

AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;
	exec MDW.[BR].[Validation_Medfusion_Labseq]
	exec MDW.[BR].[Promote_Prod_Medfusion_Labseq]
	exec MDW.[BR].Promote_Prod_Std_Medfusion_Labseq
END
