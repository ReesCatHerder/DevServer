








CREATE   procedure [dbo].[Proc_MDW_Patid_Table] as 

drop table if exists ##caris_Pats

 

Select distinct lab.PatientFirstName as MDW_PatientFirstName,
lab.PatientLastName  MDW_PatientLastName,lab.PatientMiddleName MDW_PatientMiddleName, cast(lab.dob as date)MDW_dob, lab.mrn, cast( null as int) id,
cast( null  as varchar(50)) IKM_MRN, isnull(lab.PatientLastName,'')+'-'+isnull(lab.PatientFirstName,'')+'-'+convert(varchar(8),cast(lab.DOB as date),112) +isnull('-'+ lab.mrn,'')
as Lab_Demography_key,PatientKey,'Tempus' source
into ##caris_Pats
from MDW.si.MDW_Std_Tempus Lab with(nolock)
union all
Select distinct lab.PatientFirstName as MDW_PatientFirstName,
lab.PatientLastName  MDW_PatientLastName,lab.PatientMiddleName MDW_PatientMiddleName, cast(lab.dob as date)MDW_dob, lab.mrn, cast( null as int) id,
cast( null  as varchar(50)) IKM_MRN, isnull(lab.PatientLastName,'')+'-'+isnull(lab.PatientFirstName,'')+'-'+convert(varchar(8),cast(lab.DOB as date),112) +isnull('-'+ lab.mrn,'')
as Lab_Demography_key,PatientKey,'CVP' source
from MDW.si.MDW_Std_CVP Lab with(nolock)
union all
Select distinct lab.PatientFirstName as MDW_PatientFirstName,
lab.PatientLastName  MDW_PatientLastName,lab.PatientMiddleName MDW_PatientMiddleName, cast(lab.dob as date)MDW_dob, lab.mrn, cast( null as int) id,
cast( null  as varchar(50)) IKM_MRN, isnull(lab.PatientLastName,'')+'-'+isnull(lab.PatientFirstName,'')+'-'+convert(varchar(8),cast(lab.DOB as date),112) +isnull('-'+ lab.mrn,'')
as Lab_Demography_key,PatientKey,'Fundation' source
from MDW.si.MDW_Std_Foundation Lab with(nolock)
union all
Select distinct lab.PatientFirstName as MDW_PatientFirstName,
lab.PatientLastName  MDW_PatientLastName,lab.PatientMiddleName MDW_PatientMiddleName, cast(lab.dob as date)MDW_dob, lab.mrn, cast( null as int) id,
cast( null  as varchar(50)) IKM_MRN, isnull(lab.PatientLastName,'')+'-'+isnull(lab.PatientFirstName,'')+'-'+convert(varchar(8),try_cast(lab.DOB as date),112) +isnull('-'+ lab.mrn,'')
as Lab_Demography_key,PatientKey,'GreatDB' source
from MDW.si.MDW_Std_GreatDB Lab with(nolock)
union all
Select distinct lab.PatientFirstName as MDW_PatientFirstName,
lab.PatientLastName  MDW_PatientLastName,lab.PatientMiddleName MDW_PatientMiddleName, cast(lab.dob as date)MDW_dob, lab.mrn, cast( null as int) id,
cast( null  as varchar(50)) IKM_MRN, isnull(lab.PatientLastName,'')+'-'+isnull(lab.PatientFirstName,'')+'-'+convert(varchar(8),cast(lab.DOB as date),112) +isnull('-'+ lab.mrn,'')
as Lab_Demography_key,PatientKey,'Guardant' source
from MDW.si.MDW_Std_Guardant Lab with(nolock)
union all
Select distinct lab.PatientFirstName as MDW_PatientFirstName,
lab.PatientLastName  MDW_PatientLastName,lab.PatientMiddleName MDW_PatientMiddleName, cast(lab.dob as date)MDW_dob, lab.mrn, cast( null as int) id,
cast( null  as varchar(50)) IKM_MRN, isnull(lab.PatientLastName,'')+'-'+isnull(lab.PatientFirstName,'')+'-'+convert(varchar(8),cast(lab.DOB as date),112) +isnull('-'+ lab.mrn,'')
as Lab_Demography_key,PatientKey,'IKM' source
from MDW.si.MDW_Std_IKM Lab with(nolock)
union all
Select distinct lab.PatientFirstName as MDW_PatientFirstName,
lab.PatientLastName  MDW_PatientLastName,lab.PatientMiddleName MDW_PatientMiddleName, cast(lab.dob as date)MDW_dob, lab.mrn, cast( null as int) id,
cast( null  as varchar(50)) IKM_MRN, isnull(lab.PatientLastName,'')+'-'+isnull(lab.PatientFirstName,'')+'-'+convert(varchar(8),cast(lab.DOB as date),112) +isnull('-'+ lab.mrn,'')
as Lab_Demography_key,PatientKey,'Medfusion_Labseq' source
from MDW.si.MDW_Std_Medfusion_Labseq Lab with(nolock)
union all
Select distinct lab.PatientFirstName as MDW_PatientFirstName,
lab.PatientLastName  MDW_PatientLastName,lab.PatientMiddleName MDW_PatientMiddleName, try_cast(lab.dob as date)MDW_dob, lab.mrn, cast( null as int) id,
cast( null  as varchar(50)) IKM_MRN, isnull(lab.PatientLastName,'')+'-'+isnull(lab.PatientFirstName,'')+'-'+convert(varchar(8),try_cast(lab.DOB as date),112) +isnull('-'+ lab.mrn,'')
as Lab_Demography_key,PatientKey,'Natera' source
from MDW.si.MDW_Std_Natera Lab with(nolock)
union all
Select distinct lab.PatientFirstName as MDW_PatientFirstName,
lab.PatientLastName  MDW_PatientLastName,lab.PatientMiddleName MDW_PatientMiddleName, cast(lab.dob as date)MDW_dob, lab.mrn, cast( null as int) id,
cast( null  as varchar(50)) IKM_MRN, isnull(lab.PatientLastName,'')+'-'+isnull(lab.PatientFirstName,'')+'-'+convert(varchar(8),cast(lab.DOB as date),112) +isnull('-'+ lab.mrn,'')
as Lab_Demography_key,PatientKey,'Neogenomics' source
from MDW.si.MDW_Std_Neogenomics Lab with(nolock)

