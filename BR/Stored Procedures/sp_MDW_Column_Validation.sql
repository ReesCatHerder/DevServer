

-- =============================================
-- Author:		Srithaj
-- Create date: 3/5/2026
-- Description:	This stored proc validates all the columns in the source table (parameter1)
--				after copying the source data to the Daily table. 
--				Only records after the last Load date will be copied
--				Columns to be validated needs to be in the MDW.[BR].Column_Validation_Driver table
-- =============================================
CREATE PROCEDURE [BR].[sp_MDW_Column_Validation] 
	@str_srcTble  VARCHAR(500)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

--for testing
--DECLARE @str_srcTble  VARCHAR(500) = 'MDW.BR.Caris_ReportTable'; 

DECLARE @str_Var1  VARCHAR(5000), @str_Var2  VARCHAR(5000), @str_colNames  VARCHAR(5000);
DECLARE @str_DestTble  VARCHAR(500), @str_errTbl  VARCHAR(500), @src_daily_table VARCHAR(500);
DECLARE @Last_update_dt VARCHAR(50);

-- Copy the source table data to the Daily table. append the 'Daily' to generate temp file name
Set @src_daily_table = @str_srcTble + '_Daily'; -- + try_CONVERT(VARCHAR(20), GETDATE(), 112);


--Get the Destination table and Err table names and the LastUpdateDate
select @str_DestTble = DestTableName, @str_errTbl = ErrTableName, @Last_update_dt = try_convert(varchar(10), LastUpdateDate, 120)
from (
select distinct DestTableName, ErrTableName, LastUpdateDate  from MDW.[BR].Column_Validation_Driver 
where SrcTableName = @str_srcTble)
T1;

-- Truncate the daily table
SET @str_Var1 = 'TRUNCATE TABLE ' + @src_daily_table + ';';
EXEC(@str_Var1);

-- Copy source table into the temp table
SET @str_Var1 = 'insert into ' + @src_daily_table + ' select * from ' + @str_srcTble + ' where LoadDtm > ''' + @Last_update_dt + ''';';
EXEC(@str_Var1);



-- Get the list of Critical column names which are strings to @str_colNames and also the where condition text to @str_Var1
select @str_colNames = string_agg(srcColumnName, ', '),
@str_Var1 = string_agg(srcColumnName + ' Is null' , ' OR ') -- + srcColumnName + ' = '''' ' )
+ ' OR ' + string_agg(srcColumnName +  ' = ' + '''' + '''', ' OR ') 
from MDW.[BR].Column_Validation_Driver
where SrcTableName = @str_srcTble
and TypeOfValidation = 'null' -- 'date'
and InfoOrCrit = 'C'; -- 'I'

--print @str_colNames;
--print @str_Var1;

if @str_colNames is not null
begin
	-- Generate the dynamic sql to insert all Critical, text columns into err table
	select @str_Var2 = 'insert into ' +  @str_errTbl + ' select distinct *,' + '''One of the Critical columns- ' + @str_colNames 
	+ ' is null'' as err_desc, ''C'' as infoOrCrit, null as err_Date, null as Res_Date' + 
	+ ' from ' + @src_daily_table + ' where ' + @str_Var1 ;

	--print @str_Var2;
	EXEC (@str_Var2);

	 -- now delete those records from tmp src table
	select @str_Var2 = 'delete from ' + 
	@src_daily_table + ' where ' + @str_Var1;

	--print @str_Var2;
	EXEC (@str_Var2);
end
-- Get the list of Critical column names which are date values to @str_colNames and also the where condition text to @str_Var1
select @str_colNames = string_agg(srcColumnName, ', '),
@str_Var1 = string_agg('try_convert(varchar, substring(' + srcColumnName + ', 1,10), 23) is null' , ' OR ')
from MDW.[BR].Column_Validation_Driver
where SrcTableName = @str_srcTble
and TypeOfValidation = 'date'
and InfoOrCrit = 'C'; -- 'I'

if @str_colNames is not null
begin
	-- Generate the dynamic sql to insert all Critical, date columns into err table
	select @str_Var2 = 'insert into ' +  @str_errTbl + ' select distinct *,' + '''One of the Critical columns- ' + @str_colNames 
	+ ' is null'' as err_desc, ''C'' as infoOrCrit, null as err_Date, null as Res_Date' + 
	+ ' from ' + @src_daily_table + ' where ' + @str_Var1;

	--print @str_Var2;
	EXEC (@str_Var2);

	 -- now delete those records from tmp src table
	select @str_Var2 = 'delete from ' + 
	@src_daily_table + ' where ' + @str_Var1;

	--print @str_Var2;
	EXEC (@str_Var2);
end 
-- Get the list of Informational column names which are strings to @str_colNames and also the where condition text to @str_Var1
select @str_colNames = string_agg(srcColumnName, ', '),
@str_Var1 = string_agg(srcColumnName + ' Is null' , ' OR ') -- + srcColumnName + ' = '''' ' )
+ ' OR ' + string_agg(srcColumnName +  ' = ' + '''' + '''', ' OR ') 
from MDW.[BR].Column_Validation_Driver
where SrcTableName = @str_srcTble
and TypeOfValidation = 'null' -- 'date'
and InfoOrCrit = 'I';

if @str_colNames is not null
begin
	-- Generate the dynamic sql to insert all Critical, text columns into err table
	select @str_Var2 = 'insert into ' +  @str_errTbl + ' select distinct *,' + '''One of the Informational columns- ' + @str_colNames 
	+ ' is null'' as err_desc, ''I'' as infoOrCrit, null as err_Date, null as Res_Date' + 
	+ ' from ' + @src_daily_table + ' where ' + @str_Var1;

	--print @str_Var2;
	EXEC (@str_Var2);
end
-- Get the list of Informational column names which are date values to @str_colNames and also the where condition text to @str_Var1
select @str_colNames = string_agg(srcColumnName, ', '),
@str_Var1 = string_agg('try_convert(varchar, substring(' + srcColumnName + ', 1,10), 23) is null' , ' OR ')
from MDW.[BR].Column_Validation_Driver
where SrcTableName = @str_srcTble
and TypeOfValidation = 'date'
and InfoOrCrit = 'I';

if @str_colNames is not null
begin
	-- Generate the dynamic sql to insert all Critical, date columns into err table
	select @str_Var2 = 'insert into ' +  @str_errTbl + ' select distinct *,' + '''One of the Informational columns- ' + @str_colNames 
	+ ' is null'' as err_desc, ''I'' as infoOrCrit, null as err_Date, null as Res_Date' + 
	+ ' from ' + @src_daily_table + ' where ' + @str_Var1;

	--print @str_Var2;
	EXEC (@str_Var2);
end
--Update the err_date in Error table for all the newly inserted records (where err_Date is null)
declare @date_str varchar(20);;
SELECT @date_str = try_CONVERT(VARCHAR(20), GETDATE(), 23);

SET @str_Var1 = 'update ' + @str_errTbl + 
' set err_Date = try_CONVERT(date, ''' + @date_str + ''', 23) where err_Date is null;'

--print @str_Var1;
EXEC (@str_Var1);


END
