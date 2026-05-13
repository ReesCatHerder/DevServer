

/****** Script for SelectTopNRows command from SSMS  ******/
CREATE proc [BR].[Validation_Foundation] as


/*
Modified by: Rees
Modified Date: 10/12/2025
Modifications: Insertion logic for si table
*/

--BEGIN
--Drop table br.err_Foundation

--SELECT A.*, 'I' as InfoOrCrit,
--'bad dates' as ErrorDescription
--into br.err_foundation
--from br.Foundation_XML a
--where isdate(dob)=0 or isdate(CollectionDate)=0

--End

truncate table MDW.[BR].[err_Foundation]
INSERT INTO MDW.[BR].[err_Foundation] (
    ReferenceID, TRF, MRN, PhysicianId, NPI, SampleName, BlockId, TestType, ReceivedDate, Gender,
    FirstName, LastName, DOB, OrderingMD, MedFacilID, MedicalFacilityName, SpecimenSite, CollectionDate,
    Gene, VariantName, SubmittedDiagnosis, PathologyDiagnosis, ServerTime, IsVUS, FunctionalEffect,
    CdsEffect, AlleleFraction, Depth, CopyNumber, Status, Equivocal, NumberOfExons, Position,
    PercentReads, Transcript, Strand, Interpretation, ClinicalTrialNote, Therapies, LoadDate,
    FilePath, ParsedByScript, FileName, Exception_Code, Exception_Column, Exception_Description,
    created_date, Exception_Status, ResolvedDate
)
SELECT 
    d.ReferenceID, d.TRF, d.MRN, d.PhysicianId, d.NPI, d.SampleName, d.BlockId, d.TestType, 
    d.ReceivedDate, d.Gender, d.FirstName, d.LastName, d.DOB, d.OrderingMD, d.MedFacilID, 
    d.MedicalFacilityName, d.SpecimenSite, d.CollectionDate, d.Gene, d.VariantName, 
    d.SubmittedDiagnosis, d.PathologyDiagnosis, d.ServerTime, d.IsVUS, d.FunctionalEffect, 
    d.CdsEffect, d.AlleleFraction, d.Depth, d.CopyNumber, d.Status, d.Equivocal, 
    d.NumberOfExons, d.Position, d.PercentReads, d.Transcript, d.Strand, d.Interpretation, 
    d.ClinicalTrialNote, d.Therapies, d.LoadDate, d.FilePath, d.ParsedByScript, d.FileName,
    v.Exception_Code, v.Exception_Column, v.Exception_Description, GETDATE(), '', ''

