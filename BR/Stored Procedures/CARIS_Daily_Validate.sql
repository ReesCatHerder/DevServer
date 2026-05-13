
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [BR].[CARIS_Daily_Validate]

AS
BEGIN
Set nocount on;


DECLARE @Latest_Date DATE;
select  @Latest_Date = try_convert(date, max(Loaded_Date), 112)
from MDW.[BR].[Caris_Staging_Data_Daily] ;

--print (@Latest_Date)

Insert into mdw.br.Err_Caris_Staging_Data_Daily 
Select t1.*, 'C' as InfoOrcrit, 'Critical field missing - LName, FName, DOB' as ErDescription, NULL, NULL
From MDW.br.Caris_Staging_Data_Daily T1
Where Cast(loaded_date as date)=@Latest_Date
and (T1.[Patient Last Name] is null or trim([Patient Last Name])=''
Or t1.[Patient First Name] is null or trim([patient first name])=''
Or t1.[Patient DOB] is null or trim([Patient DOB])='')

Insert into MDW.[BR].[Err_Caris_Staging_Data_Daily]
select T1.*,  'I' as InfoOrCrit, 'Location Name/Master Location Id/Location Billing Zip is null or Empty' as [ErDescription], NULL, NULL
from MDW.[BR].[Caris_Staging_Data_Daily] T1
where try_convert(date, Loaded_Date, 112) = @Latest_Date and
([Location Name] is null or trim([Location Name]) = ''
OR [Master Location Id] is null or trim([Master Location Id]) = ''
OR [Location Billing Zip] is null or trim([Location Billing Zip]) = '');

Update br.Caris_Staging_Data_Daily set [Master Location Id] = NULL where [Master Location Id] =''
Update br.Caris_Staging_Data_Daily set [Location Name] = NULL where [Location Name] =''
Update br.Caris_Staging_Data_Daily set [Location Billing Zip] = NULL where [Location Billing Zip] =''



Insert into MDW.[BR].[Err_Caris_Staging_Data_Daily]
select T1.*,  'I' as InfoOrCrit, 'NPI/Accession_Number is null or Empty' as [ErDescription], NULL, NULL
from MDW.[BR].[Caris_Staging_Data_Daily] T1
where try_convert(date, Loaded_Date, 112) = @Latest_Date and
([NPI] is null or trim([NPI]) = ''
OR [Accession Number] is null or trim([Accession Number]) = '');

Update br.Caris_Staging_Data_Daily set NPI = NULL where NPI =''
Update br.Caris_Staging_Data_Daily set [Accession Number] = NULL where [Accession Number] =''



Insert into MDW.[BR].[Err_Caris_Staging_Data_Daily]
select T1.*,  'I' as InfoOrCrit, 'Patient Gender/Patient Zip is null or Empty' as [ErDescription], NULL, NULL
from MDW.[BR].[Caris_Staging_Data_Daily] T1
where try_convert(date, Loaded_Date, 112) = @Latest_Date and
(/*[Patient DOB] is null or trim([Patient DOB]) = ''
OR*/ [Patient Gender] is null or trim([Patient Gender]) = ''
OR [Patient Zip] is null or trim([Patient Zip]) = '');

Update br.Caris_Staging_Data_Daily set [Patient Gender] = NULL where [Patient Gender] =''
Update br.Caris_Staging_Data_Daily set [Patient Zip] = NULL where [Patient Zip] =''


Insert into MDW.[BR].[Err_Caris_Staging_Data_Daily]
select T1.*,  'I' as InfoOrCrit, 'Case Collection Date/Case Ordered Date/First Specimen Received Date/Test Created Time/Test Signed Time is null or Empty' as [ErDescription], NULL, NULL
from MDW.[BR].[Caris_Staging_Data_Daily] T1
where try_convert(date, Loaded_Date, 112) = @Latest_Date and
([Case Collection Date] is null or trim([Case Collection Date]) = ''
OR [Case Ordered Date] is null or trim([Case Ordered Date]) = ''
OR [First Specimen Received Date] is null or trim([First Specimen Received Date]) = ''
OR [Test Created Time] is null or trim([Test Created Time]) = ''
OR [Test Signed Time] is null or trim([Test Signed Time]) = '');

Update br.Caris_Staging_Data_Daily set [Case Collection Date] = NULL where [Case Collection Date] =''
Update br.Caris_Staging_Data_Daily set [Case Ordered Date] = NULL where [Case Ordered Date] =''
Update br.Caris_Staging_Data_Daily set [First Specimen Received Date] = NULL where [First Specimen Received Date] =''
Update br.Caris_Staging_Data_Daily set [Test Created Time] = NULL where [Test Created Time] =''
Update br.Caris_Staging_Data_Daily set [Test Signed Time] = NULL where [Test Signed Time] =''



Insert into MDW.[BR].[Err_Caris_Staging_Data_Daily]
select T1.*,  'I' as InfoOrCrit, 'Specimen Site/Specimen Type is null or Empty' as [ErDescription], NULL, NULL
from MDW.[BR].[Caris_Staging_Data_Daily] T1
where try_convert(date, Loaded_Date, 112) = @Latest_Date and
([Specimen Site] is null or trim([Specimen Site]) = ''
OR [Specimen Type] is null or trim([Specimen Type]) = '');


Insert into MDW.[BR].[Err_Caris_Staging_Data_Daily]
select T1.*,  'I' as InfoOrCrit, 'Technology/Biomarker/Lab Report Type is null or Empty' as [ErDescription], NULL, NULL
from MDW.[BR].[Caris_Staging_Data_Daily] T1
where try_convert(date, Loaded_Date, 112) = @Latest_Date and
([Technology] is null or trim([Technology]) = ''
OR [Biomarker] is null or trim([Biomarker]) = ''
OR [Test Result] is null or trim([Test Result]) = ''
OR [Lab Report Type] is null or trim([Lab Report Type]) = '');

--Insert into MDW.[BR].[Err_Caris_Staging_Data_Daily]
--select T1.*,  'I' as InfoOrCrit, 'Test Result is null or Empty' as [ErDescription], NULL, NULL
--from MDW.[BR].[Caris_Staging_Data_Daily] T1
--where try_convert(date, Loaded_Date, 112) = @Latest_Date and
--([Test Result] is null or trim([Test Result]) = '');


END