union all
Select distinct lab.PatientFirstName as MDW_PatientFirstName,
lab.PatientLastName  MDW_PatientLastName,lab.PatientMiddleName MDW_PatientMiddleName, cast(lab.dob as date)MDW_dob, lab.mrn, cast( null as int) id,
cast( null  as varchar(50)) IKM_MRN, isnull(lab.PatientLastName,'')+'-'+isnull(lab.PatientFirstName,'')+'-'+convert(varchar(8),cast(lab.DOB as date),112) +isnull('-'+ lab.mrn,'')
as Lab_Demography_key,PatientKey,'Ellkay' source
from MDW.si.MDW_std_Ellkay Lab with(nolock)

union all
Select distinct lab.PatientFirstName as MDW_PatientFirstName,
lab.PatientLastName  MDW_PatientLastName,lab.PatientMiddleName MDW_PatientMiddleName, cast(lab.dob as date)MDW_dob, lab.mrn, cast( null as int) id,
cast( null  as varchar(50)) IKM_MRN, isnull(lab.PatientLastName,'')+'-'+isnull(lab.PatientFirstName,'')+'-'+convert(varchar(8),cast(lab.DOB as date),112) +isnull('-'+ lab.mrn,'')
as Lab_Demography_key,PatientKey,'Caris' source
from MDW.si.MDW_STD_Caris Lab with(nolock)

