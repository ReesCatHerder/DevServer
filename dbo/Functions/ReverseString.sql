create FUNCTION [dbo].[ReverseString] (@input NVARCHAR(MAX))
RETURNS NVARCHAR(MAX)
AS
BEGIN
    DECLARE @Reversed NVARCHAR(MAX) = '';
    DECLARE @Length INT = LEN(@input);
    DECLARE @Index INT = @Length;

    WHILE @Index > 0
    BEGIN
        SET @Reversed = @Reversed + SUBSTRING(@input, @Index, 1);
        SET @Index = @Index - 1;
    END
	--substring([dbo].[ReverseString](substring([dbo].[ReverseString](path),charindex('\',[dbo].[ReverseString](path))+1,12)),charindex('\',[dbo].[ReverseString](substring([dbo].[ReverseString](path),charindex('\',[dbo].[ReverseString](path))+1,12)))+1,10)
   --updated
   --[dbo].[ReverseString](substring(substring([dbo].[ReverseString](path),charindex('\',[dbo].[ReverseString](path))+1,15),charindex('\',substring([dbo].[ReverseString](path),charindex('\',[dbo].[ReverseString](path))+1,15))-10,10))
  
    RETURN @Reversed;
END;
