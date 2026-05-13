

CREATE procedure [SI].[EllkayToLabTestDataII]  as
Delete from MDW_LabTestDataII where LabTestDataID like 'Ellkay%'

Insert into MDW_LabTestDataII
Select Distinct
Coalesce(ReferenceLab, 'Ellkay') + '-' + Coalesce(PanelName, TestName,Biomarker) + '-' + Coalesce(CONVERT(VARCHAR(10),cast(approveorreportdate_txopm as date),112),'99999999') + '-'+ PatientKey as LabTestDataID,
Coalesce(ReferenceLab, 'Ellkay') as 'ReferenceLab',
Staging_file_name as 'InputFile',
AccessionNumber as 'AccessionNumber',
AccessionNumber_Txo as 'AccessionNumber',
ReportType as 'ReportType',
Cast(OrderDate as Datetime) as 'OrderDate',
Cast(OrderDate_txopm as Datetime) as 'OrderDate_txopm',
'',
Cast(CollectionDate_Tumor as Datetime) as 'CollectionDate_Tumor',
'',
Cast(ReceiveDate_tumor as Datetime) as 'ReceivedDate_Tumor',
Cast(Approvedate as Datetime) as  'ApproveDate',
CAST(reportDate as datetime) as 'ReportDate',
CAST(ApproveOrReportDate_txopm as Datetime) as 'ApproveOrReportDate_txopm',
COALESCE(pat.IKM_PatientID,LAB.PATIENTkEY) as 'Patient_MDWID',
Lab.CancerType_txopm,
Lab.Diagnosis,
Lab.DiagnosisCode_txopm,
Lab.Lineage,
Lab.PrimaryTumorSite,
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
Coalesce(SER.MDW_ProviderID, Lab.OrderingPhysicianNPI) as MDW_ordering_Physician_ID,
Coalesce(rSER.MDW_ProviderID, Lab.referringPhysicianNPI) as MDW_Referring_Physician_ID,
Coalesce(Loc.mdw_locationID, '0000') as MDW_LocationID,
--BenefitDrugs as 'BenefitDrugs',
--LackOfBenefitDrugs as 'LackOfBenefitDrugs',
'Ellkay' + InputFile as Load_source
from si.MDW_std_Ellkay LAB with(nolock)
left join MDW_Patient PAT on LAB.PatientKey=Pat.PatientLastName+','+pat.PatientFirstName+'-'+CONVERT(Varchar(8), cast(Pat.DateOfBirth as Date),112)
left join MDW_Provider SER on LAB.OrderingPhysicianNPI=SER.ProviderNPI
left join MDW_Provider rSER on Lab.ReferringPhysicianNPI=rser.ProviderNPI
LEFT join MDW_Location LOC on Lab.LocationName=LOC.LocationName
where not (Biomarker is null and PanelName is null and TestName is null )





 

