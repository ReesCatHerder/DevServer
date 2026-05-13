/****** Script for SelectTopNRows command from SSMS  ******/
CREATE Proc [BR].[Validation_Medfusion_Labseq]
as
---------------------------------------------Validate Fields---------------------------
--Truncate table MDW.BR.Err_Medfusion_Labseq 
--INSERT INTO MDW.BR.Err_Medfusion_Copath 
--SELECT a.*, 'I' as InfoOrCrit, 
--case when((DOB is null or DOB = 'NULL' or DOB = '' or ISDate(DOB)=0)
--OR (OrderDate is null or OrderDate = 'NULL' or OrderDate = '' or ISDate(OrderDate)=0)
----OR (CollectionDate_normal is null or CollectionDate_normal = 'NULL' or CollectionDate_normal = '' or ISDate(CollectionDate_normal)=0)
--OR (CollectionDate is null or CollectionDate = 'NULL' or CollectionDate = '' or ISDate(CollectionDate)=0)
----OR (ReportDate is null or ReportDate = 'NULL' or ReportDate = '' or ISDate(ReportDate)=0)
--OR (ReceiveDate is null or ReceiveDate = 'NULL' or ReceiveDate = '' or ISDate(ReceiveDate)=0)
----OR (ReceiveDate_normal is null or ReceiveDate_normal = 'NULL' or ReceiveDate_normal = '' or ISDate(ReceiveDate_normal)=0)
--OR (ApproveDate is null or ApproveDate = 'NULL' or ApproveDate = '' or ISDate(ApproveDate)=0))
--then 'Date_Exception'
--when((Biomarker is null or Biomarker = 'NULL' or Biomarker = '' or len(Biomarker)=0))
--then 'Biomarker_Exception'
--when((PatientLastName is null or PatientLastName = 'NULL' or PatientLastName = '' or len(PatientLastName)=0) or
--(PatientFirstName is null or PatientFirstName = 'NULL' or PatientFirstName = '' or len(PatientFirstName)=0))
--then 'PatientName_Exception'
--when((MRN is null or MRN = 'NULL' or MRN = '' or len(MRN)=0))
--then 'MRN_Exception'
--when((Txo_AccessionNumber is null or Txo_AccessionNumber = 'NULL' or Txo_AccessionNumber = '' or len(Txo_AccessionNumber)=0))
--then 'AccessionNumber/Txo_AccessionNumber_Exception'
--when((RawResult is null or RawResult = 'NULL' or RawResult = '' or len(RawResult)=0))
--then 'RawResult_Exception'
--else
--'Source_Exceptions' end as Error
----INTO MDW.BR.Err_Medfusion_Labseq_Stage  
--from MDW.BR.Medfusion_Copath a
--WHERE (DOB is null or DOB = 'NULL' or DOB = '' or ISDate(DOB)=0)
--OR (OrderDate is null or OrderDate = 'NULL' or OrderDate = '' or ISDate(OrderDate)=0)
----OR (CollectionDate_normal is null or CollectionDate_normal = 'NULL' or CollectionDate_normal = '' or ISDate(CollectionDate_normal)=0)
--OR (CollectionDate is null or CollectionDate = 'NULL' or CollectionDate = '' or ISDate(CollectionDate)=0)
----OR (ReportDate is null or ReportDate = 'NULL' or ReportDate = '' or ISDate(ReportDate)=0)
--OR (ReceiveDate is null or ReceiveDate = 'NULL' or ReceiveDate = '' or ISDate(ReceiveDate)=0)
----OR (ReceiveDate_normal is null or ReceiveDate_normal = 'NULL' or ReceiveDate_normal = '' or ISDate(ReceiveDate_normal)=0)
--OR (ApproveDate is null or ApproveDate = 'NULL' or ApproveDate = '' or ISDate(ApproveDate)=0)
--OR (Biomarker is null or Biomarker = 'NULL' or Biomarker = '' or len(Biomarker)=0)
--OR (PatientLastName is null or PatientLastName = 'NULL' or PatientLastName = '' or len(PatientLastName)=0)
--OR (PatientFirstName is null or PatientFirstName = 'NULL' or PatientFirstName = '' or len(PatientFirstName)=0)
--OR (MRN is null or MRN = 'NULL' or MRN = '' or len(MRN)=0)
--OR (Txo_AccessionNumber is null or Txo_AccessionNumber = 'NULL' or Txo_AccessionNumber = '' or len(Txo_AccessionNumber)=0)
--OR (RawResult is null or RawResult = 'NULL' or RawResult = '' or len(RawResult)=0)