union all
Select distinct lab.PatientFirstName as MDW_PatientFirstName,
lab.PatientLastName  MDW_PatientLastName,lab.PatientMiddleName MDW_PatientMiddleName, cast(lab.dob as date)MDW_dob, lab.mrn, cast( null as int) id,
cast( null  as varchar(50)) IKM_MRN, isnull(lab.PatientLastName,'')+'-'+isnull(lab.PatientFirstName,'')+'-'+convert(varchar(8),cast(lab.DOB as date),112) +isnull('-'+ lab.mrn,'')
as Lab_Demography_key,PatientKey,'CarisLiquid' source
from MDW.si.MDW_STD_CarisLiquid Lab with(nolock)
drop table if exists  ##caris_Pats_Static



drop table if exists ##caris_Pats_Static
Select distinct cast(null as int) as  IKM_id, lab.MDW_PatientFirstName,cast(null as varchar(500)) as IKM_Firstname,

lab.MDW_PatientLastName,cast(null as varchar(500)) as IKM_lastname

,lab.MDW_PatientMiddleName,cast(null as varchar(500)) IKM_MiddleName,

lab.MDW_dob,cast(null as date)IKM_DOB, lab.mrn MDW_MRN,IKM_MRN,Lab_Demography_key

,cast(null as varchar(500)) as Match_rule, cast(null as int) as Numberofmatches

,PatientKey as MDW_PatientKey,source

into ##caris_Pats_Static

from ##caris_Pats lab






drop table if exists #UpdateDobTemp
select distinct ltrim(rtrim(MDW_MRN)) MDW_MRN,
ltrim(rtrim(MDW_PatientFirstName)) MDW_PatientFirstName,ltrim(rtrim(MDW_PatientLastName)) as MDW_PatientLastName
,MDW_dob into #UpdateDobTemp 
from ##caris_Pats_Static where MDW_dob  is not null and MDW_MRN  is not null


UPDATE s
SET s.MDW_dob = u.MDW_dob
FROM ##caris_Pats_Static s
JOIN #UpdateDobTemp u
  ON  u.MDW_PatientFirstName = s.MDW_PatientFirstName
  AND u.MDW_PatientLastName  = s.MDW_PatientLastName
  AND u.MDW_MRN              = s.MDW_MRN
WHERE s.MDW_dob IS NULL;


UPDATE s
SET s.MDW_dob = u.MDW_dob
FROM ##caris_Pats s
JOIN #UpdateDobTemp u
  ON  u.MDW_PatientFirstName = s.MDW_PatientFirstName
  AND u.MDW_PatientLastName  = s.MDW_PatientLastName
  AND u.MDW_MRN              = s.MRN
WHERE s.MDW_dob IS NULL;



update ##caris_Pats_Static

set IKM_id  = patient.id ,Match_rule='MRN,MDW_PatientLastName,MDW_PatientFirstName,DOB',IKM_MRN=patient.primaryid,IKM_Firstname=patient.firstname,IKM_lastname=patient.lastname,

IKM_DOB=patient.dob

From ##caris_Pats  Lab

inner join Ontada_Incremental.reporting.patient  on lab.MRN=patient.primaryid

and replace(replace(replace(lab.MDW_PatientLastName,'jr',''),'sr',''),'.','')=replace(replace(replace(patient.lastname,'jr',''),'sr',''),'.','')

and replace(replace(replace(lab.MDW_PatientFirstName,'jr',''),'sr',''),'.','')=replace(replace(replace(patient.firstname,'jr',''),'sr',''),'.','')
and lab.MDW_dob=patient.DOB
where ##caris_Pats_Static.MDW_MRN=lab.MRN
and  ##caris_Pats_Static.MDW_PatientFirstName=lab.MDW_PatientFirstName
and  ##caris_Pats_Static.MDW_PatientLastName=lab.MDW_PatientLastName
and  ##caris_Pats_Static.MDW_dob=lab.MDW_dob

DELETE FROM ##caris_Pats where Lab_Demography_key in (select Lab_Demography_key

from ##caris_Pats_Static Lab where isnull(IKM_MRN,'')<>'')

