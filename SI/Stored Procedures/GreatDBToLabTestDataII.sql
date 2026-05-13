
Create procedure [SI].[GreatDBToLabTestDataII]  as
delete from MDW_LabTestDataII where ReferenceLab like 'GreatDB%'
Insert into MDW_LabTestDataII
Select Distinct
ReferenceLab + '-' + Coalesce(PanelName, TestName,Biomarker) + '-' + Coalesce(CONVERT(VARCHAR(10),cast(approveorreportdate_txopm as date),112),'99999999') + '-'+ PatientKey as LabTestDataID,
ReferenceLab as 'ReferenceLab',
Staging_file_name as 'InputFile',
AccessionNumber as 'AccessionNumber',
AccessionNumber_TXO as 'AccessionNumber_Txopm',
ReportType as 'ReportType',
Cast(OrderDate as Datetime) as 'OrderDate',
Cast(OrderDate_txopm as Datetime) as 'OrderDate_txopm',
collectiondate_normal,
Cast(CollectionDate_Tumor as Datetime) as 'CollectionDate_Tumor',
Receivedate_normal,
Cast(ReceiveDate_tumor as Datetime) as 'ReceivedDate_Tumor',
Cast(Approvedate as Datetime) as  'ApproveDate',
CAST(reportDate as datetime) as 'ReportDate',
CAST(ApproveOrReportDate_txopm as Datetime) as 'ApproveOrReportDate_txopm',
COALESCE (PAT.IKM_PatientID, PAT.Patient_MDWID,LAB.PatientKey) as MDW_ID,
CancerType_txopm,
diagnosis,
Lab.DiagnosisCode_txopm,
Lineage,
PrimaryTumorSite,
PanelName as 'PanelName',
TestName as 'TestName',
--Transcript_ID as 'TranscriptID',
Methodology as 'Methodology',
Technology as 'Technology',
Technology_txopm as 'Technology_txopm',
--SpecimenSite_normal as 'SpecimenSite_normal',
--SpecimenSite_tumor as 'SpecimenSite_tumor',
--SpecimenType_normal as 'SpecimenType_normal',
--SpecimenType_tumor as 'SpecimenType_tumor',
--SpecimenID_normal as 'SpecimenID_normal',
--SpecimenID_tumor as 'SpecimenID_tumor',
COALESCE(Ser.MDW_ProviderID, LAB.OrderingPhysicianNPI) as MDW_ordering_Physician_ID,
COALESCE(rSer.MDW_ProviderID, LAB.referringPhysicianNPI) as MDW_Referring_Physician_ID,
COALESCE(loc.MDW_LocationID, LAB.LocationName) as MDW_LocationID,
--BenefitDrugs as 'BenefitDrugs',
--LackOfBenefitDrugs as 'LackOfBenefitDrugs',
'GreatDB' + InputFile as Load_source
from si.MDW_Std_GreatDB LAB
LEFT join MDW_Patient PAT on Lab.PatientKey=PAT.PatientLastName+','+Pat.PatientFirstName+'-'+CONVERT(Varchar(8),CAST(Pat.DateOfBirth as date),112)
LEFT JOIN MDW_Provider SER on LAB.OrderingPhysicianNPI=SER.ProviderNPI
LEFT JOIN MDW_Provider rSER on LAB.ReferringPhysicianNPI=rSer.ProviderNPI
LEFT JOIN MDW_Location LOC on LAB.LocationName=LOC.LocationName
where Staging_load_date=convert(varchar(10), cast(getdate() as date),112)



 

