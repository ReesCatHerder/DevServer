Create FUNCTION [dbo].[Convert_1LC_3LC_Protein_txopm](@inputString varchar(8000)) 

RETURNS varchar(8000)
AS
BEGIN
-- Declare the return variable here
DECLARE @outputString varchar(8000)
DECLARE @ReverseString varchar(8000)
Declare @FirstChar Varchar(1)
Declare @LastChar Varchar(1)
Declare @FirstCharOutput Varchar(4)
Declare @LastCharOutput Varchar(4)
Declare @MidChar Varchar(50)
Declare @MidCharOutput Varchar(50)


set @inputString=replace(replace(replace(replace(replace(replace(@inputString,'p.',''),'fs','zzzz'),'delins','uuuu'),'dup','jjjj'),'del','oooo'),'ins','0000')
set @MidChar=SUBSTRING(@inputstring,2,50)
set @MidChar=SUBSTRING(reverse(@midchar),2,50)
Set @MidChar=Reverse(@MidChar)
set @FirstChar=Substring(@inputstring,1,1)
set @LastChar=Substring(reverse(@inputstring),1,1)


set @FirstCharOutput =

case 
when(@FirstChar like 'C%')then 'CYS'
when(@FirstChar like 'D%')then 'ASP'
when(@FirstChar like 'S%')then 'SER'
when(@FirstChar like 'Q%')then 'GLN'
when(@FirstChar like 'K%')then 'LYS'
when(@FirstChar like 'I%')then 'ILE'
when(@FirstChar like 'P%')then 'PRO'
when(@FirstChar like 'T%')then 'THR'
when(@FirstChar like 'F%')then 'PHE'
when(@FirstChar like 'N%')then 'ASN'
when(@FirstChar like 'G%')then 'GLY'
when(@FirstChar like 'H%')then 'HIS'
when(@FirstChar like 'L%')then 'LEU'
when(@FirstChar like 'R%')then 'ARG'
when(@FirstChar like 'W%')then 'TRP'
when(@FirstChar like 'A%')then 'ALA'
when(@FirstChar like 'V%')then 'VAL'
when(@FirstChar like 'E%')then 'GLU'
when(@FirstChar like 'Y%')then 'TYR'
when(@FirstChar like 'M%')then 'MET'
when(@FirstChar like '*%')then 'Ter'
when(@FirstChar like '%[0-9]%') then @FirstChar
end


set @MidCharOutput=
case 
when(@MidChar like '%C%')then replace(@MidChar,'C','CYS')
when(@MidChar like '%D%')then replace(@MidChar,'D','ASP')
when(@MidChar like '%S%')then replace(@MidChar,'S','SER')
when(@MidChar like '%Q%')then replace(@MidChar,'Q','GLN')
when(@MidChar like '%K%')then replace(@MidChar,'K','LYS')
when(@MidChar like '%I%')then replace(@MidChar,'I','ILE')
when(@MidChar like '%P%')then replace(@MidChar,'P','PRO')
when(@MidChar like '%T%')then replace(@MidChar,'T','THR')
when(@MidChar like '%F%')then replace(@MidChar,'F','PHE')
when(@MidChar like '%N%')then replace(@MidChar,'N','ASN')
when(@MidChar like '%G%')then replace(@MidChar,'G','GLY')
when(@MidChar like '%H%')then replace(@MidChar,'H','HIS')
when(@MidChar like '%L%')then replace(@MidChar,'L','LEU')
when(@MidChar like '%R%')then replace(@MidChar,'R','ARG')
when(@MidChar like '%W%')then replace(@MidChar,'W','TRP')
when(@MidChar like '%A%')then replace(@MidChar,'A','ALA')
when(@MidChar like '%V%')then replace(@MidChar,'V','VAL')
when(@MidChar like '%E%')then replace(@MidChar,'E','GLU')
when(@MidChar like '%Y%')then replace(@MidChar,'Y','TYR')
when(@MidChar like '%M%')then replace(@MidChar,'M','MET')
else @MidChar
end

set @LastCharOutput=
case 
when(@LastChar like '%C')then 'CYS'
when(@LastChar like '%D')then 'ASP'
when(@LastChar like '%S')then 'SER'
when(@LastChar like '%Q')then 'GLN'
when(@LastChar like '%K')then 'LYS'
when(@LastChar like '%I')then 'ILE'
when(@LastChar like '%P')then 'PRO'
when(@LastChar like '%T')then 'THR'
when(@LastChar like '%F')then 'PHE'
when(@LastChar like '%N')then 'ASN'
when(@LastChar like '%G')then 'GLY'
when(@LastChar like '%H')then 'HIS'
when(@LastChar like '%L')then 'LEU'
when(@LastChar like '%R')then 'ARG'
when(@LastChar like '%W')then 'TRP'
when(@LastChar like '%A')then 'ALA'
when(@LastChar like '%V')then 'VAL'
when(@LastChar like '%E')then 'GLU'
when(@LastChar like '%Y')then 'TYR'
when(@LastChar like '%M')then 'MET'
when(@LastChar like '%*')then 'Ter'
when(@LastChar like '%[0-9]%') then @LastChar
end



-- Add the T-SQL statements to compute the return value here

--set @outputString=replace(@outputString,'’','') 
RETURN replace(replace(replace(replace(replace(isnull('p.'+@FirstCharOutput,'')+isnull(@MidCharOutput,'')+isnull(@LastCharOutput,''),'zzz','fs'),'uuuu','delins'),'jjj','dup'),'ooo','del'),'0000','ins')

END