---------------------------------------------------------------------------

TRUNCATE TABLE [MDW].[BR].[Err_Medfusion_Labseq];

INSERT INTO [MDW].[BR].[Err_Medfusion_Labseq] (
    order_number, requisition_number, panel_cancelled, first_name, last_name, gender, date_of_birth, MRN,
    ordering_physician, npi, site_code, date_collected, date_ordered, date_received, date_requisition_approval,
    panel_name, test_name, biomarker, raw_result, order_count, cancelled_field, parent_disease_type,
    specimen_type_mol, patient_diagnosis, PDL1_Status, MSI_Status, Significance, VAF, tier, LOE,
    gene_alteration_dna, gene_alteration_protein, fusion_partner_name, display, Report_type, QNS,
    fromApprovedDate, toApprovedDate, Path, Loaded_date, FileName,
    Exception_Code, Exception_Column, Exception_Description, created_date, Exception_Status, ResolvedDate
)
SELECT 
    d.order_number, d.requisition_number, d.panel_cancelled, d.first_name, d.last_name, d.gender,
    d.date_of_birth, d.MRN, d.ordering_physician, d.npi, d.site_code, d.date_collected, d.date_ordered,
    d.date_received, d.date_requisition_approval, d.panel_name, d.test_name, d.biomarker, d.raw_result,
    d.order_count, d.cancelled_field, d.parent_disease_type, d.specimen_type_mol, d.patient_diagnosis,
    d.PDL1_Status, d.MSI_Status, d.Significance, d.VAF, d.tier, d.LOE, d.gene_alteration_dna,
    d.gene_alteration_protein, d.fusion_partner_name, d.display, d.Report_type, d.QNS,
    d.fromApprovedDate, d.toApprovedDate, d.Path, d.Loaded_date, d.FileName,
    v.Exception_Code, v.Exception_Column, v.Exception_Description, GETDATE(), '', ''
