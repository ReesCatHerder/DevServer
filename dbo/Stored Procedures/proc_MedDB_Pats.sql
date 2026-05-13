
create proc [dbo].[proc_MedDB_Pats]
as
---Update Patid Mapping for Medfusion-----

drop table if exists #MedDB_Pats
Select distinct lab.PatientFirstName, lab.PatientLastName,lab.PatientMiddleName, lab.dob, lab.mrn,
PanelName,PatientFullName_txopm,ApproveDate
into #MedDB_Pats
from MDW.Si.medfusion_genericStage lab --12075

update MDW.dbo.MDW_LabTestData
set Patient_MDWID  = MDW.IKM_PatientID
From #MedDB_Pats lab
inner join MDW.dbo.MDW_Patient MDW on --lab.MRN=mdw.MRN 
 replace(replace(replace(lab.PatientLastName,'jr',''),'sr',''),'.','')=replace(replace(replace(mdw.PatientLastName,'jr',''),'sr',''),'.','')
and replace(replace(replace(lab.PatientFirstName,'jr',''),'sr',''),'.','')=replace(replace(replace(mdw.PatientFirstName,'jr',''),'sr',''),'.','')
and cast(lab.dob as date)=cast(mdw.DateOfBirth as date)
inner join MDW.dbo.MDW_LabTestData l
on l.LabTestDataID=concat(concat(concat(concat(concat(concat(concat('Medfusion-',lab.PanelName),'-'),convert(varchar(8),cast(lab.ApproveDate as date),112)),'-'),lab.PatientFullName_txopm),'-'),convert(varchar(8),cast(lab.DOB as date),112))
WHERE l.ReferenceLab='Medfusion'--10243


DELETE FROM #MedDB_Pats 
where mrn in (select lab.MRN 
from MDW.Si.medfusion_genericStage Lab
inner join MDW.dbo.MDW_Patient MDW on-- lab.MRN=mdw.MRN and 
replace(replace(replace(lab.PatientLastName,'jr',''),'sr',''),'.','')=replace(replace(replace(mdw.PatientLastName,'jr',''),'sr',''),'.','')
and replace(replace(replace(lab.PatientFirstName,'jr',''),'sr',''),'.','')=replace(replace(replace(mdw.PatientFirstName,'jr',''),'sr',''),'.','')
and cast(lab.dob as date)=cast(mdw.DateOfBirth as date)
inner join MDW.dbo.MDW_LabTestData l
on l.LabTestDataID=concat(concat(concat(concat(concat(concat(concat('Medfusion-',lab.PanelName),'-'),convert(varchar(8),cast(lab.ApproveDate as date),112)),'-'),lab.PatientFullName_txopm),'-'),convert(varchar(8),cast(lab.DOB as date),112)))


drop table if exists #MedDB_Pats_Rnd2
Select replace(replace(replace(lab.PatientLastName,'jr',''),'sr',''),'.','') as LName, replace(replace(replace(mdw.PatientFirstName,'jr',''),'sr',''),'.','') as FName, cast (Lab.dob as date) dob, count(distinct mdw.IKM_PatientID) as Matches,
lab.PanelName,PatientFullName_txopm,lab.ApproveDate
Into #MedDB_Pats_Rnd2
from #MedDB_Pats Lab
inner join MDW.dbo.MDW_Patient mdw on replace(replace(replace(lab.PatientLastName,'jr',''),'sr',''),'.','')=replace(replace(replace(mdw.PatientLastName,'jr',''),'sr',''),'.','')
and replace(replace(replace(lab.PatientFirstName,'jr',''),'sr',''),'.','')=replace(replace(replace(mdw.PatientFirstName,'jr',''),'sr',''),'.','')
and cast(lab.dob as date)=cast(mdw.DateOfBirth as date)
inner join MDW.dbo.MDW_LabTestData l
on l.LabTestDataID=concat(concat(concat(concat(concat(concat(concat('Medfusion-',lab.PanelName),'-'),convert(varchar(8),cast(lab.ApproveDate as date),112)),'-'),lab.PatientFullName_txopm),'-'),convert(varchar(8),cast(lab.DOB as date),112))
group by replace(replace(replace(lab.PatientLastName,'jr',''),'sr',''),'.',''), replace(replace(replace(mdw.PatientFirstName,'jr',''),'sr',''),'.',''), cast (Lab.dob as date),
lab.PanelName,PatientFullName_txopm,lab.ApproveDate
having count(distinct mdw.IKM_PatientID)=1


update MDW.dbo.MDW_LabTestData 
set Patient_MDWID = ikm_patientID
from #MedDB_Pats_Rnd2 Lab
inner join MDW.dbo.MDW_Patient mdw on replace(replace(replace(lab.LName,'jr',''),'sr',''),'.','')=replace(replace(replace(mdw.PatientLastName,'jr',''),'sr',''),'.','')
and replace(replace(replace(lab.FName,'jr',''),'sr',''),'.','')=replace(replace(replace(mdw.PatientFirstName,'jr',''),'sr',''),'.','')
and cast(lab.dob as date)=cast(mdw.DateOfBirth as date)
inner join MDW.dbo.MDW_LabTestData l
on l.LabTestDataID=concat(concat(concat(concat(concat(concat(concat('Medfusion-',lab.PanelName),'-'),convert(varchar(8),cast(lab.ApproveDate as date),112)),'-'),lab.PatientFullName_txopm),'-'),convert(varchar(8),cast(lab.DOB as date),112))
WHERE l.ReferenceLab='Medfusion' and l.Patient_MDWID is null

delete tmp from #MedDB_Pats tmp
inner join #MedDB_Pats_Rnd2 red on 
tmp.PatientFirstName=red.FName and
tmp.PatientLastName=red.LName and
cast(tmp.dob as date)=red.dob

update MDW.dbo.MDW_LabTestData 
set Patient_MDWID = ikm_patientID
from #MedDB_Pats Lab
inner join MDW.dbo.MDW_Patient mdw on lab.mrn=mdw.MRN
and cast(lab.dob as date)=cast(mdw.DateOfBirth as date)
inner join MDW.dbo.MDW_LabTestData l
on l.LabTestDataID=concat(concat(concat(concat(concat(concat(concat('Medfusion-',lab.PanelName),'-'),convert(varchar(8),cast(lab.ApproveDate as date),112)),'-'),lab.PatientFullName_txopm),'-'),convert(varchar(8),cast(lab.DOB as date),112))
WHERE l.ReferenceLab='Medfusion' and l.Patient_MDWID is null

delete a
from #MedDB_Pats a 
inner join MDW.dbo.MDW_Patient mdw on a.mrn=mdw.mrn and cast(a.dob as date)=cast(mdw.DateOfBirth as date)
inner join MDW.dbo.MDW_LabTestData l
on l.LabTestDataID=concat(concat(concat(concat(concat(concat(concat('Medfusion-',a.PanelName),'-'),convert(varchar(8),cast(a.ApproveDate as date),112)),'-'),a.PatientFullName_txopm),'-'),convert(varchar(8),cast(a.DOB as date),112))

insert Into MDW.SI.Medfusion_PatID_Exceptions
select distinct PatientFirstName,PatientLastName,PatientMiddleName, dob, mrn 
from #MedDB_Pats

update MDW.dbo.MDW_LabTestData 
set Patient_MDWID = 'NOT FOUND'
from #MedDB_Pats Lab
WHERE MDW_LabTestData.ReferenceLab='Medfusion'
and (patient_mdwid is null or patient_mdwid='')


 

