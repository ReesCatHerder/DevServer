
CREATE procedure [SI].[CVPToLabTestDataII]  as
Delete from MDW_LabTestDataII where LabTestDataID like 'CVP%'

Insert into MDW_LabTestDataII
Select Distinct
'CVP' + '-' + [ID] as LabTestDataID,
'CVP' as 'ReferenceLab',
cdu.file_name as 'InputFile',
[ID] as 'AccessionNumber',
ID as AccessionNumber_txopm,
cdu.[STATUS] as 'ReportType',
Cast([DECIDED_ON] as Datetime) as 'OrderDate',
Cast([DECIDED_ON] as Datetime) as 'OrderDate_txopm',
'',
Cast([DECIDED_ON] as Datetime) as 'CollectionDate_Tumor',
'',
Cast([DECIDED_ON] as Datetime) as 'ReceivedDate_Tumor',
Cast([DECIDED_ON] as Datetime) as  'ApproveDate',
CAST([DECIDED_ON] as datetime) as 'ReportDate',
CAST([DECIDED_ON] as Datetime) as 'ApproveOrReportDate_txopm',
COALESCE (pat.IKM_PatientID, Cdu.Patient_MRN, CDU.Patient_Last_name + ',' + CDU.Patient_First_Name) as 'Patient_MDWID',
'',
cdu.DISEASE_NAME as 'Diagnosis',
'',
'',
'',
cdu.TREATMENT_NAME as 'PanelName',
cdu.TREATMENT_NAME as 'TestName',
--'' as 'TranscriptID',
'' as 'Methodology',
'' as 'Technology',
'' as 'Technology_txopm',
--'' as 'SpecimenSite_normal',
--'' as 'SpecimenSite_tumor',
--'' as 'SpecimenType_normal',
--'' as 'SpecimenType_tumor',
--[ID] as 'SpecimenID_normal',
--[ID] as 'SpecimenID_tumor',
Coalesce(ser.mdw_providerid, '000') as MDW_ordering_Physician_ID,
'' as MDW_Referring_Physician_ID,
'' as MDW_LocationID,
--'' as 'BenefitDrugs',
--'' as 'LackOfBenefitDrugs',
'CVP' + cdu.file_name as Load_source
from si.CVP_DECISION_USON cDU
LEFT JOIN MDW_Patient PAT on cdu.PATIENT_LAST_NAME=Pat.PatientLastName and cdu.PATIENT_FIRST_NAME=pat.PatientFirstName and cast (cdu.PATIENT_DOB as date)=cast(pat.DateOfBirth as date)
LEFT JOIN MDW_Provider SER on cdu.PROVIDER_LAST_NAME=ser.Provider_LastName and cdu.PROVIDER_FIRST_NAME=ser.Provider_FirstName