FROM [MDW].[BR].Medfusion_Labseq d
CROSS APPLY (
    -- order_number: Not null, not empty
    SELECT 'MISSING_VALUE', 'order_number', 'order_number is missing or empty'
    WHERE d.order_number IS NULL OR TRIM(d.order_number) = ''

    -- requisition_number: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'requisition_number', 'requisition_number is missing or empty'
    WHERE d.requisition_number IS NULL OR TRIM(d.requisition_number) = ''

    ---- panel_cancelled: Must be 'Y' or 'N'
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'panel_cancelled', 'panel_cancelled must be Y or N'
    --WHERE d.panel_cancelled NOT IN ('Y', 'N') OR d.panel_cancelled IS NULL

    -- first_name: Not null, not empty, contains letters
    UNION ALL
    SELECT 'MISSING_VALUE', 'first_name', 'first_name is missing, empty, or invalid'
    WHERE d.first_name IS NULL OR TRIM(d.first_name) = '' OR d.first_name NOT LIKE '%[A-Z]%'

    -- last_name: Not null, not empty, contains letters
    UNION ALL
    SELECT 'MISSING_VALUE', 'last_name', 'last_name is missing, empty, or invalid'
    WHERE d.last_name IS NULL OR TRIM(d.last_name) = '' OR d.last_name NOT LIKE '%[A-Z]%'

    -- gender: Must be 'Male' or 'Female'
    UNION ALL
    SELECT 'INVALID_VALUE', 'gender', 'gender must be Male or Female'
    WHERE d.gender NOT IN ('Male', 'Female') OR d.gender IS NULL

    -- date_of_birth: Not null, not in future, not before 1900
    UNION ALL
    SELECT 'INVALID_DATE', 'date_of_birth', 
        CASE 
            WHEN d.date_of_birth IS NULL THEN 'date_of_birth is missing'
            WHEN TRY_CONVERT(DATE, d.date_of_birth) IS NULL THEN 'date_of_birth is not a valid date'
            WHEN TRY_CONVERT(DATE, d.date_of_birth) > GETDATE() THEN 'date_of_birth is in the future'
            ELSE 'date_of_birth is too old'
        END
    WHERE d.date_of_birth IS NULL 
       OR TRY_CONVERT(DATE, d.date_of_birth) IS NULL 
       OR TRY_CONVERT(DATE, d.date_of_birth) > GETDATE() 
       OR TRY_CONVERT(DATE, d.date_of_birth) < '1900-01-01'

    -- MRN: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'MRN', 'MRN is missing or empty'
    WHERE d.MRN IS NULL OR TRIM(d.MRN) = ''

    -- ordering_physician: Not null, not empty, contains letters
    UNION ALL
    SELECT 'MISSING_VALUE', 'ordering_physician', 'ordering_physician is missing, empty, or invalid'
    WHERE d.ordering_physician IS NULL OR TRIM(d.ordering_physician) = '' OR d.ordering_physician NOT LIKE '%[A-Z]%'

    -- npi: Not null, numeric
    UNION ALL
    SELECT 'INVALID_VALUE', 'npi', 
        CASE 
            WHEN d.npi IS NULL THEN 'npi is missing'
            ELSE 'npi is not numeric'
        END
    WHERE d.npi IS NULL OR d.npi NOT LIKE '[0-9]%'

    -- site_code: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'site_code', 'site_code is missing or empty'
    WHERE d.site_code IS NULL OR TRIM(d.site_code) = ''

    -- date_collected: Not null, not in future
    UNION ALL
    SELECT 'INVALID_DATE', 'date_collected', 
        CASE 
            WHEN d.date_collected IS NULL THEN 'date_collected is missing'
            WHEN TRY_CONVERT(DATE, d.date_collected) IS NULL THEN 'date_collected is not a valid date'
            ELSE 'date_collected is in the future'
        END
    WHERE d.date_collected IS NULL 
       OR TRY_CONVERT(DATE, d.date_collected) IS NULL 
       OR TRY_CONVERT(DATE, d.date_collected) > GETDATE()

    -- date_ordered: Not null, not in future
    UNION ALL
    SELECT 'INVALID_DATE', 'date_ordered', 
        CASE 
            WHEN d.date_ordered IS NULL THEN 'date_ordered is missing'
            WHEN TRY_CONVERT(DATE, d.date_ordered) IS NULL THEN 'date_ordered is not a valid date'
            ELSE 'date_ordered is in the future'
        END
    WHERE d.date_ordered IS NULL 
       OR TRY_CONVERT(DATE, d.date_ordered) IS NULL 
       OR TRY_CONVERT(DATE, d.date_ordered) > GETDATE()

    -- date_received: Not null, not in future
    UNION ALL
    SELECT 'INVALID_DATE', 'date_received', 
        CASE 
            WHEN d.date_received IS NULL THEN 'date_received is missing'
            WHEN TRY_CONVERT(DATE, d.date_received) IS NULL THEN 'date_received is not a valid date'
            ELSE 'date_received is in the future'
        END
    WHERE d.date_received IS NULL 
       OR TRY_CONVERT(DATE, d.date_received) IS NULL 
       OR TRY_CONVERT(DATE, d.date_received) > GETDATE()

    -- date_requisition_approval: Not null, not in future
    UNION ALL
    SELECT 'INVALID_DATE', 'date_requisition_approval', 
        CASE 
            WHEN d.date_requisition_approval IS NULL THEN 'date_requisition_approval is missing'
            WHEN TRY_CONVERT(DATE, d.date_requisition_approval) IS NULL THEN 'date_requisition_approval is not a valid date'
            ELSE 'date_requisition_approval is in the future'
        END
    WHERE d.date_requisition_approval IS NULL 
       OR TRY_CONVERT(DATE, d.date_requisition_approval) IS NULL 
       OR TRY_CONVERT(DATE, d.date_requisition_approval) > GETDATE()

    -- panel_name: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'panel_name', 'panel_name is missing or empty'
    WHERE d.panel_name IS NULL OR TRIM(d.panel_name) = ''

    -- test_name: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'test_name', 'test_name is missing or empty'
    WHERE d.test_name IS NULL OR TRIM(d.test_name) = ''

    -- biomarker: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'biomarker', 'biomarker is missing or empty'
    WHERE d.biomarker IS NULL OR TRIM(d.biomarker) = ''

    -- raw_result: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'raw_result', 'raw_result is missing or empty'
    WHERE d.raw_result IS NULL OR TRIM(d.raw_result) = ''

    ---- order_count: Must be positive integer
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'order_count', 'order_count must be a positive integer'
    --WHERE d.order_count IS NULL OR TRY_CONVERT(INT, d.order_count) IS NULL OR TRY_CONVERT(INT, d.order_count) <= 0

    -- cancelled_field: Must be 0 or 1
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'cancelled_field', 'cancelled_field must be 0 or 1'
    --WHERE d.cancelled_field IS NOT NULL AND d.cancelled_field NOT IN ('0', '1')

    -- parent_disease_type: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'parent_disease_type', 'parent_disease_type is missing or empty'
    WHERE d.parent_disease_type IS NULL OR TRIM(d.parent_disease_type) = ''

    -- specimen_type_mol: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'specimen_type_mol', 'specimen_type_mol is missing or empty'
    WHERE d.specimen_type_mol IS NULL OR TRIM(d.specimen_type_mol) = ''

    -- patient_diagnosis: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'patient_diagnosis', 'patient_diagnosis is missing or empty'
    WHERE d.patient_diagnosis IS NULL OR TRIM(d.patient_diagnosis) = ''

    -- PDL1_Status: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'PDL1_Status', 'PDL1_Status is invalid'
    --WHERE d.PDL1_Status IS NOT NULL AND TRIM(d.PDL1_Status) = ''

    -- MSI_Status: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'MSI_Status', 'MSI_Status is invalid'
    --WHERE d.MSI_Status IS NOT NULL AND TRIM(d.MSI_Status) = ''

    -- Significance: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'Significance', 'Significance is missing or empty'
    WHERE d.Significance IS NULL OR TRIM(d.Significance) = ''

    -- VAF: Must be between 0 and 1 if not null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'VAF', 'VAF must be between 0 and 1'
    --WHERE d.VAF IS NOT NULL AND (TRY_CONVERT(FLOAT, d.VAF) IS NULL OR TRY_CONVERT(FLOAT, d.VAF) < 0 OR TRY_CONVERT(FLOAT, d.VAF) > 1)

    -- tier: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'tier', 'tier is missing or empty'
    WHERE d.tier IS NULL OR TRIM(d.tier) = ''

    -- LOE: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'LOE', 'LOE is invalid'
    --WHERE d.LOE IS NOT NULL AND TRIM(d.LOE) = ''

    -- gene_alteration_dna: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'gene_alteration_dna', 'gene_alteration_dna is missing or empty'
    WHERE d.gene_alteration_dna IS NULL OR TRIM(d.gene_alteration_dna) = ''

    -- gene_alteration_protein: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'gene_alteration_protein', 'gene_alteration_protein is missing or empty'
    WHERE d.gene_alteration_protein IS NULL OR TRIM(d.gene_alteration_protein) = ''

    -- fusion_partner_name: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'fusion_partner_name', 'fusion_partner_name is invalid'
    --WHERE d.fusion_partner_name IS NOT NULL AND TRIM(d.fusion_partner_name) = ''

    -- display: Not null, not empty
    --UNION ALL
    --SELECT 'MISSING_VALUE', 'display', 'display is missing or empty'
    --WHERE d.display IS NULL OR TRIM(d.display) = ''

    -- Report_type: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'Report_type', 'Report_type is missing or empty'
    WHERE d.Report_type IS NULL OR TRIM(d.Report_type) = ''

    -- QNS: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'QNS', 'QNS is invalid'
    --WHERE d.QNS IS NOT NULL AND TRIM(d.QNS) = ''

    -- fromApprovedDate: Not null, not in future
    --UNION ALL
    --SELECT 'INVALID_DATE', 'fromApprovedDate', 
    --    CASE 
    --        WHEN d.fromApprovedDate IS NULL THEN 'fromApprovedDate is missing'
    --        WHEN TRY_CONVERT(DATE, d.fromApprovedDate) IS NULL THEN 'fromApprovedDate is not a valid date'
    --        ELSE 'fromApprovedDate is in the future'
    --    END
    --WHERE d.fromApprovedDate IS NULL 
    --   OR TRY_CONVERT(DATE, d.fromApprovedDate) IS NULL 
    --   OR TRY_CONVERT(DATE, d.fromApprovedDate) > GETDATE()

    ---- toApprovedDate: Not null, not in future
    --UNION ALL
    --SELECT 'INVALID_DATE', 'toApprovedDate', 
    --    CASE 
    --        WHEN d.toApprovedDate IS NULL THEN 'toApprovedDate is missing'
    --        WHEN TRY_CONVERT(DATE, d.toApprovedDate) IS NULL THEN 'toApprovedDate is not a valid date'
    --        ELSE 'toApprovedDate is in the future'
    --    END
    --WHERE d.toApprovedDate IS NULL 
    --   OR TRY_CONVERT(DATE, d.toApprovedDate) IS NULL 
    --   OR TRY_CONVERT(DATE, d.toApprovedDate) > GETDATE()

    -- Path: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'Path', 'Path is missing or empty'
    WHERE (d.Path IS NULL OR TRIM(d.Path) = '') and year(Loaded_date)>2023

    -- Loaded_date: Not null, not in future
    UNION ALL
    SELECT 'INVALID_DATE', 'Loaded_date', 
        CASE 
            WHEN d.Loaded_date IS NULL THEN 'Loaded_date is missing'
            WHEN TRY_CONVERT(DATE, d.Loaded_date) IS NULL THEN 'Loaded_date is not a valid date'
            ELSE 'Loaded_date is in the future'
        END
    WHERE d.Loaded_date IS NULL 
       OR TRY_CONVERT(DATE, d.Loaded_date) IS NULL 
       OR TRY_CONVERT(DATE, d.Loaded_date) > GETDATE()

    -- FileName: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'FileName', 'FileName is missing or empty'
    WHERE d.FileName IS NULL OR TRIM(d.FileName) = ''

    -- Logical Check: date_received >= date_collected
    --UNION ALL
    --SELECT 'LOGICAL_ERROR', 'date_received', 'date_received is earlier than date_collected'
    --WHERE TRY_CONVERT(DATE, d.date_received) < TRY_CONVERT(DATE, d.date_collected)

    -- Logical Check: date_ordered >= date_collected
    --UNION ALL
    --SELECT 'LOGICAL_ERROR', 'date_ordered', 'date_ordered is earlier than date_collected'
    --WHERE TRY_CONVERT(DATE, d.date_ordered) < TRY_CONVERT(DATE, d.date_collected)

    -- Logical Check: date_requisition_approval >= date_received
    --UNION ALL
    --SELECT 'LOGICAL_ERROR', 'date_requisition_approval', 'date_requisition_approval is earlier than date_received'
    --WHERE TRY_CONVERT(DATE, d.date_requisition_approval) < TRY_CONVERT(DATE, d.date_received)

    -- Logical Check: toApprovedDate >= fromApprovedDate
    --UNION ALL
    --SELECT 'LOGICAL_ERROR', 'toApprovedDate', 'toApprovedDate is earlier than fromApprovedDate'
    --WHERE TRY_CONVERT(DATE, d.toApprovedDate) < TRY_CONVERT(DATE, d.fromApprovedDate)
) v(Exception_Code, Exception_Column, Exception_Description)
WHERE v.Exception_Code IS NOT NULL;
