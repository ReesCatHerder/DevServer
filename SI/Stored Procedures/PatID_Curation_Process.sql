CREATE proc [SI].[PatID_Curation_Process]
as
---Curation on F,L,MRN,DOB
Drop table if exists #CurateFinal
select A.*,C.Patient_MDWID 
into #CurateFinal
from  
[MDW].[SI].[PatID_Exceptions_Manual_Curation] a
LEFT join 
[MDW].[SI].PatID_Exceptions b
on a.Lab_Demography_key=b.Lab_Demography_key
LEFT join [MDW].dbo.MDW_Patient c
on 
a.PRIMARYID=c.MRN 
and replace(replace(replace(c.PatientLastName,'jr',''),'sr',''),'.','')=replace(replace(replace(a.LASTNAME,'jr',''),'sr',''),'.','')
and replace(replace(replace(c.PatientFirstName,'jr',''),'sr',''),'.','')=replace(replace(replace(a.FIRSTNAME,'jr',''),'sr',''),'.','')
and convert(varchar(8),try_cast(c.DateOfBirth as date),112)=convert(varchar(8),try_cast(a.DOB1 as date),112)
where a.Comments not in ('No Results available','Not Found')
--group by b.ReferenceLab

drop table if exists #Curate
select * 
into #Curate
from
#CurateFinal
where Patient_MDWID is null

delete from #CurateFinal where Patient_MDWID is null

---Curation on F,L,MRN
drop table if exists #Curate1
select a.PatientFirstName,
a.PatientLastName,
a.PatientMiddleName,
a.DOB,
a.MRN,
a.Lab_Demography_key,
a.ReferenceLab,
a.PRIMARYID,
a.IKM_FullName,
a.FIRSTNAME,
a.MIDDLENAME,
a.LASTNAME,
a.DOB1,
a.PREVIOUSNAME,
a.MARITALSTATUS,
a.[IKM Patient matched],
a.Comments
,C.Patient_MDWID
into #Curate1 
from  
#Curate a
LEFT join 
[MDW].[SI].PatID_Exceptions b
on a.Lab_Demography_key=b.Lab_Demography_key
LEFT join [MDW].dbo.MDW_Patient c
on 
a.PRIMARYID=c.MRN 
and replace(replace(replace(c.PatientLastName,'jr',''),'sr',''),'.','')=replace(replace(replace(a.LASTNAME,'jr',''),'sr',''),'.','')
and replace(replace(replace(c.PatientFirstName,'jr',''),'sr',''),'.','')=replace(replace(replace(a.FIRSTNAME,'jr',''),'sr',''),'.','')
where a.Comments not in ('No Results available','Not Found')
and a.Patient_MDWID is null

insert into #CurateFinal
select * from #Curate1
where Patient_MDWID is not null

delete from #Curate1
where Patient_MDWID is not null


----Curation on F,L,DOB
drop table if exists #Curate2
select a.PatientFirstName,
a.PatientLastName,
a.PatientMiddleName,
a.DOB,
a.MRN,
a.Lab_Demography_key,
a.ReferenceLab,
a.PRIMARYID,
a.IKM_FullName,
a.FIRSTNAME,
a.MIDDLENAME,
a.LASTNAME,
a.DOB1,
a.PREVIOUSNAME,
a.MARITALSTATUS,
a.[IKM Patient matched],
a.Comments
,C.Patient_MDWID
 into #Curate2
from  
#Curate1 a
LEFT join 
[MDW].[SI].PatID_Exceptions b
on a.Lab_Demography_key=b.Lab_Demography_key
LEFT join [MDW].dbo.MDW_Patient c
on 
replace(replace(replace(c.PatientLastName,'jr',''),'sr',''),'.','')=replace(replace(replace(a.LASTNAME,'jr',''),'sr',''),'.','')
and replace(replace(replace(c.PatientFirstName,'jr',''),'sr',''),'.','')=replace(replace(replace(a.FIRSTNAME,'jr',''),'sr',''),'.','')
and convert(varchar(8),try_cast(c.DateOfBirth as date),112)=convert(varchar(8),try_cast(a.DOB1 as date),112)
where a.Comments not in ('No Results available','Not Found')
and a.Patient_MDWID is null

insert into #CurateFinal
select * from #Curate2
where Patient_MDWID is not null

delete from #Curate2
where Patient_MDWID is not null

select * from #Curate2
