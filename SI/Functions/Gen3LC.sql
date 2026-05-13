-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date, ,>
-- Description:	<Description, ,>
-- =============================================
CREATE FUNCTION [SI].[Gen3LC]
(
	-- Add the parameters for the function here
	@ProtAlt varchar(100)
)
RETURNS varchar(100)
AS
BEGIN
	-- Declare the return variable here
	DECLARE @RetCode varchar(100)
	Declare @prot1 as varchar(1) --Only used when 1LC is passed
	Declare @prot2 as varchar(1) --Only used when 1LC is passed
	Declare @prot1Ret as varchar(3) --Only used when 1LC is passed
	Declare @prot2Ret as varchar(3) --Only used when 1LC is passed
	Declare @Chromo as numeric (10,0) --Only used when 1LC is passed
	Declare @AddOn as Varchar(50) --Only used when 1LC is passed
	Declare @Done as Varchar (1)

	-- Add the T-SQL statements to compute the return value here
	SET @RetCode = Case when @ProtAlt like 'p.%' then @ProtAlt else concat('p.',@ProtAlt) End 
	SET @RetCode = CASE when ISNUMERIC(SUBSTRING(@RetCode,4,1))=0 Then @RetCode end -- Already in 3LC format
	SET @Done = CASE when ISNUMERIC(SUBSTRING(@RetCode,4,1))=0 Then 'Y' Else 'N' end --Bypass rest of logic

	Set @prot1 =CASE WHEN @Done = 'N' Then Substring(@RetCode,3,1) End   --Transform 1LC to 3LC
	Set	@prot2 =Case WHEN @Done = 'N' and @RetCode like '%fs*%' Then Substring(@RetCode,CharIndex('fs*',@Retcode)-1,1)
					 WHEN @Done = 'N' and @RetCode like '%fs%' Then Substring(@RetCode,CharIndex('fs',@RetCode)-1,1)
					 WHEN @Done = 'N' and @RetCode like '%*%' Then Substring(@RetCode,CharIndex('*',@RetCode)-1,1) END
     Set @Chromo =Case WHEN @Done = 'N' and @RetCode like '%fs*%' Then Substring(@RetCode,4,CharIndex('fs*',@Retcode)-5)
					 WHEN @Done = 'N' and @RetCode like '%fs%' Then Substring(@RetCode,4,CharIndex('fs',@Retcode)-5)
					 WHEN @Done = 'N' and @RetCode like '%*%' Then Substring(@RetCode,4,CharIndex('*',@Retcode)-5) END 
	 Set @AddOn = Case WHEN @Done = 'N' and @RetCode like '%fs*%' Then Right(@RetCode,(LEN(@RetCode)-CharIndex('fs*',@Retcode))-1)
					 WHEN @Done = 'N' and @RetCode like '%fs%' Then Right(@RetCode,(LEN(@RetCode)-CharIndex('fs',@Retcode))-1)
					 WHEN @Done = 'N' and @RetCode like '%*%' Then Right(@RetCode,(LEN(@RetCode)-CharIndex('*',@Retcode))-1) END 
	
	Set @prot1Ret = (Select ThreeLC From si.ThreeLCOneLC where OneLC = @prot1)
	Set @Prot2Ret = (Select ThreeLC from si.ThreeLCOneLC where OneLC = @prot2)

	SET @RetCode = Case when @Done = 'N' THEN @Prot1Ret + @Chromo + @prot2Ret + Coalesce(@addon,'') End		
	-- Return the result of the function
	RETURN @RetCode

END
