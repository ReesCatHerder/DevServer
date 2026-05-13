

CREATE procedure [SI].[X_Medfusion_IKM_Patients]  as

drop table if exists ##Medfusion_Pats

Select distinct lab.PatientFirstName, lab.PatientLastName,lab.PatientMiddleName, cast(lab.dob as date)dob, lab.mrn, cast( null as int) Patient_MDWID,
cast( null  as varchar(50)) IKM_MRN, isnull(lab.PatientLastName,'')+'-'+isnull(lab.PatientFirstName,'')+'-'+isnull(convert(varchar(8),try_cast(lab.dob as date),112),'DOB Exception') +isnull('-'+ lab.mrn,'')
 as Lab_Demography_key,PatientKey
into ##Medfusion_Pats
from si.Medfusion_Labseq Lab with(nolock)--24626

drop table if exists ##Medfusion_Pats_Static

Select distinct lab.PatientFirstName, lab.PatientLastName,lab.PatientMiddleName, lab.dob, lab.mrn lab_mrn,Patient_MDWID,IKM_MRN,Lab_Demography_key
,cast(null as varchar(500)) as Match_rule, cast(null as int) as Numberofmatches, cast(null as varchar(500)) as IKM_Firstname,
cast(null as varchar(500)) as IKM_lastname,cast(null as varchar(500)) as IKM_DOB, ROW_NUMBER() over(partition by Lab_Demography_key order by  PatientMiddleName desc) as rn
,PatientKey
into ##Medfusion_Pats_Static
from ##Medfusion_Pats lab

delete from ##Medfusion_Pats_Static where rn>1



select * from ##Medfusion_Pats_Static

update ##Medfusion_Pats_Static
set Patient_MDWID  = MDW.IKM_PatientID ,Match_rule='MRN,PatientLastName,PatientFirstName',IKM_MRN=mdw.MRN,IKM_Firstname=mdw.PatientFirstName,IKM_lastname=mdw.PatientLastName,
IKM_DOB=mdw.DateOfBirth
From ##Medfusion_Pats  Lab
inner join MDW_Patient MDW on lab.MRN=mdw.MRN 
and replace(replace(replace(lab.PatientLastName,'jr',''),'sr',''),'.','')=replace(replace(replace(mdw.PatientLastName,'jr',''),'sr',''),'.','')
and replace(replace(replace(lab.PatientFirstName,'jr',''),'sr',''),'.','')=replace(replace(replace(mdw.PatientFirstName,'jr',''),'sr',''),'.','')
where ##Medfusion_Pats_Static.Lab_Demography_key=lab.Lab_Demography_key