FROM [MDW].[BR].[Foundation_XML] d
CROSS APPLY (
    -- ReferenceID: Not null, not empty
  
    SELECT 'INVALID_VALUE', 'TRF', 
        'TRF is missing'
    WHERE d.TRF IS NULL

    -- MRN: Not null, numeric
    UNION ALL
    SELECT 'INVALID_VALUE', 'MRN','MRN is missing'
    WHERE d.MRN IS NULL

    -- PhysicianId: Not null, numeric
    UNION ALL
    SELECT 'INVALID_VALUE', 'PhysicianId', 
        CASE 
            WHEN d.PhysicianId IS NULL THEN 'PhysicianId is missing'
            ELSE 'PhysicianId is not numeric'
        END
    WHERE d.PhysicianId IS NULL OR d.PhysicianId NOT LIKE '[0-9]%'

    -- NPI: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'NPI', 'NPI is missing or empty'
    WHERE d.NPI IS NULL OR TRIM(d.NPI) = ''

    ---- SampleName: Not null, not 'N/A'
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'SampleName', 'SampleName is missing or invalid (N/A)'
    --WHERE d.SampleName IS NULL OR TRIM(d.SampleName) = '' OR d.SampleName = 'N/A'

    -- TestType: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'TestType', 'TestType is missing or empty'
    WHERE d.TestType IS NULL OR TRIM(d.TestType) = ''

    -- ReceivedDate: Not null, not in future
   UNION ALL
    SELECT 'INVALID_DATE', 'ReceivedDate', 
        CASE 
            WHEN d.ReceivedDate IS NULL THEN 'ReceivedDate is missing'
            WHEN TRY_CONVERT(DATE, d.ReceivedDate) IS NULL THEN 'ReceivedDate is not a valid date'
            ELSE 'ReceivedDate is in the future'
        END
    WHERE d.ReceivedDate IS NULL 
       OR TRY_CONVERT(DATE, d.ReceivedDate) IS NULL 
       OR TRY_CONVERT(DATE, d.ReceivedDate) > GETDATE()

    -- Gender: 'Male' or 'Female'
    UNION ALL
    SELECT 'INVALID_VALUE', 'Gender', 'Gender must be Male or Female'
    WHERE d.Gender NOT IN ('Male', 'Female') OR d.Gender IS NULL

    -- FirstName: Not null, not empty, contains letters
    UNION ALL
    SELECT 'MISSING_VALUE', 'FirstName', 'FirstName is missing, empty, or invalid'
    WHERE d.FirstName IS NULL OR TRIM(d.FirstName) = '' OR d.FirstName NOT LIKE '%[A-Z]%'

    -- LastName: Not null, not empty, contains letters
    UNION ALL
    SELECT 'MISSING_VALUE', 'LastName', 'LastName is missing, empty, or invalid'
    WHERE d.LastName IS NULL OR TRIM(d.LastName) = '' OR d.LastName NOT LIKE '%[A-Z]%'

    -- DOB: Not null, not in future, not before 1900
   UNION ALL
    SELECT 'INVALID_DATE', 'DOB', 
        CASE 
            WHEN d.DOB IS NULL THEN 'DOB is missing'
            WHEN TRY_CONVERT(DATE, d.DOB) IS NULL THEN 'DOB is not a valid date'
            WHEN TRY_CONVERT(DATE, d.DOB) > GETDATE() THEN 'DOB is in the future'
            ELSE 'DOB is too old'
        END
    WHERE d.DOB IS NULL 
       OR TRY_CONVERT(DATE, d.DOB) IS NULL 
       OR TRY_CONVERT(DATE, d.DOB) > GETDATE() 
       OR TRY_CONVERT(DATE, d.DOB) < '1900-01-01'

    -- OrderingMD: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'OrderingMD', 'OrderingMD is missing or empty'
    WHERE d.OrderingMD IS NULL OR TRIM(d.OrderingMD) = ''

    -- MedFacilID: Not null, numeric
    UNION ALL
    SELECT 'INVALID_VALUE', 'MedFacilID', 
        CASE 
            WHEN d.MedFacilID IS NULL THEN 'MedFacilID is missing'
            ELSE 'MedFacilID is not numeric'
        END
    WHERE d.MedFacilID IS NULL OR d.MedFacilID NOT LIKE '[0-9]%'

    -- MedicalFacilityName: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'MedicalFacilityName', 'MedicalFacilityName is missing or empty'
    WHERE d.MedicalFacilityName IS NULL OR TRIM(d.MedicalFacilityName) = ''

    -- SpecimenSite: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'SpecimenSite', 'SpecimenSite is missing or empty'
    WHERE d.SpecimenSite IS NULL OR TRIM(d.SpecimenSite) = ''

    -- CollectionDate: Not null, not in future
    UNION ALL
    SELECT 'INVALID_DATE', 'CollectionDate', 
        CASE 
            WHEN d.CollectionDate IS NULL THEN 'CollectionDate is missing'
            WHEN TRY_CONVERT(DATE, d.CollectionDate) IS NULL THEN 'CollectionDate is not a valid date'
            ELSE 'CollectionDate is in the future'
        END
    WHERE d.CollectionDate IS NULL 
       OR TRY_CONVERT(DATE, d.CollectionDate) IS NULL 
       OR TRY_CONVERT(DATE, d.CollectionDate) > GETDATE()

    -- Gene: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'Gene', 'Gene is missing or empty'
    WHERE d.Gene IS NULL OR TRIM(d.Gene) = ''

    -- VariantName: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'VariantName', 'VariantName is missing or empty'
    WHERE d.VariantName IS NULL OR TRIM(d.VariantName) = ''

    -- SubmittedDiagnosis: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'SubmittedDiagnosis', 'SubmittedDiagnosis is missing or empty'
    WHERE d.SubmittedDiagnosis IS NULL OR TRIM(d.SubmittedDiagnosis) = ''

    -- PathologyDiagnosis: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'PathologyDiagnosis', 'PathologyDiagnosis is missing or empty'
    WHERE d.PathologyDiagnosis IS NULL OR TRIM(d.PathologyDiagnosis) = ''

    -- ServerTime: Not null, not in future
    UNION ALL
    SELECT 'INVALID_DATE', 'ServerTime', 
        CASE 
            WHEN d.ServerTime IS NULL THEN 'ServerTime is missing'
            WHEN TRY_CONVERT(DATE, d.ServerTime) IS NULL THEN 'ServerTime is not a valid date'
            ELSE 'ServerTime is in the future'
        END
    WHERE d.ServerTime IS NULL 
       OR TRY_CONVERT(DATE, d.ServerTime) IS NULL 
       OR TRY_CONVERT(DATE, d.ServerTime) > GETDATE()

    ---- IsVUS: Must be 'true' or 'false'
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'IsVUS', 'IsVUS must be true or false'
    --WHERE d.IsVUS NOT IN ('true', 'false') OR d.IsVUS IS NULL

    -- CopyNumber: Must be positive if not null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'CopyNumber', 'CopyNumber must be positive'
    --WHERE d.CopyNumber IS NOT NULL AND d.CopyNumber <= 0

    ---- Status: Not null, not empty
    --UNION ALL
    --SELECT 'MISSING_VALUE', 'Status', 'Status is missing or empty'
    --WHERE d.Status IS NULL OR TRIM(d.Status) = ''

    ---- Equivocal: Must be 'true' or 'false'
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'Equivocal', 'Equivocal must be true or false'
    --WHERE d.Equivocal NOT IN ('true', 'false') OR d.Equivocal IS NULL

    ---- NumberOfExons: Must be in format 'X of Y' or valid integer
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'NumberOfExons', 'NumberOfExons is invalid'
    --WHERE d.NumberOfExons IS NULL 
    --   OR (d.NumberOfExons NOT LIKE '[0-9] of [0-9]' AND d.NumberOfExons NOT LIKE '[0-9]%')

    -- LoadDate: Not null, not in future
    UNION ALL
    SELECT 'INVALID_DATE', 'LoadDate', 
        CASE 
            WHEN d.LoadDate IS NULL THEN 'LoadDate is missing'
            WHEN TRY_CONVERT(DATE, d.LoadDate) IS NULL THEN 'LoadDate is not a valid date'
            ELSE 'LoadDate is in the future'
        END
    WHERE d.LoadDate IS NULL 
       OR TRY_CONVERT(DATE, d.LoadDate) IS NULL 
       OR TRY_CONVERT(DATE, d.LoadDate) > GETDATE()

    -- FilePath: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'FilePath', 'FilePath is missing or empty'
    WHERE d.FilePath IS NULL OR TRIM(d.FilePath) = ''

    -- ParsedByScript: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'ParsedByScript', 'ParsedByScript is missing or empty'
    WHERE d.ParsedByScript IS NULL OR TRIM(d.ParsedByScript) = ''

    -- FileName: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'FileName', 'FileName is missing or empty'
    WHERE d.FileName IS NULL OR TRIM(d.FileName) = ''

    -- Logical Check: ReceivedDate >= CollectionDate
    --UNION ALL
    --SELECT 'LOGICAL_ERROR', 'ReceivedDate', 
    --    'ReceivedDate is earlier than CollectionDate'
    --WHERE d.ReceivedDate < d.CollectionDate

    ---- Logical Check: LoadDate >= ServerTime
    --UNION ALL
    --SELECT 'LOGICAL_ERROR', 'LoadDate', 
    --    'LoadDate is earlier than ServerTime'
    --WHERE d.LoadDate < d.ServerTime
) v(Exception_Code, Exception_Column, Exception_Description)
WHERE v.Exception_Code IS NOT NULL;

