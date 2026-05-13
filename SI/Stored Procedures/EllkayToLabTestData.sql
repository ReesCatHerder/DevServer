

CREATE procedure [SI].[EllkayToLabTestData]  as
Delete from MDW_LabTestData where LabTestDataID like 'Ellkay%'

Insert into MDW_LabTestData
Select Distinct
Coalesce(ReferenceLab, 'Ellkay') + '-' + Coalesce(PanelName, TestName,Biomarker) + '-' + Coalesce(CONVERT(VARCHAR(10),cast(approveorreportdate_txopm as date),112),'99999999') + '-'+ PatientKey as LabTestDataID,
Coalesce(ReferenceLab, 'Ellkay') as 'ReferenceLab',
Staging_file_name as 'InputFile',
AccessionNumber as 'AccessionNumber',
ReportType as 'ReportType',
Cast(OrderDate as Datetime) as 'OrderDate',
Cast(OrderDate_txopm as Datetime) as 'OrderDate_txopm',
Cast(CollectionDate_Tumor as Datetime) as 'CollectionDate_Tumor',
Cast(ReceiveDate_tumor as Datetime) as 'ReceivedDate_Tumor',
Cast(Approvedate as Datetime) as  'ApproveDate',
CAST(reportDate as datetime) as 'ReportDate',
CAST(ApproveOrReportDate_txopm as Datetime) as 'ApproveOrReportDate_txopm',
'' as 'Patient_MDWID',
PatientKey,
PanelName as 'PanelName',
TestName as 'TestName',
--Transcript_ID as 'TranscriptID',
Methodology as 'Methodology',
Technology as 'Technology',
Technology_txopm as 'Technology_txopm',
SpecimenSite_normal as 'SpecimenSite_normal',
SpecimenSite_tumor as 'SpecimenSite_tumor',
SpecimenType_normal as 'SpecimenType_normal',
SpecimenType_tumor as 'SpecimenType_tumor',
SpecimenID_normal as 'SpecimenID_normal',
SpecimenID_tumor as 'SpecimenID_tumor',
'' as MDW_ordering_Physician_ID,
'' as MDW_Referring_Physician_ID,
'' as MDW_LocationID,
BenefitDrugs as 'BenefitDrugs',
LackOfBenefitDrugs as 'LackOfBenefitDrugs',
'Ellkay' + InputFile as Load_source
from si.MDW_std_Ellkay with(nolock)
where not (Biomarker is null )
---Filter Supressed for now (and PanelName is null and TestName is null)


 