DELETE FROM ##Medfusion_Pats 
where Lab_Demography_key in (select Lab_Demography_key
from ##Medfusion_Pats_Static Lab where isnull(IKM_MRN,'')<>'')


update ##Medfusion_Pats_Static
set Patient_MDWID  = MDW.IKM_PatientID ,Match_rule=mdw.Match_rule,IKM_MRN=MDW_MRN,IKM_Firstname=mdw.PatientFirstName,IKM_lastname=mdw.PatientLastName,
IKM_DOB=mdw.DateOfBirth
From (SELECT DISTINCT 
    lab.Lab_Demography_key, 
    MDW.IKM_PatientID, 
    'DOB,PatientLastName,PatientFirstName' AS Match_rule,
    mdw.MRN AS MDW_MRN,mdw.PatientFirstName,mdw.PatientLastName,mdw.DateOfBirth,
	ROW_NUMBER() OVER (PARTITION BY lab.Lab_Demography_key ORDER BY MDW.IKM_PatientID) AS PatientID_Count
   --COUNT(MDW.IKM_PatientID) OVER (PARTITION BY lab.Lab_Demography_key) AS PatientID_Count
FROM ##Medfusion_Pats Lab
INNER JOIN MDW_Patient MDW 
    ON CAST(lab.dob AS DATE) = CAST(mdw.DateOfBirth AS DATE)
    AND REPLACE(REPLACE(REPLACE(lab.PatientLastName, 'jr', ''), 'sr', ''), '.', '') = REPLACE(REPLACE(REPLACE(mdw.PatientLastName, 'jr', ''), 'sr', ''), '.', '')
    AND REPLACE(REPLACE(REPLACE(lab.PatientFirstName, 'jr', ''), 'sr', ''), '.', '') = REPLACE(REPLACE(REPLACE(mdw.PatientFirstName, 'jr', ''), 'sr', ''), '.', '')
)
MDW where ##Medfusion_Pats_Static.Lab_Demography_key=MDW.Lab_Demography_key and PatientID_Count=1


DELETE FROM ##Medfusion_Pats 
where Lab_Demography_key in (select Lab_Demography_key
from ##Medfusion_Pats_Static Lab where isnull(IKM_MRN,'')<>'')



update ##Medfusion_Pats_Static
set Patient_MDWID  = MDW.IKM_PatientID ,Match_rule=mdw.Match_rule,IKM_MRN=MDW_MRN,IKM_Firstname=mdw.PatientFirstName,IKM_lastname=mdw.PatientLastName,
IKM_DOB=mdw.DateOfBirth
From (SELECT DISTINCT 
    lab.Lab_Demography_key, 
    MDW.IKM_PatientID, 
    'MRN,PatientFirstName' AS Match_rule,
    mdw.MRN AS MDW_MRN,mdw.PatientFirstName,mdw.PatientLastName,mdw.DateOfBirth,
    ROW_NUMBER() OVER (PARTITION BY lab.Lab_Demography_key ORDER BY MDW.IKM_PatientID) AS PatientID_Count
FROM ##Medfusion_Pats Lab INNER JOIN MDW_Patient MDW ON lab.MRN = mdw.MRN
AND REPLACE(REPLACE(REPLACE(lab.PatientFirstName, 'jr', ''), 'sr', ''), '.', '') = REPLACE(REPLACE(REPLACE(mdw.PatientFirstName, 'jr', ''), 'sr', ''), '.', '')
)MDW where ##Medfusion_Pats_Static.Lab_Demography_key=MDW.Lab_Demography_key and PatientID_Count=1

DELETE FROM ##Medfusion_Pats 
where Lab_Demography_key in (select Lab_Demography_key
from ##Medfusion_Pats_Static Lab where isnull(IKM_MRN,'')<>'')

update ##Medfusion_Pats_Static
set Patient_MDWID  = MDW.IKM_PatientID ,Match_rule=mdw.Match_rule,IKM_MRN=MDW_MRN,IKM_Firstname=mdw.PatientFirstName,IKM_lastname=mdw.PatientLastName,
IKM_DOB=mdw.DateOfBirth
From (SELECT DISTINCT 
    lab.Lab_Demography_key, 
    MDW.IKM_PatientID, 
    'DOB,PatientFirstName' AS Match_rule,
    mdw.MRN AS MDW_MRN,mdw.PatientFirstName,mdw.PatientLastName,mdw.DateOfBirth,
    ROW_NUMBER() OVER (PARTITION BY lab.Lab_Demography_key ORDER BY MDW.IKM_PatientID) AS PatientID_Count
FROM ##Medfusion_Pats Lab INNER JOIN MDW_Patient MDW ON CAST(lab.dob AS DATE) = CAST(mdw.DateOfBirth AS DATE)
AND REPLACE(REPLACE(REPLACE(lab.PatientFirstName, 'jr', ''), 'sr', ''), '.', '') = REPLACE(REPLACE(REPLACE(mdw.PatientFirstName, 'jr', ''), 'sr', ''), '.', '')
)MDW where ##Medfusion_Pats_Static.Lab_Demography_key=MDW.Lab_Demography_key and PatientID_Count=1

DELETE FROM ##Medfusion_Pats 
where Lab_Demography_key in (select Lab_Demography_key
from ##Medfusion_Pats_Static Lab where isnull(IKM_MRN,'')<>'')


update ##Medfusion_Pats_Static
set Patient_MDWID  = MDW.IKM_PatientID ,Match_rule=mdw.Match_rule,IKM_MRN=MDW_MRN,IKM_Firstname=mdw.PatientFirstName,IKM_lastname=mdw.PatientLastName,
IKM_DOB=mdw.DateOfBirth
From (SELECT DISTINCT 
    lab.Lab_Demography_key, 
    MDW.IKM_PatientID, 
    'DOB,MRN' AS Match_rule,
    mdw.MRN AS MDW_MRN,mdw.PatientFirstName,mdw.PatientLastName,mdw.DateOfBirth,
    ROW_NUMBER() OVER (PARTITION BY lab.Lab_Demography_key ORDER BY MDW.IKM_PatientID) AS PatientID_Count
FROM ##Medfusion_Pats Lab INNER JOIN MDW_Patient MDW ON CAST(lab.dob AS DATE) = CAST(mdw.DateOfBirth AS DATE)
AND lab.mrn = mdw.mrn
)MDW where ##Medfusion_Pats_Static.Lab_Demography_key=MDW.Lab_Demography_key and PatientID_Count=1

DELETE FROM ##Medfusion_Pats 
where Lab_Demography_key in (select Lab_Demography_key
from ##Medfusion_Pats_Static Lab where isnull(IKM_MRN,'')<>'')


update ##Medfusion_Pats_Static
set Patient_MDWID  = MDW.IKM_PatientID ,Match_rule=mdw.Match_rule,IKM_MRN=MDW_MRN,IKM_Firstname=mdw.PatientFirstName,IKM_lastname=mdw.PatientLastName,
IKM_DOB=mdw.DateOfBirth
From (SELECT DISTINCT 
    lab.Lab_Demography_key, 
    MDW.IKM_PatientID, 
    '4 chars fname,MRN' AS Match_rule,
    mdw.MRN AS MDW_MRN,mdw.PatientFirstName,mdw.PatientLastName,mdw.DateOfBirth,
    ROW_NUMBER() OVER (PARTITION BY lab.Lab_Demography_key ORDER BY MDW.IKM_PatientID) AS PatientID_Count
FROM ##Medfusion_Pats Lab INNER JOIN MDW_Patient MDW ON 
substring(REPLACE(REPLACE(REPLACE(lab.PatientFirstName, 'jr', ''), 'sr', ''), '.', ''),1,4) =substring( REPLACE(REPLACE(REPLACE(mdw.PatientFirstName, 'jr', ''), 'sr', ''), '.', ''),1,4)
AND lab.MRN=mdw.MRN
)MDW where ##Medfusion_Pats_Static.Lab_Demography_key=MDW.Lab_Demography_key and PatientID_Count=1

DELETE FROM ##Medfusion_Pats 
where Lab_Demography_key in (select Lab_Demography_key
from ##Medfusion_Pats_Static Lab where isnull(IKM_MRN,'')<>'')

update ##Medfusion_Pats_Static
set Patient_MDWID  = MDW.IKM_PatientID ,Match_rule=mdw.Match_rule,IKM_MRN=MDW_MRN,IKM_Firstname=mdw.PatientFirstName,IKM_lastname=mdw.PatientLastName,
IKM_DOB=mdw.DateOfBirth
From (SELECT DISTINCT 
    lab.Lab_Demography_key, 
    MDW.IKM_PatientID, 
    'YYYYMM,PatientFirstName' AS Match_rule,
    mdw.MRN AS MDW_MRN,mdw.PatientFirstName,mdw.PatientLastName,mdw.DateOfBirth,
    ROW_NUMBER() OVER (PARTITION BY lab.Lab_Demography_key ORDER BY MDW.IKM_PatientID) AS PatientID_Count
FROM ##Medfusion_Pats Lab INNER JOIN MDW_Patient MDW ON convert(varchar(6),CAST(lab.dob AS DATE),112) = convert(varchar(6),CAST(mdw.DateOfBirth AS DATE),112)
AND REPLACE(REPLACE(REPLACE(lab.PatientFirstName, 'jr', ''), 'sr', ''), '.', '') = REPLACE(REPLACE(REPLACE(mdw.PatientFirstName, 'jr', ''), 'sr', ''), '.', '')
)MDW where ##Medfusion_Pats_Static.Lab_Demography_key=MDW.Lab_Demography_key and PatientID_Count=1

DELETE FROM ##Medfusion_Pats 
where Lab_Demography_key in (select Lab_Demography_key
from ##Medfusion_Pats_Static Lab where isnull(IKM_MRN,'')<>'')



update ##Medfusion_Pats_Static
set Patient_MDWID  = MDW.IKM_PatientID ,Match_rule=mdw.Match_rule,IKM_MRN=MDW_MRN,IKM_Firstname=mdw.PatientFirstName,IKM_lastname=mdw.PatientLastName,
IKM_DOB=mdw.DateOfBirth
From (SELECT DISTINCT 
    lab.Lab_Demography_key, 
    MDW.IKM_PatientID, 
    'Month,firstname' AS Match_rule,
    mdw.MRN AS MDW_MRN,mdw.PatientFirstName,mdw.PatientLastName,mdw.DateOfBirth,
    ROW_NUMBER() OVER (PARTITION BY lab.Lab_Demography_key ORDER BY MDW.IKM_PatientID) AS PatientID_Count
FROM ##Medfusion_Pats Lab INNER JOIN MDW_Patient MDW ON 
 month(CAST(lab.dob AS DATE)) =month(CAST(mdw.DateOfBirth AS DATE))
AND REPLACE(REPLACE(REPLACE(lab.PatientFirstName, 'jr', ''), 'sr', ''), '.', '') = REPLACE(REPLACE(REPLACE(mdw.PatientFirstName, 'jr', ''), 'sr', ''), '.', '')
)MDW where ##Medfusion_Pats_Static.Lab_Demography_key=MDW.Lab_Demography_key and PatientID_Count=1

DELETE FROM ##Medfusion_Pats 
where Lab_Demography_key in (select Lab_Demography_key
from ##Medfusion_Pats_Static Lab where isnull(IKM_MRN,'')<>'')


update ##Medfusion_Pats_Static
set Patient_MDWID  = MDW.IKM_PatientID ,Match_rule=mdw.Match_rule,IKM_MRN=MDW_MRN,IKM_Firstname=mdw.PatientFirstName,IKM_lastname=mdw.PatientLastName,
IKM_DOB=mdw.DateOfBirth
From (SELECT DISTINCT 
    lab.Lab_Demography_key, 
    MDW.IKM_PatientID, 
    'Month,Switched firstname as lastname' AS Match_rule,
    mdw.MRN AS MDW_MRN,mdw.PatientFirstName,mdw.PatientLastName,mdw.DateOfBirth,
    ROW_NUMBER() OVER (PARTITION BY lab.Lab_Demography_key ORDER BY MDW.IKM_PatientID) AS PatientID_Count
FROM ##Medfusion_Pats Lab INNER JOIN MDW_Patient MDW ON 
 month(CAST(lab.dob AS DATE)) =month(CAST(mdw.DateOfBirth AS DATE))
AND REPLACE(REPLACE(REPLACE(lab.PatientLastName, 'jr', ''), 'sr', ''), '.', '') = REPLACE(REPLACE(REPLACE(mdw.PatientFirstName, 'jr', ''), 'sr', ''), '.', '')
)MDW where ##Medfusion_Pats_Static.Lab_Demography_key=MDW.Lab_Demography_key and PatientID_Count=1

DELETE FROM ##Medfusion_Pats 
where Lab_Demography_key in (select Lab_Demography_key
from ##Medfusion_Pats_Static Lab where isnull(IKM_MRN,'')<>'')




update ##Medfusion_Pats_Static
set Patient_MDWID  = MDW.IKM_PatientID ,Match_rule=mdw.Match_rule,IKM_MRN=MDW_MRN,IKM_Firstname=mdw.PatientFirstName,IKM_lastname=mdw.PatientLastName,
IKM_DOB=mdw.DateOfBirth
From (SELECT DISTINCT 
    lab.Lab_Demography_key, 
    MDW.IKM_PatientID, 
    'lastname,DOB' AS Match_rule,
    mdw.MRN AS MDW_MRN,mdw.PatientFirstName,mdw.PatientLastName,mdw.DateOfBirth,
    ROW_NUMBER() OVER (PARTITION BY lab.Lab_Demography_key ORDER BY MDW.IKM_PatientID) AS PatientID_Count
FROM ##Medfusion_Pats Lab INNER JOIN MDW_Patient MDW ON 
 (CAST(lab.dob AS DATE)) =(CAST(mdw.DateOfBirth AS DATE))
AND REPLACE(REPLACE(REPLACE(lab.PatientLastName, 'jr', ''), 'sr', ''), '.', '') = REPLACE(REPLACE(REPLACE(mdw.PatientLastName, 'jr', ''), 'sr', ''), '.', '')
)MDW where ##Medfusion_Pats_Static.Lab_Demography_key=MDW.Lab_Demography_key and PatientID_Count=1

DELETE FROM ##Medfusion_Pats 
where Lab_Demography_key in (select Lab_Demography_key
from ##Medfusion_Pats_Static Lab where isnull(IKM_MRN,'')<>'')

update ##Medfusion_Pats_Static
set Patient_MDWID  = MDW.IKM_PatientID ,Match_rule=mdw.Match_rule,IKM_MRN=MDW_MRN,IKM_Firstname=mdw.PatientFirstName,IKM_lastname=mdw.PatientLastName,
IKM_DOB=mdw.DateOfBirth
From (SELECT DISTINCT 
    lab.Lab_Demography_key, 
    MDW.IKM_PatientID, 
    'MRN' AS Match_rule,
    mdw.MRN AS MDW_MRN,mdw.PatientFirstName,mdw.PatientLastName,mdw.DateOfBirth,
    ROW_NUMBER() OVER (PARTITION BY lab.Lab_Demography_key ORDER BY MDW.IKM_PatientID) AS PatientID_Count
FROM ##Medfusion_Pats Lab INNER JOIN MDW_Patient MDW ON 
 lab.mrn=mdw.MRN
)MDW where ##Medfusion_Pats_Static.Lab_Demography_key=MDW.Lab_Demography_key and PatientID_Count=1

DELETE FROM ##Medfusion_Pats 
where Lab_Demography_key in (select Lab_Demography_key
from ##Medfusion_Pats_Static Lab where isnull(IKM_MRN,'')<>'')

create unique clustered index idx_Lab_Demography_key on ##Medfusion_Pats_Static(Lab_Demography_key)

select Lab_Demography_key,count(*) from ##Medfusion_Pats_Static  group by Lab_Demography_key order by 2 desc

drop table if exists ##Existing_Curated
 select distinct  Patient_MDWID,replace(replace(PatientKey,' ',''),'-','') PatientKey, row_number() over(partition by replace(replace(PatientKey,' ',''),'-','')  order by Patient_MDWID)as rn into ##Existing_Curated
  from ##Medfusion_Pats_Static  where isnull(Patient_MDWID,'')<>''

 delete from ##Existing_Curated where rn>1
 create unique clustered index PatientKey on ##Existing_Curated(PatientKey)

UPDATE [MDW].[dbo].[MDW_LabTestData]
SET MDW_LabTestData.Patient_MDWID = lab.Patient_MDWID
FROM [MDW].[dbo].[MDW_LabTestData] AS testdata
INNER JOIN ##Existing_Curated AS lab
    ON replace(REPLACE(testdata.PatientKey, ' ', ''),'-','') = lab.PatientKey
WHERE  ReferenceLab='Medfusion'
select Distinct PatientKey from   
[MDW].[dbo].[MDW_LabTestData] where ReferenceLab='Medfusion' and isnull(Patient_MDWID,'')=''
--select * from ##Foundation_Pats_Static
--and patient_mdwid is null

--select * from ##Medfusion_Pats_Static where isnull(IKM_MRN,'')<>''
delete from SI.PatID_Exceptions where ReferenceLab='Medfusion'
insert into   SI.PatID_Exceptions
 select PatientFirstName,PatientLastName,PatientMiddleName,DOB,MRN,Lab_Demography_key,'Medfusion' as ReferenceLab 
from ##Medfusion_Pats


select * from SI.PatID_Exceptions where ReferenceLab='Medfusion'




 