UPDate br.Foundation_XML set firstname = NULL where firstname = ''
update br.foundation_xml set LastName = null where lastname = ''
update br.Foundation_XML set DOB = null where isdate(dob)=0 
update br.Foundation_XML set AlleleFraction = null where AlleleFraction=''
update br.Foundation_XML set depth = null where depth= ''
update br.Foundation_XML set CopyNumber = null where CopyNumber=''
update br.Foundation_XML set PercentReads = null where PercentReads=''






Truncate Table si.Foundation_xml
INSERT INTO si.Foundation_xml
Select
Case when (ReferenceID)='' then '99999' else ReferenceID end as ReferenceID,
trf,
mrn,
PhysicianId,
NPI,
SampleName,
BlockId,
testtype,
try_cast(receivedDate as date) ReceivedDate,
Gender,
FirstName,
LastName,
try_Cast(DOB as date) DOB,
OrderingMD,
MedFacilID,
MedicalFacilityName,
SpecimenSite,
try_cast(collectionDate as date) CollectionDate,
Gene,
VariantName,
SubmittedDiagnosis,
PathologyDiagnosis,
try_Cast(ServerTime as Datetime) ServerTime,
isVUS,
FunctionalEffect,
CdsEffect,
Case when isnumeric(AlleleFraction) = 0 Then NULL else allelefraction end as AlleleFraction,
Case when isnumeric(Depth)=0 then NULL else Depth end as Depth,
Case when isnumeric(CopyNumber)=0 then null else CopyNumber end as CopyNumber,
Status,
Equivocal,
NumberOfExons,
Position,
Case when isnumeric(PercentReads)=0 then null else PercentReads end as PercentReads,
Transcript,
Strand,
Interpretation,
ClinicalTrialNote,
Therapies,
try_cast(Loaddate as date),
filepath,
ParsedByScript,
Filename
From br.Foundation_XML
where not (FirstName is null or LastName is null or DOB is null)







