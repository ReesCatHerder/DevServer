
CREATE procedure [SI].[x_proc_backfill_manual] as

drop table if exists ##Existing_Curated
 select distinct id Patient_MDWID,replace(replace(PatientKey,' ',''),'-','') PatientKey, row_number() over(partition by replace(replace(PatientKey,' ',''),'-','')  order by id)as rn into ##Existing_Curated
  from (SELECT distinct a.PRIMARYID,b.id,b.FIRSTNAME IKM_first_name,b.LASTNAME IKM_last_name,b.MIDDLENAME IKM_Middlename,
b.dob IKM_DOB, a.FIRSTNAME MDW_Firstname,a.LASTNAME MDW_last_name,a.DOB MDW_DOB,
replace(replace(ltrim(rtrim(a.LASTNAME))+','+ltrim(rtrim(a.FIRSTNAME))+convert(varchar(8),cast(a.DOB as date),112) ,' ',''),'-','') as PatientKey
  FROM [MDW].[SI].[PatID_Exceptions_Manual_Curation_History] a inner join Ontada_Incremental.Reporting.patient b on a.PRIMARYID=b.PRIMARYID) a where id  is not null




 delete from ##Existing_Curated where rn>1
 create unique clustered index PatientKey on ##Existing_Curated(PatientKey)

UPDATE [MDW].[dbo].[MDW_LabTestData]
SET MDW_LabTestData.Patient_MDWID = lab.Patient_MDWID
FROM [MDW].[dbo].[MDW_LabTestData] AS testdata
INNER JOIN ##Existing_Curated AS lab
    ON replace(REPLACE(testdata.PatientKey, ' ', ''),'-','') = lab.PatientKey
WHERE ISNULL(testdata.Patient_MDWID, '') = '';

delete from   SI.PatID_Exceptions  where 
replace(replace(ltrim(rtrim(PatientLastName))+','+ltrim(rtrim(PatientFirstName))+convert(varchar(8),cast(DOB as date),112) ,' ',''),'-','')
in ( select patientkey from  ##Existing_Curated)



--select distinct PatientKey,Patient_MDWID,ReferenceLab
--from [MDW].[dbo].[MDW_LabTestData] testdata
--where ISNULL(testdata.Patient_MDWID, '') = ''


--select distinct count(distinct PatientKey) Total_Patients,
--Count(distinct case when ISNULL(testdata.Patient_MDWID, '') = '' then PatientKey end) as Missing_IKM_mapping
--,ReferenceLab
--from [MDW].[dbo].[MDW_LabTestData] testdata  group by  ReferenceLab
----where ISNULL(testdata.Patient_MDWID, '') = ''








delete from SI.PatID_Exceptions where isnull(PatientLastName,'')+','+isnull(PatientFirstName,'')+'-'+convert(varchar(8),try_cast(DOB as date),112)
in (select distinct Replace(PatientKey,' ','') from MDW_LabTestData where ISNULL(Patient_MDWID, '') <> '')





