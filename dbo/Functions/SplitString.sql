
CREATE FUNCTION [dbo].[SplitString] (@InputString NVARCHAR(MAX))
RETURNS TABLE
AS
RETURN
    SELECT value
    FROM STRING_SPLIT(@InputString, ',');
