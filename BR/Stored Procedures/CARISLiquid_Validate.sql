
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [BR].[CARISLiquid_Validate]

AS
BEGIN


DECLARE @Latest_Date DATE;
select  @Latest_Date = try_convert(date, max(Loaded_Date), 112)
from MDW.[BR].[CarisLiquid_CSVs] ;

--print (@Latest_Date)

Insert into mdw.br.Err_CarisLiquid
Select t1.*, 'C' as InfoOrcrit, 'Critical field missing - LName, FName, DOB' as ErDescription, NULL, NULL
From MDW.br.CarisLiquid_CSVs T1
Where Cast(loaded_date as date)=@Latest_Date
and (T1.[Patient Last Name] is null or trim([Patient Last Name])=''
Or t1.[Patient First Name] is null or trim([patient first name])=''
Or t1.[Patient DOB] is null or trim([Patient DOB])='')

Insert into MDW.[BR].[Err_CarisLiquid]
select T1.*,  'I' as InfoOrCrit, 'Location Name/Master Location Id/Location Billing Zip is null or Empty' as [ErDescription], NULL, NULL
from MDW.[BR].[CarisLiquid_CSVs] T1
where try_convert(date, Loaded_Date, 112) = @Latest_Date and
([Location Name] is null or trim([Location Name]) = ''
OR [Master Location Id] is null or trim([Master Location Id]) = ''
OR [Location Billing Zip] is null or trim([Location Billing Zip]) = '');

Update mdw.br.CarisLiquid_CSVs set [Location Name] = null where [Location Name]=''
Update mdw.br.CarisLiquid_CSVs set [Master Location Id] = null where [Master Location Id]=''
Update mdw.br.CarisLiquid_CSVs set [Location Billing Zip] = null where [Location Billing Zip]=''

Insert into MDW.[BR].[Err_CarisLiquid]
select T1.*,  'I' as InfoOrCrit, 'NPI/Accession_Number is null or Empty' as [ErDescription], NULL, NULL
from MDW.[BR].[CarisLiquid_CSVs] T1
where try_convert(date, Loaded_Date, 112) = @Latest_Date and
([NPI] is null or trim([NPI]) = ''
OR [Accession Number] is null or trim([Accession Number]) = '');

Update mdw.br.CarisLiquid_CSVs set NPI = null where NPI=''
Update mdw.br.CarisLiquid_CSVs set [Accession Number] = null where [Accession Number]=''


Insert into MDW.[BR].[Err_CarisLiquid]
select T1.*,  'I' as InfoOrCrit, 'Patient Gender/Patient Zip is null or Empty' as [ErDescription], NULL, NULL
from MDW.[BR].[CarisLiquid_CSVs] T1
where try_convert(date, Loaded_Date, 112) = @Latest_Date and
(/*[Patient DOB] is null or trim([Patient DOB]) = ''
OR*/ [Patient Gender] is null or trim([Patient Gender]) = ''
OR [Patient Zip] is null or trim([Patient Zip]) = '');

Update mdw.br.CarisLiquid_CSVs set [Patient Gender] = null where [Patient Gender]=''
Update mdw.br.CarisLiquid_CSVs set [Patient Zip] = null where [Patient Zip]=''

Insert into MDW.[BR].[Err_CarisLiquid]
select T1.*,  'I' as InfoOrCrit, 'Case Collection Date/Case Ordered Date/First Specimen Received Date/Test Created Time/Test Signed Time is null or Empty' as [ErDescription], NULL, NULL
from MDW.[BR].[CarisLiquid_CSVs] T1
where try_convert(date, Loaded_Date, 112) = @Latest_Date and
([Case Collection Date] is null or trim([Case Collection Date]) = ''
OR [Case Ordered Date] is null or trim([Case Ordered Date]) = ''
OR [First Specimen Received Date] is null or trim([First Specimen Received Date]) = ''
OR [Test Created Time] is null or trim([Test Created Time]) = ''
OR [Test Signed Time] is null or trim([Test Signed Time]) = '');

Update mdw.br.CarisLiquid_CSVs set [Case Collection Date] = null where [Case Collection Date]=''
Update mdw.br.CarisLiquid_CSVs set [Case Ordered Date] = null where [Case Ordered Date]=''
Update mdw.br.CarisLiquid_CSVs set [First Specimen Received Date] = null where [First Specimen Received Date]=''
Update mdw.br.CarisLiquid_CSVs set [Test Created Time] = null where [Test Created Time]=''
Update mdw.br.CarisLiquid_CSVs set [Test Signed Time] = null where [Test Signed Time]=''


Insert into MDW.[BR].[Err_CarisLiquid]
select T1.*,  'I' as InfoOrCrit, 'Specimen Site/Specimen Type is null or Empty' as [ErDescription], NULL, NULL
from MDW.[BR].[CarisLiquid_CSVs] T1
where try_convert(date, Loaded_Date, 112) = @Latest_Date and
([Specimen Site] is null or trim([Specimen Site]) = ''
OR [Specimen Type] is null or trim([Specimen Type]) = '');

Update mdw.br.CarisLiquid_CSVs set [Specimen Site] = null where [Specimen Site]=''
Update mdw.br.CarisLiquid_CSVs set [Specimen Type] = null where [Specimen Type]=''


Insert into MDW.[BR].[Err_CarisLiquid]
select T1.*,  'I' as InfoOrCrit, 'Technology/Biomarker/Lab Report Type is null or Empty' as [ErDescription], NULL, NULL
from MDW.[BR].[CarisLiquid_CSVs] T1
where try_convert(date, Loaded_Date, 112) = @Latest_Date and
([Technology] is null or trim([Technology]) = ''
OR [Biomarker] is null or trim([Biomarker]) = ''
OR [Test Result] is null or trim([Test Result]) = '')

Update mdw.br.CarisLiquid_CSVs set Technology = null where Technology=''
Update mdw.br.CarisLiquid_CSVs set Biomarker = null where Biomarker=''
Update mdw.br.CarisLiquid_CSVs set [Test Result] = null where [Test Result]=''

--Insert into MDW.[BR].[Err_CarisLiquid]
--select T1.*,  'I' as InfoOrCrit, 'Test Result is null or Empty' as [ErDescription], NULL, NULL
--from MDW.[BR].[CarisLiquid_CSVs] T1
--where try_convert(date, Loaded_Date, 112) = @Latest_Date and
--([Test Result] is null or trim([Test Result]) = '');

END
