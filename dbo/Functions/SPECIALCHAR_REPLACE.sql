Create FUNCTION [dbo].[SPECIALCHAR_REPLACE](@inputString varchar(4000)) 

RETURNS varchar(4000)
AS
BEGIN
-- Declare the return variable here
DECLARE @outputString varchar(4000)
set @outputString =ltrim(rtrim(

replace(
replace(
replace(
replace(
replace(@inputString,'"','')
,CHAR(13),'')
,CHAR(10),'')---New Line Char
,',','')
,'|','')
))
-- Add the T-SQL statements to compute the return value here

--set @outputString=replace(@outputString,'’','') 
RETURN @outputString

END
