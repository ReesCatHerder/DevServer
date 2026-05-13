
CREATE procedure [SI].[CVPToLabTestData]  as
Delete from MDW_LabTestData where LabTestDataID like 'CVP%'

Insert into MDW_LabTestData
Select Distinct
'CVP' + '-' + [ID] as LabTestDataID,
'CVP' as 'ReferenceLab',
cdu.file_name as 'InputFile',
[ID] as 'AccessionNumber',
[TREATMENT_IDENTIFIER] as 'ReportType',
Cast([DECIDED_ON] as Datetime) as 'OrderDate',
Cast([DECIDED_ON] as Datetime) as 'OrderDate_txopm',
Cast([DECIDED_ON] as Datetime) as 'CollectionDate_Tumor',
Cast([DECIDED_ON] as Datetime) as 'ReceivedDate_Tumor',
Cast([DECIDED_ON] as Datetime) as  'ApproveDate',
CAST([DECIDED_ON] as datetime) as 'ReportDate',
CAST([DECIDED_ON] as Datetime) as 'ApproveOrReportDate_txopm',
'' as 'Patient_MDWID',
PATIENT_LAST_NAME+','+PATIENT_FIRST_NAME+'-'+CONVERT(VARCHAR(8),CAST(Patient_DOB as Date),112),
'' as 'PanelName',
'' as 'TestName',
--'' as 'TranscriptID',
'' as 'Methodology',
'' as 'Technology',
'' as 'Technology_txopm',
'' as 'SpecimenSite_normal',
'' as 'SpecimenSite_tumor',
'' as 'SpecimenType_normal',
'' as 'SpecimenType_tumor',
[ID] as 'SpecimenID_normal',
[ID] as 'SpecimenID_tumor',
'' as MDW_ordering_Physician_ID,
'' as MDW_Referring_Physician_ID,
'' as MDW_LocationID,
'' as 'BenefitDrugs',
'' as 'LackOfBenefitDrugs',
'CVP' + cdu.file_name as Load_source
from si.CVP_DECISION_USON cDU
