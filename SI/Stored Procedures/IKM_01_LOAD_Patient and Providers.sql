
-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [SI].[IKM_01_LOAD_Patient and Providers]

AS
BEGIN

	SET NOCOUNT ON;
Truncate Table MDW_Patient
insert into MDW_Patient
SELECT pat.ID,
tok.TOKANIZED_PUBLICID,
pat.LASTNAME + ', ' + pat.FIRSTNAME + ' ' + isnull(pat.middlename, '') as FullName,
pat.LASTNAME,
pat. FIRSTNAME,
pat.MIDDLENAME,
pat.GENDER,
pat.dob,
pat.DATEOFDEATH,
pat.DATEOFHOSPICE,
pat.PRIMARYID,
pat.id as IKMID,
pat.STATUS

From Ontada_Incremental.reporting.patient pat
left join Ontada_Incremental.reporting.uc_PATIENT_TOKANIZATION tok on pat.PRIMARYID=tok.MRN
where pat.status <> 'Merged'


truncate table dbo.mdw_provider
Insert into dbo.MDW_Provider (ProviderNPI,Provider_LastName,Provider_FirstName,Provider_MiddleName,Provider_FullName,Provider_Specialty,IKM_ProviderID)

Select
NPI,
LastName,
FirstName,
Middle,
LastName + ',' + FirstName as FullName,
Specialty,
NULL as IKMID
From Physician.dbo.Physician_Roaster a left join mdw_provider b on a.NPI=b.ProviderNPI
left join mdw_provider c on a.LastName=c.Provider_LastName and a.FirstName=c.Provider_FirstName
where b.MDW_ProviderID is null and c.MDW_ProviderID is null

Update a
SET a.IKM_ProviderID = b.ID
from MDW_Provider a join  Ontada_Incremental.Reporting.users b on a.ProviderNPI=b.NPI where a.MDW_ProviderID is null


END
