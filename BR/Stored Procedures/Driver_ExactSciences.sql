
-- =============================================
-- Author:		Rees
-- Create date: 10/12/2025
-- Description:	Send Exact Sciences through
-- =============================================
CREATE PROCEDURE [BR].[Driver_ExactSciences]

AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;
	exec MDW.[BR].[Validation_ExactSciences]
	exec MDW.[BR].ExactSciences_VCF_Split
	exec MDW.[BR].[Promote_Prod_ExactSciences]
	exec MDW.[BR].[Promote_Prod_Std_ExactSciences]
END
