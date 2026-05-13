
CREATE procedure [SI].[GreatDBToLabTestData]  as
Delete from MDW_LabTestData where LabTestDataID like 'GreatDB%'

Insert into MDW_LabTestData
Select Distinct
Coalesce(ReferenceLab, 'GreatDB') + '-' + Coalesce(PanelName, TestName,Biomarker) + '-' + Coalesce(CONVERT(VARCHAR(10),cast(approveorreportdate_txopm as date),112),'99999999') + '-'+ PatientKey as LabTestDataID,
Coalesce(ReferenceLab, 'GreatDB') as 'ReferenceLab',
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
'GreatDB' + InputFile as Load_source
from si.MDW_Std_GreatDB
where not (PanelName is null and TestName is null and Biomarker is null)
and PatientKey not in ('Bramel, Breast-32322',
'zzz, test-32513',
'Test Patient, Block 2-35059',
'ZZZ, Test-32322',
'Test, COLON TRAINING-28538',
'Moreno, High Risk Breast Cancer-32322',
'Roman, High Risk Breast-32721',
'Alegria, High Risk Breast Cancer-32322',
'zzz, test-32222',
'zzzlondon, zzzsky-32540',
'Timis, Colon Training Test-27442',
'High Risk, Breast Test-29765',
'Test, COLON TRAINING TEST COLON-28538',
'Test, High Risk Breast-33410',
'Westwood, HighRiskBreast-32322',
'Patel, Gayle-28856',
'Bauer, High Risk Breast Test-33417',
'Barker, High Risk Breast Test-32322')








 