update ##caris_Pats_Static

set IKM_id  = patient.id ,Match_rule=patient.Match_rule,IKM_MRN=patient.ikm_MRN,IKM_Firstname=patient.firstname,IKM_lastname=patient.lastname,

IKM_DOB=patient.dob

From (SELECT DISTINCT

    lab.Lab_Demography_key,

    patient.id,

    'DOB,MDW_PatientLastName,MDW_PatientFirstName' AS Match_rule,

    patient.primaryid AS IKM_MRN,patient.firstname,patient.lastname,patient.dob,

    ROW_NUMBER() OVER (PARTITION BY lab.Lab_Demography_key ORDER BY patient.id) AS PatientID_Count

FROM ##caris_Pats Lab

INNER JOIN ontada_incremental.reporting.patient

    ON CAST(lab.mdw_dob AS DATE) = CAST(patient.dob AS DATE)

    AND REPLACE(REPLACE(REPLACE(lab.MDW_PatientLastName, 'jr', ''), 'sr', ''), '.', '') = REPLACE(REPLACE(REPLACE(patient.lastname, 'jr', ''), 'sr', ''), '.', '')

    AND REPLACE(REPLACE(REPLACE(lab.MDW_PatientFirstName, 'jr', ''), 'sr', ''), '.', '') = REPLACE(REPLACE(REPLACE(patient.firstname, 'jr', ''), 'sr', ''), '.', '')

)

patient where ##caris_Pats_Static.Lab_Demography_key=patient.Lab_Demography_key 

and PatientID_Count=1


 

 

DELETE FROM ##caris_Pats

