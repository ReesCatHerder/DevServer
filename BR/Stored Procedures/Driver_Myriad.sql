-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [BR].[Driver_Myriad] as 
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
	Exec MDW.[BR].[Validation_Myriad]
	exec MDW.[BR].[Promote_Prod_Myriad]
	exec MDW.[BR].[Promote_Prod_Myriad2]
	exec MDW.BR.[Promote_Prod_Std_Myriad]
	exec Green_Hornet.dbo.[PRoc_MDW_2_Reflab_Myriad]
END
