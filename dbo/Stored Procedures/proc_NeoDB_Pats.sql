create Proc [dbo].[proc_NeoDB_Pats]
as
---Update Patid Mapping for Neogenomics-----

drop table if exists #NeoDB_Pats
Select distinct lab.PatientFirstName, lab.PatientLastName,lab.PatientMiddleName, lab.dob, lab.mrn,
ReferenceLab,AccessionNumber,OrderDate
into #NeoDB_Pats
from MDW.Si.Neogenomics lab --12075

update MDW.dbo.MDW_LabTestData
set Patient_MDWID  = MDW.IKM_PatientID
From #NeoDB_Pats lab
inner join MDW_Patient MDW on lab.MRN=mdw.MRN 
and replace(replace(replace(lab.PatientLastName,'jr',''),'sr',''),'.','')=replace(replace(replace(mdw.PatientLastName,'jr',''),'sr',''),'.','')
and replace(replace(replace(lab.PatientFirstName,'jr',''),'sr',''),'.','')=replace(replace(replace(mdw.PatientFirstName,'jr',''),'sr',''),'.','')
inner join MDW.dbo.MDW_LabTestData l
on l.LabTestDataID=concat(concat(lab.ReferenceLab,lab.AccessionNumber),cast(lab.OrderDate as date))
WHERE l.ReferenceLab='Neogenomics'--10243


DELETE FROM #NeoDB_Pats 
where mrn in (select lab.MRN 
from MDW.Si.Neogenomics Lab
inner join MDW.dbo.MDW_Patient MDW on lab.MRN=mdw.MRN 
and replace(replace(replace(lab.PatientLastName,'jr',''),'sr',''),'.','')=replace(replace(replace(mdw.PatientLastName,'jr',''),'sr',''),'.','')
and replace(replace(replace(lab.PatientFirstName,'jr',''),'sr',''),'.','')=replace(replace(replace(mdw.PatientFirstName,'jr',''),'sr',''),'.','')
inner join MDW.dbo.MDW_LabTestData l
on l.LabTestDataID=concat(concat(lab.ReferenceLab,lab.AccessionNumber),cast(lab.OrderDate as date)))


drop table if exists #NeoDB_Pats_Rnd2
Select replace(replace(replace(lab.PatientLastName,'jr',''),'sr',''),'.','') as LName, replace(replace(replace(mdw.PatientFirstName,'jr',''),'sr',''),'.','') as FName, cast (Lab.dob as date) dob, count(distinct mdw.IKM_PatientID) as Matches,
Lab.ReferenceLab,Lab.AccessionNumber,Lab.OrderDate
Into #NeoDB_Pats_Rnd2
from #NeoDB_Pats Lab
inner join MDW.dbo.MDW_Patient mdw on replace(replace(replace(lab.PatientLastName,'jr',''),'sr',''),'.','')=replace(replace(replace(mdw.PatientLastName,'jr',''),'sr',''),'.','')
and replace(replace(replace(lab.PatientFirstName,'jr',''),'sr',''),'.','')=replace(replace(replace(mdw.PatientFirstName,'jr',''),'sr',''),'.','')
and cast(lab.dob as date)=cast(mdw.DateOfBirth as date)
inner join MDW.dbo.MDW_LabTestData l
on l.LabTestDataID=concat(concat(lab.ReferenceLab,lab.AccessionNumber),cast(lab.OrderDate as date))
group by replace(replace(replace(lab.PatientLastName,'jr',''),'sr',''),'.',''), replace(replace(replace(mdw.PatientFirstName,'jr',''),'sr',''),'.',''), cast (Lab.dob as date),
Lab.ReferenceLab,Lab.AccessionNumber,Lab.OrderDate
having count(distinct mdw.IKM_PatientID)=1


update MDW.dbo.MDW_LabTestData 
set Patient_MDWID = ikm_patientID
from #NeoDB_Pats_Rnd2 Lab
inner join MDW.dbo.MDW_Patient mdw on replace(replace(replace(lab.LName,'jr',''),'sr',''),'.','')=replace(replace(replace(mdw.PatientLastName,'jr',''),'sr',''),'.','')
and replace(replace(replace(lab.FName,'jr',''),'sr',''),'.','')=replace(replace(replace(mdw.PatientFirstName,'jr',''),'sr',''),'.','')
and cast(lab.dob as date)=cast(mdw.DateOfBirth as date)
inner join MDW.dbo.MDW_LabTestData l
on l.LabTestDataID=concat(concat(lab.ReferenceLab,lab.AccessionNumber),cast(lab.OrderDate as date))
WHERE l.ReferenceLab='Neogenomics' and l.Patient_MDWID is null

delete tmp from #NeoDB_Pats tmp
inner join #NeoDB_Pats_Rnd2 red on 
tmp.PatientFirstName=red.FName and
tmp.PatientLastName=red.LName and
cast(tmp.dob as date)=red.dob

update MDW.dbo.MDW_LabTestData 
set Patient_MDWID = ikm_patientID
from #NeoDB_Pats Lab
inner join MDW.dbo.MDW_Patient mdw on lab.mrn=mdw.MRN
and cast(lab.dob as date)=cast(mdw.DateOfBirth as date)
inner join MDW.dbo.MDW_LabTestData l
on l.LabTestDataID=concat(concat(lab.ReferenceLab,lab.AccessionNumber),cast(lab.OrderDate as date))
WHERE l.ReferenceLab='Neogenomics' and l.Patient_MDWID is null

delete a
from #NeoDB_Pats a 
inner join MDW.dbo.MDW_Patient mdw on a.mrn=mdw.mrn and cast(a.dob as date)=cast(mdw.DateOfBirth as date)
inner join MDW.dbo.MDW_LabTestData l
on l.LabTestDataID=concat(concat(a.ReferenceLab,a.AccessionNumber),cast(a.OrderDate as date))


insert Into MDW.SI.Neogenomics_PatID_Exceptions
select distinct PatientFirstName,PatientLastName,PatientMiddleName, dob, mrn 
from #NeoDB_Pats

update MDW.dbo.MDW_LabTestData 
set Patient_MDWID = 'NOT FOUND'
from #NeoDB_Pats Lab
WHERE MDW_LabTestData.ReferenceLab='Neogenomics'
and (patient_mdwid is null or patient_mdwid='')


 