where Lab_Demography_key in (select Lab_Demography_key

from ##caris_Pats_Static Lab where isnull(IKM_MRN,'')<>'')
 

update ##caris_Pats_Static

set IKM_id  = patient.id ,Match_rule='MRN,MDW_PatientLastName,MDW_PatientFirstName',IKM_MRN=patient.primaryid,IKM_Firstname=patient.firstname,IKM_lastname=patient.lastname,

IKM_DOB=patient.dob

From ##caris_Pats  Lab

inner join Ontada_Incremental.reporting.patient  on lab.MRN=patient.primaryid

and replace(replace(replace(lab.MDW_PatientLastName,'jr',''),'sr',''),'.','')=replace(replace(replace(patient.lastname,'jr',''),'sr',''),'.','')

and replace(replace(replace(lab.MDW_PatientFirstName,'jr',''),'sr',''),'.','')=replace(replace(replace(patient.firstname,'jr',''),'sr',''),'.','')

where ##caris_Pats_Static.MDW_MRN=lab.MRN
and  ##caris_Pats_Static.MDW_PatientFirstName=lab.MDW_PatientFirstName
and  ##caris_Pats_Static.MDW_PatientLastName=lab.MDW_PatientLastName

 DELETE FROM ##caris_Pats where Lab_Demography_key in (select Lab_Demography_key

from ##caris_Pats_Static Lab where isnull(IKM_MRN,'')<>'')

 

 

 

 

 

 

update ##caris_Pats_Static

set IKM_id  = patient.id ,Match_rule='MRN,MDW_PatientFirstName,DOB',IKM_MRN=patient.primaryid,IKM_Firstname=patient.firstname,IKM_lastname=patient.lastname,

IKM_DOB=patient.dob

From ##caris_Pats  Lab

inner join Ontada_Incremental.reporting.patient  on lab.MRN=patient.primaryid

and lab.MDW_dob=patient.DOB

and replace(replace(replace(lab.MDW_PatientFirstName,'jr',''),'sr',''),'.','')=replace(replace(replace(patient.firstname,'jr',''),'sr',''),'.','')

where ##caris_Pats_Static.Lab_Demography_key=lab.Lab_Demography_key

 

DELETE FROM ##caris_Pats where Lab_Demography_key in (select Lab_Demography_key

from ##caris_Pats_Static Lab where isnull(IKM_MRN,'')<>'')

 

update ##caris_Pats_Static

set IKM_id  = patient.id ,Match_rule='MRN,MDW_lastName,DOB',IKM_MRN=patient.primaryid,IKM_Firstname=patient.firstname,IKM_lastname=patient.lastname,

IKM_DOB=patient.dob

From ##caris_Pats  Lab

inner join Ontada_Incremental.reporting.patient  on lab.MRN=patient.primaryid

and lab.MDW_dob=patient.DOB

and replace(replace(replace(lab.MDW_PatientLastName,'jr',''),'sr',''),'.','')=replace(replace(replace(patient.lastname,'jr',''),'sr',''),'.','')

where ##caris_Pats_Static.Lab_Demography_key=lab.Lab_Demography_key

 

DELETE FROM ##caris_Pats where Lab_Demography_key in (select Lab_Demography_key

from ##caris_Pats_Static Lab where isnull(IKM_MRN,'')<>'')

 

update ##caris_Pats_Static

set IKM_id  = patient.id ,Match_rule=patient.Match_rule,IKM_MRN=patient.IKM_MRN,IKM_Firstname=patient.firstname,IKM_lastname=patient.lastname,

IKM_DOB=patient.dob

From (SELECT DISTINCT

    lab.Lab_Demography_key,

    patient.id,

    'MRN,MDW_PatientFirstName' AS Match_rule,

    patient.primaryid AS IKM_MRN,patient.firstname,patient.lastname,patient.dob,

    ROW_NUMBER() OVER (PARTITION BY lab.Lab_Demography_key ORDER BY patient.id) AS PatientID_Count

FROM ##caris_Pats Lab INNER JOIN ontada_incremental.reporting.patient ON lab.MRN = patient.primaryid

AND REPLACE(REPLACE(REPLACE(lab.MDW_PatientFirstName, 'jr', ''), 'sr', ''), '.', '') = REPLACE(REPLACE(REPLACE(patient.firstname, 'jr', ''), 'sr', ''), '.', '')

)patient where ##caris_Pats_Static.Lab_Demography_key=patient.Lab_Demography_key and PatientID_Count=1

 

DELETE FROM ##caris_Pats

where Lab_Demography_key in (select Lab_Demography_key

from ##caris_Pats_Static Lab where isnull(IKM_MRN,'')<>'')

 

update ##caris_Pats_Static

set IKM_id  = patient.id ,Match_rule=patient.Match_rule,IKM_MRN=patient.ikm_MRN,IKM_Firstname=patient.firstname,IKM_lastname=patient.lastname,

IKM_DOB=patient.dob

From (SELECT DISTINCT

    lab.Lab_Demography_key,

    patient.id,

    'DOB,MDW_PatientFirstName' AS Match_rule,

    patient.primaryid AS IKM_MRN,patient.firstname,patient.lastname,patient.dob,

    ROW_NUMBER() OVER (PARTITION BY lab.Lab_Demography_key ORDER BY patient.id) AS PatientID_Count

FROM ##caris_Pats Lab INNER JOIN ontada_incremental.reporting.patient ON CAST(lab.MDW_dob AS DATE) = CAST(patient.dob AS DATE)

AND REPLACE(REPLACE(REPLACE(lab.MDW_PatientFirstName, 'jr', ''), 'sr', ''), '.', '') = REPLACE(REPLACE(REPLACE(patient.firstname, 'jr', ''), 'sr', ''), '.', '')

)patient where ##caris_Pats_Static.Lab_Demography_key=patient.Lab_Demography_key and PatientID_Count=1

 

DELETE FROM ##caris_Pats

where Lab_Demography_key in (select Lab_Demography_key

from ##caris_Pats_Static Lab where isnull(IKM_MRN,'')<>'')

 

 

update ##caris_Pats_Static

set IKM_id  = patient.id ,Match_rule=patient.Match_rule,IKM_MRN=patient.ikm_MRN,IKM_Firstname=patient.firstname,IKM_lastname=patient.lastname,

IKM_DOB=patient.dob

From (SELECT DISTINCT

    lab.Lab_Demography_key,

    patient.id,

    'DOB,MRN' AS Match_rule,

    patient.primaryid AS IKM_MRN,patient.firstname,patient.lastname,patient.dob,

    ROW_NUMBER() OVER (PARTITION BY lab.Lab_Demography_key ORDER BY patient.id) AS PatientID_Count

FROM ##caris_Pats Lab INNER JOIN ontada_incremental.reporting.patient ON CAST(lab.mdw_dob AS DATE) = CAST(patient.dob AS DATE)

AND lab.mrn = patient.primaryid

)patient where ##caris_Pats_Static.Lab_Demography_key=patient.Lab_Demography_key and PatientID_Count=1

 

DELETE FROM ##caris_Pats

where Lab_Demography_key in (select Lab_Demography_key

from ##caris_Pats_Static Lab where isnull(IKM_MRN,'')<>'')

 

 

update ##caris_Pats_Static

set IKM_id  = patient.id ,Match_rule=patient.Match_rule,IKM_MRN=patient.ikm_MRN,IKM_Firstname=patient.firstname,IKM_lastname=patient.lastname,

IKM_DOB=patient.dob

From (SELECT DISTINCT

    lab.Lab_Demography_key,

    patient.id,

    '4 chars fname,MRN' AS Match_rule,

    patient.primaryid AS IKM_MRN,patient.firstname,patient.lastname,patient.dob,

    ROW_NUMBER() OVER (PARTITION BY lab.Lab_Demography_key ORDER BY patient.id) AS PatientID_Count

FROM ##caris_Pats Lab INNER JOIN ontada_incremental.reporting.patient ON

substring(REPLACE(REPLACE(REPLACE(lab.MDW_PatientFirstName, 'jr', ''), 'sr', ''), '.', ''),1,4) =substring( REPLACE(REPLACE(REPLACE(patient.firstname, 'jr', ''), 'sr', ''), '.', ''),1,4)

AND lab.MRN=patient.primaryid

)patient where ##caris_Pats_Static.Lab_Demography_key=patient.Lab_Demography_key and PatientID_Count=1

 

DELETE FROM ##caris_Pats

where Lab_Demography_key in (select Lab_Demography_key

from ##caris_Pats_Static Lab where isnull(IKM_MRN,'')<>'')

 

update ##caris_Pats_Static

set IKM_id  = patient.id ,Match_rule=patient.Match_rule,IKM_MRN=patient.ikm_MRN,IKM_Firstname=patient.firstname,IKM_lastname=patient.lastname,

IKM_DOB=patient.dob

From (SELECT DISTINCT

    lab.Lab_Demography_key,

    patient.id,

    'YYYYMM,MDW_PatientFirstName' AS Match_rule,

    patient.primaryid AS IKM_MRN,patient.firstname,patient.lastname,patient.dob,

    ROW_NUMBER() OVER (PARTITION BY lab.Lab_Demography_key ORDER BY patient.id) AS PatientID_Count

FROM ##caris_Pats Lab INNER JOIN ontada_incremental.reporting.patient ON convert(varchar(6),CAST(lab.mdw_dob AS DATE),112) = convert(varchar(6),CAST(patient.dob AS DATE),112)

AND REPLACE(REPLACE(REPLACE(lab.MDW_PatientFirstName, 'jr', ''), 'sr', ''), '.', '') = REPLACE(REPLACE(REPLACE(patient.firstname, 'jr', ''), 'sr', ''), '.', '')

)patient where ##caris_Pats_Static.Lab_Demography_key=patient.Lab_Demography_key and PatientID_Count=1

 

DELETE FROM ##caris_Pats

where Lab_Demography_key in (select Lab_Demography_key

from ##caris_Pats_Static Lab where isnull(IKM_MRN,'')<>'')

 
 update ##caris_Pats_Static

set IKM_id  = patient.id ,Match_rule='MRN,MDW_lastName',IKM_MRN=patient.primaryid,IKM_Firstname=patient.firstname,IKM_lastname=patient.lastname,

IKM_DOB=patient.dob

From ##caris_Pats  Lab

inner join Ontada_Incremental.reporting.patient  on lab.MRN=patient.primaryid


and replace(replace(replace(lab.MDW_PatientLastName,'jr',''),'sr',''),'.','')=replace(replace(replace(patient.lastname,'jr',''),'sr',''),'.','')

where ##caris_Pats_Static.Lab_Demography_key=lab.Lab_Demography_key

 

DELETE FROM ##caris_Pats where Lab_Demography_key in (select Lab_Demography_key

from ##caris_Pats_Static Lab where isnull(IKM_MRN,'')<>'')
 

 

update ##caris_Pats_Static

set IKM_id  = patient.id ,Match_rule=patient.Match_rule,IKM_MRN=patient.ikm_MRN,IKM_Firstname=patient.firstname,IKM_lastname=patient.lastname,

IKM_DOB=patient.dob

From (SELECT DISTINCT

    lab.Lab_Demography_key,

    patient.id,

    'Month,firstname' AS Match_rule,

    patient.primaryid AS IKM_MRN,patient.firstname,patient.lastname,patient.dob,

    ROW_NUMBER() OVER (PARTITION BY lab.Lab_Demography_key ORDER BY patient.id) AS PatientID_Count

FROM ##caris_Pats Lab INNER JOIN ontada_incremental.reporting.patient ON

 month(CAST(lab.mdw_dob AS DATE)) =month(CAST(patient.dob AS DATE))

AND REPLACE(REPLACE(REPLACE(lab.MDW_PatientFirstName, 'jr', ''), 'sr', ''), '.', '') = REPLACE(REPLACE(REPLACE(patient.firstname, 'jr', ''), 'sr', ''), '.', '')

)patient where ##caris_Pats_Static.Lab_Demography_key=patient.Lab_Demography_key and PatientID_Count=1

 

DELETE FROM ##caris_Pats

where Lab_Demography_key in (select Lab_Demography_key

from ##caris_Pats_Static Lab where isnull(IKM_MRN,'')<>'')

 

 

update ##caris_Pats_Static

set IKM_id  = patient.id ,Match_rule=patient.Match_rule,IKM_MRN=patient.IKM_MRN,IKM_Firstname=patient.firstname,IKM_lastname=patient.lastname,

IKM_DOB=patient.dob

From (SELECT DISTINCT

    lab.Lab_Demography_key,

    patient.id,

    'Month,Switched firstname as lastname' AS Match_rule,

    patient.primaryid AS IKM_MRN,patient.firstname,patient.lastname,patient.dob,

    ROW_NUMBER() OVER (PARTITION BY lab.Lab_Demography_key ORDER BY patient.id) AS PatientID_Count

FROM ##caris_Pats Lab INNER JOIN ontada_incremental.reporting.patient ON

 month(CAST(lab.mdw_dob AS DATE)) =month(CAST(patient.dob AS DATE))

AND REPLACE(REPLACE(REPLACE(lab.MDW_PatientLastName, 'jr', ''), 'sr', ''), '.', '') = REPLACE(REPLACE(REPLACE(patient.firstname, 'jr', ''), 'sr', ''), '.', '')

)patient where ##caris_Pats_Static.Lab_Demography_key=patient.Lab_Demography_key and PatientID_Count=1

 

DELETE FROM ##caris_Pats

where Lab_Demography_key in (select Lab_Demography_key

from ##caris_Pats_Static Lab where isnull(IKM_MRN,'')<>'')

 

 

 

 

update ##caris_Pats_Static

set IKM_id  = patient.id ,Match_rule=patient.Match_rule,IKM_MRN=patient.IKM_MRN,IKM_Firstname=patient.firstname,IKM_lastname=patient.lastname,

IKM_DOB=patient.dob

From (SELECT DISTINCT

    lab.Lab_Demography_key,

    patient.id,

    'lastname,DOB' AS Match_rule,

    patient.primaryid AS IKM_MRN,patient.firstname,patient.lastname,patient.dob,

    ROW_NUMBER() OVER (PARTITION BY lab.Lab_Demography_key ORDER BY patient.id) AS PatientID_Count

FROM ##caris_Pats Lab INNER JOIN ontada_incremental.reporting.patient ON

 (CAST(lab.mdw_dob AS DATE)) =(CAST(patient.dob AS DATE))

AND REPLACE(REPLACE(REPLACE(lab.MDW_PatientLastName, 'jr', ''), 'sr', ''), '.', '') = REPLACE(REPLACE(REPLACE(patient.lastname, 'jr', ''), 'sr', ''), '.', '')

)patient where ##caris_Pats_Static.Lab_Demography_key=patient.Lab_Demography_key and PatientID_Count=1

 

DELETE FROM ##caris_Pats

where Lab_Demography_key in (select Lab_Demography_key

from ##caris_Pats_Static Lab where isnull(IKM_MRN,'')<>'')

 

update ##caris_Pats_Static

set IKM_id  = patient.id ,Match_rule=patient.Match_rule,IKM_MRN=patient.IKM_MRN,IKM_Firstname=patient.firstname,IKM_lastname=patient.lastname,

IKM_DOB=patient.dob

From (SELECT DISTINCT

    lab.Lab_Demography_key,

    patient.id,

    'MRN' AS Match_rule,

    patient.primaryid AS IKM_MRN,patient.firstname,patient.lastname,patient.dob,

    ROW_NUMBER() OVER (PARTITION BY lab.Lab_Demography_key ORDER BY patient.id) AS PatientID_Count

FROM ##caris_Pats Lab INNER JOIN ontada_incremental.reporting.patient ON

 lab.mrn=patient.primaryid

)patient where ##caris_Pats_Static.Lab_Demography_key=patient.Lab_Demography_key and PatientID_Count=1

 

DELETE FROM ##caris_Pats

where Lab_Demography_key in (select Lab_Demography_key

from ##caris_Pats_Static Lab where isnull(IKM_MRN,'')<>'')

 

--create  clustered index idx_Lab_Demography_key on ##caris_Pats_Static(Lab_Demography_key)

 

 

select Count(*),Match_rule from ##caris_Pats_Static  group by Match_rule  order by 1 desc

drop table if exists MDW.BR.err_MDW_Patid_Table 

select IKM_id Patient_MDWID,
concat(MDW_PatientLastName,MDW_PatientFirstName)MDW_PatientFullName,
MDW_PatientFirstName,	
IKM_Firstname,
MDW_PatientLastName,
IKM_lastname,
MDW_PatientMiddleName,
IKM_MiddleName,
MDW_dob,
IKM_DOB,
MDW_MRN,
IKM_MRN,
Lab_Demography_key,
Match_rule,	
Numberofmatches,	
MDW_PatientKey,	
source MDW_Source into MDW.BR.err_MDW_Patid_Table from ##caris_Pats_Static where Match_rule  is null

drop table if exists MDW.dbo.MDW_Patid_Table

Select 
IKM_id Patient_MDWID,
concat(MDW_PatientLastName,MDW_PatientFirstName)MDW_PatientFullName,
MDW_PatientFirstName,	
IKM_Firstname,
MDW_PatientLastName,
IKM_lastname,
MDW_PatientMiddleName,
IKM_MiddleName,
MDW_dob,
IKM_DOB,
MDW_MRN,
IKM_MRN,
Lab_Demography_key,
Match_rule,	
Numberofmatches,	
MDW_PatientKey,	
source MDW_Source
into MDW.dbo.MDW_Patid_Table from ##caris_Pats_Static
