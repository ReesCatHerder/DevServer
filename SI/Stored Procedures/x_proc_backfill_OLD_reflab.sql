CREATE procedure [SI].[x_proc_backfill_OLD_reflab] as

drop table if exists ##Existing_Curated
 select distinct id Patient_MDWID,replace(replace(UniquePatKey,' ',''),'-','') PatientKey, row_number() over(partition by replace(replace(UniquePatKey,' ',''),'-','')  order by id)as rn into ##Existing_Curated
  from Feasbiltiy_Studies.dbo.Universal_Patid_Table_g2 where id  is not null

 delete from ##Existing_Curated where rn>1
 create unique clustered index PatientKey on ##Existing_Curated(PatientKey)

UPDATE [MDW].[dbo].[MDW_LabTestData]
SET MDW_LabTestData.Patient_MDWID = lab.Patient_MDWID
FROM [MDW].[dbo].[MDW_LabTestData] AS testdata
INNER JOIN ##Existing_Curated AS lab
    ON replace(REPLACE(testdata.PatientKey, ' ', ''),'-','') = lab.PatientKey
WHERE ISNULL(testdata.Patient_MDWID, '') = '';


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





