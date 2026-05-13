

/****** Script for SelectTopNRows command from SSMS  ******/
CREATE proc [BR].[Validation_Neogenomics] as



--------------------------------Validation Steps----------------------------------------------------
--INSERT INTO MDW.[BR].[Err_NeoGen_Staging_Wkly]
--SELECT a.*, 'I' as InfoOrCrit, 
--case when((DOB is null or DOB = 'NULL' or DOB = '' or ISDate(DOB)=0)
--OR (OrderDate is null or OrderDate = 'NULL' or OrderDate = '' or ISDate(OrderDate)=0)
----OR (CollectionDate_normal is null or CollectionDate_normal = 'NULL' or CollectionDate_normal = '' or ISDate(CollectionDate_normal)=0)
--OR (CollectionDate is null or CollectionDate = 'NULL' or CollectionDate = '' or ISDate(CollectionDate)=0)
--OR (ReportDate is null or ReportDate = 'NULL' or ReportDate = '' or ISDate(ReportDate)=0)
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
--when((AccessionNumber is null or AccessionNumber = 'NULL' or AccessionNumber = '' or len(AccessionNumber)=0))
--then 'AccessionNumber_Exception'
--when((RawResult is null or RawResult = 'NULL' or RawResult = '' or len(RawResult)=0))
--then 'RawResult_Exception'
--else
--'Source_Exceptions' end as [ErDescription] --Error,

----INTO MDW.[BR].[Err_NeoGen_Staging_Wkly]
--from MDW.[BR].Neogenomics_CSV a
--WHERE ((DOB is null or DOB = 'NULL' or DOB = '' or ISDate(DOB)=0)
--OR (OrderDate is null or OrderDate = 'NULL' or OrderDate = '' or ISDate(OrderDate)=0)
----OR (CollectionDate_normal is null or CollectionDate_normal = 'NULL' or CollectionDate_normal = '' or ISDate(CollectionDate_normal)=0)
--OR (CollectionDate is null or CollectionDate = 'NULL' or CollectionDate = '' or ISDate(CollectionDate)=0)
--OR (ReportDate is null or ReportDate = 'NULL' or ReportDate = '' or ISDate(ReportDate)=0)
--OR (ReceiveDate is null or ReceiveDate = 'NULL' or ReceiveDate = '' or ISDate(ReceiveDate)=0)
----OR (ReceiveDate_normal is null or ReceiveDate_normal = 'NULL' or ReceiveDate_normal = '' or ISDate(ReceiveDate_normal)=0)
--OR (ApproveDate is null or ApproveDate = 'NULL' or ApproveDate = '' or ISDate(ApproveDate)=0)
--OR (Biomarker is null or Biomarker = 'NULL' or Biomarker = '' or len(Biomarker)=0)
--OR (PatientLastName is null or PatientLastName = 'NULL' or PatientLastName = '' or len(PatientLastName)=0)
--OR (PatientFirstName is null or PatientFirstName = 'NULL' or PatientFirstName = '' or len(PatientFirstName)=0)
--OR (MRN is null or MRN = 'NULL' or MRN = '' or len(MRN)=0)
--OR (AccessionNumber is null or AccessionNumber = 'NULL' or AccessionNumber = '' or len(AccessionNumber)=0)
--OR (RawResult is null or RawResult = 'NULL' or RawResult = '' or len(RawResult)=0))
--and a.Loaded_date=convert(varchar(10),cast(getdate() as date),112)




 TRUNCATE TABLE  MDW.[BR].[Err_Neogenomics];

INSERT INTO  MDW.[BR].[Err_Neogenomics] (
    ReferenceLab, InputFile, AccessionNumber, NTP_CaseNo, CollectionDate, OrderDate, ReceiveDate, ReportDate, ApproveDate,
    PatientFullName, PatientLastName, PatientFirstName, PatientMiddleName, MRN, DOB, Gender, Diagnosis, Lineage,
    PrimaryTumorSite, PanelName, TestName, BioMarker, RawResult, DNAAlteration, ProteinAlteration, ClinicalSignificance,
    ClinicalRelevance_Tier, Interpretation, VariantType, VariantDescription, ReadDepth, AlleleFrequency, VariantAllele,
    dbVAR_ID, Position, Exon, Transcript_ID, Protein_ID, Chromosome, ReferenceGenome, Methodology, Technology,
    SpecimenSite, SpecimenType, SpecimenID, OrderingPhysicianNPI, OrderingPhysicianFullName, OrderingPhysicianLastName,
    OrderingPhysicianFirstName, ReferringPhysicianNPI, ReferringPhysicianFullName, ReferringPhysicianFirstName,
    ReferringPhysicianLastName, LocationZip, LocationName, ISHThreshold, ISHCellsCounted, ISHAvgGeneCopyNumber,
    ISHPercentOfCell, ISHAvgControlCopyNumber, ISHAmplification, IHCIntensity, IHCPercent, IHCIntensityIC,
    IHCIntensityTC, IHCPercentTC, IHCTumorType, IHCTumorStained, IHC_TIL, IHC_h_Score, IHC_Threshold,
    RTPCRThreshold, BenefitDrugs, LackOfBenefitDrugs, AdditionalTestResult_1_Measure, AdditionalTestResult_1_Value,
    AdditionalTestResult_2_Measure, AdditionalTestResult_2_Value, AdditionalTestResult_3_Measure, AdditionalTestResult_3_Value,
    AdditionalTestResult_4_Measure, AdditionalTestResult_4_Value, ReportVersionType, ReportVersionTypeReason,
    UnknownSignificance_Biomarker, Path, Loaded_date, FileName, Exception_Code, Exception_Column, Exception_Description,
    created_date, Exception_Status, ResolvedDate
)
SELECT 
    d.ReferenceLab, d.InputFile, d.AccessionNumber, d.NTP_CaseNo, d.CollectionDate, d.OrderDate, d.ReceiveDate, d.ReportDate,
    d.ApproveDate, d.PatientFullName, d.PatientLastName, d.PatientFirstName, d.PatientMiddleName, d.MRN, d.DOB, d.Gender,
    d.Diagnosis, d.Lineage, d.PrimaryTumorSite, d.PanelName, d.TestName, d.BioMarker, d.RawResult, d.DNAAlteration,
    d.ProteinAlteration, d.ClinicalSignificance, d.ClinicalRelevance_Tier, d.Interpretation, d.VariantType, d.VariantDescription,
    d.ReadDepth, d.AlleleFrequency, d.VariantAllele, d.dbVAR_ID, d.Position, d.Exon, d.Transcript_ID, d.Protein_ID,
    d.Chromosome, d.ReferenceGenome, d.Methodology, d.Technology, d.SpecimenSite, d.SpecimenType, d.SpecimenID,
    d.OrderingPhysicianNPI, d.OrderingPhysicianFullName, d.OrderingPhysicianLastName, d.OrderingPhysicianFirstName,
    d.ReferringPhysicianNPI, d.ReferringPhysicianFullName, d.ReferringPhysicianFirstName, d.ReferringPhysicianLastName,
    d.LocationZip, d.LocationName, d.ISHThreshold, d.ISHCellsCounted, d.ISHAvgGeneCopyNumber, d.ISHPercentOfCell,
    d.ISHAvgControlCopyNumber, d.ISHAmplification, d.IHCIntensity, d.IHCPercent, d.IHCIntensityIC, d.IHCIntensityTC,
    d.IHCPercentTC, d.IHCTumorType, d.IHCTumorStained, d.IHC_TIL, d.IHC_h_Score, d.IHC_Threshold, d.RTPCRThreshold,
    d.BenefitDrugs, d.LackOfBenefitDrugs, d.AdditionalTestResult_1_Measure, d.AdditionalTestResult_1_Value,
    d.AdditionalTestResult_2_Measure, d.AdditionalTestResult_2_Value, d.AdditionalTestResult_3_Measure, d.AdditionalTestResult_3_Value,
    d.AdditionalTestResult_4_Measure, d.AdditionalTestResult_4_Value, d.ReportVersionType, d.ReportVersionTypeReason,
    d.UnknownSignificance_Biomarker, d.Path, d.Loaded_date, d.FileName,
    v.Exception_Code, v.Exception_Column, v.Exception_Description, GETDATE(), '', ''

FROM [MDW].[BR].[NeoGenomics_CSV] d
CROSS APPLY (
    -- ReferenceLab: Not null, not empty
    SELECT 'MISSING_VALUE', 'ReferenceLab', 'ReferenceLab is missing or empty'
    WHERE d.ReferenceLab IS NULL OR TRIM(d.ReferenceLab) = ''

    ---- InputFile: Not null, not empty
    --UNION ALL
    --SELECT 'MISSING_VALUE', 'InputFile', 'InputFile is missing or empty'
    --WHERE d.InputFile IS NULL OR TRIM(d.InputFile) = ''

    -- AccessionNumber: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'AccessionNumber', 'AccessionNumber is missing or empty'
    WHERE d.AccessionNumber IS NULL OR TRIM(d.AccessionNumber) = ''

    ---- NTP_CaseNo: Not null, not empty
    --UNION ALL
    --SELECT 'MISSING_VALUE', 'NTP_CaseNo', 'NTP_CaseNo is missing or empty'
    --WHERE d.NTP_CaseNo IS NULL OR TRIM(d.NTP_CaseNo) = ''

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

    -- OrderDate: Not null, not in future
    UNION ALL
    SELECT 'INVALID_DATE', 'OrderDate', 
        CASE 
            WHEN d.OrderDate IS NULL THEN 'OrderDate is missing'
            WHEN TRY_CONVERT(DATE, d.OrderDate) IS NULL THEN 'OrderDate is not a valid date'
            ELSE 'OrderDate is in the future'
        END
    WHERE d.OrderDate IS NULL 
       OR TRY_CONVERT(DATE, d.OrderDate) IS NULL 
       OR TRY_CONVERT(DATE, d.OrderDate) > GETDATE()

    -- ReceiveDate: Not null, not in future
    UNION ALL
    SELECT 'INVALID_DATE', 'ReceiveDate', 
        CASE 
            WHEN d.ReceiveDate IS NULL THEN 'ReceiveDate is missing'
            WHEN TRY_CONVERT(DATE, d.ReceiveDate) IS NULL THEN 'ReceiveDate is not a valid date'
            ELSE 'ReceiveDate is in the future'
        END
    WHERE d.ReceiveDate IS NULL 
       OR TRY_CONVERT(DATE, d.ReceiveDate) IS NULL 
       OR TRY_CONVERT(DATE, d.ReceiveDate) > GETDATE()

    -- ReportDate: Not null, not in future
    UNION ALL
    SELECT 'INVALID_DATE', 'ReportDate', 
        CASE 
            WHEN d.ReportDate IS NULL THEN 'ReportDate is missing'
            WHEN TRY_CONVERT(DATE, d.ReportDate) IS NULL THEN 'ReportDate is not a valid date'
            ELSE 'ReportDate is in the future'
        END
    WHERE d.ReportDate IS NULL 
       OR TRY_CONVERT(DATE, d.ReportDate) IS NULL 
       OR TRY_CONVERT(DATE, d.ReportDate) > GETDATE()

    -- ApproveDate: Not null, not in future
    UNION ALL
    SELECT 'INVALID_DATE', 'ApproveDate', 
        CASE 
            WHEN d.ApproveDate IS NULL THEN 'ApproveDate is missing'
            WHEN TRY_CONVERT(DATE, d.ApproveDate) IS NULL THEN 'ApproveDate is not a valid date'
            ELSE 'ApproveDate is in the future'
        END
    WHERE d.ApproveDate IS NULL 
       OR TRY_CONVERT(DATE, d.ApproveDate) IS NULL 
       OR TRY_CONVERT(DATE, d.ApproveDate) > GETDATE()

    -- PatientFullName: Not null, not empty, contains letters
    UNION ALL
    SELECT 'MISSING_VALUE', 'PatientFullName', 'PatientFullName is missing, empty, or invalid'
    WHERE d.PatientFullName IS NULL OR TRIM(d.PatientFullName) = '' OR d.PatientFullName NOT LIKE '%[A-Z]%'

    -- PatientLastName: Not null, not empty, contains letters
    UNION ALL
    SELECT 'MISSING_VALUE', 'PatientLastName', 'PatientLastName is missing, empty, or invalid'
    WHERE d.PatientLastName IS NULL OR TRIM(d.PatientLastName) = '' OR d.PatientLastName NOT LIKE '%[A-Z]%'

    -- PatientFirstName: Not null, not empty, contains letters
    UNION ALL
    SELECT 'MISSING_VALUE', 'PatientFirstName', 'PatientFirstName is missing, empty, or invalid'
    WHERE d.PatientFirstName IS NULL OR TRIM(d.PatientFirstName) = '' OR d.PatientFirstName NOT LIKE '%[A-Z]%'

    -- PatientMiddleName: Can be null or empty, but if present, must contain letters
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'PatientMiddleName', 'PatientMiddleName is invalid'
    --WHERE d.PatientMiddleName IS NOT NULL AND TRIM(d.PatientMiddleName) != '' AND d.PatientMiddleName NOT LIKE '%[A-Z]%'

    -- MRN: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'MRN', 'MRN is missing or empty'
    WHERE d.MRN IS NULL OR TRIM(d.MRN) = ''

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

    -- Gender: 'Male' or 'Female'
    UNION ALL
    SELECT 'INVALID_VALUE', 'Gender', 'Gender must be Male or Female'
    WHERE d.Gender NOT IN ('Male', 'Female','M','F') OR d.Gender IS NULL

    -- Diagnosis: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'Diagnosis', 'Diagnosis is missing or empty'
    WHERE d.Diagnosis IS NULL OR TRIM(d.Diagnosis) = ''

    -- Lineage: Can be null or empty
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'Lineage', 'Lineage is invalid'
    --WHERE d.Lineage IS NOT NULL AND TRIM(d.Lineage) = ''

    ---- PrimaryTumorSite: Not null, not empty
    --UNION ALL
    --SELECT 'MISSING_VALUE', 'PrimaryTumorSite', 'PrimaryTumorSite is missing or empty'
    --WHERE d.PrimaryTumorSite IS NULL OR TRIM(d.PrimaryTumorSite) = ''

    ---- PanelName: Not null, not empty
    --UNION ALL
    --SELECT 'MISSING_VALUE', 'PanelName', 'PanelName is missing or empty'
    --WHERE d.PanelName IS NULL OR TRIM(d.PanelName) = ''

    -- TestName: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'TestName', 'TestName is missing or empty'
    WHERE d.TestName IS NULL OR TRIM(d.TestName) = ''

    -- BioMarker: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'BioMarker', 'BioMarker is missing or empty'
    WHERE d.BioMarker IS NULL OR TRIM(d.BioMarker) = ''

    -- RawResult: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'RawResult', 'RawResult is missing or empty'
    WHERE d.RawResult IS NULL OR TRIM(d.RawResult) = ''

    -- DNAAlteration: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'DNAAlteration', 'DNAAlteration is invalid'
    --WHERE d.DNAAlteration IS NOT NULL AND TRIM(d.DNAAlteration) = ''

    -- ProteinAlteration: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'ProteinAlteration', 'ProteinAlteration is invalid'
    --WHERE d.ProteinAlteration IS NOT NULL AND TRIM(d.ProteinAlteration) = ''

    -- ClinicalSignificance: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'ClinicalSignificance', 'ClinicalSignificance is invalid'
    --WHERE d.ClinicalSignificance IS NOT NULL AND TRIM(d.ClinicalSignificance) = ''

    -- ClinicalRelevance_Tier: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'ClinicalRelevance_Tier', 'ClinicalRelevance_Tier is invalid'
    --WHERE d.ClinicalRelevance_Tier IS NOT NULL AND TRIM(d.ClinicalRelevance_Tier) = ''

    -- Interpretation: Not null, not empty
    --UNION ALL
    --SELECT 'MISSING_VALUE', 'Interpretation', 'Interpretation is missing or empty'
    --WHERE d.Interpretation IS NULL OR TRIM(d.Interpretation) = ''

    -- VariantType: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'VariantType', 'VariantType is invalid'
    --WHERE d.VariantType IS NOT NULL AND TRIM(d.VariantType) = ''

    -- VariantDescription: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'VariantDescription', 'VariantDescription is invalid'
    --WHERE d.VariantDescription IS NOT NULL AND TRIM(d.VariantDescription) = ''

    -- ReadDepth: Must be positive integer if not null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'ReadDepth', 'ReadDepth must be a positive integer'
    --WHERE d.ReadDepth IS NOT NULL AND (TRY_CONVERT(INT, d.ReadDepth) IS NULL OR TRY_CONVERT(INT, d.ReadDepth) <= 0)

    -- AlleleFrequency: Must be between 0 and 1 if not null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'AlleleFrequency', 'AlleleFrequency must be between 0 and 1'
    --WHERE d.AlleleFrequency IS NOT NULL AND (TRY_CONVERT(FLOAT, d.AlleleFrequency) IS NULL OR TRY_CONVERT(FLOAT, d.AlleleFrequency) < 0 OR TRY_CONVERT(FLOAT, d.AlleleFrequency) > 1)

    -- VariantAllele: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'VariantAllele', 'VariantAllele is invalid'
    --WHERE d.VariantAllele IS NOT NULL AND TRIM(d.VariantAllele) = ''

    -- dbVAR_ID: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'dbVAR_ID', 'dbVAR_ID is invalid'
    --WHERE d.dbVAR_ID IS NOT NULL AND TRIM(d.dbVAR_ID) = ''

    -- Position: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'Position', 'Position is invalid'
    --WHERE d.Position IS NOT NULL AND (TRY_CONVERT(INT, d.Position) IS NULL OR TRY_CONVERT(INT, d.Position) <= 0)

    -- Exon: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'Exon', 'Exon is invalid'
    --WHERE d.Exon IS NOT NULL AND TRIM(d.Exon) = ''

    -- Transcript_ID: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'Transcript_ID', 'Transcript_ID is invalid'
    --WHERE d.Transcript_ID IS NOT NULL AND TRIM(d.Transcript_ID) = ''

    -- Protein_ID: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'Protein_ID', 'Protein_ID is invalid'
    --WHERE d.Protein_ID IS NOT NULL AND TRIM(d.Protein_ID) = ''

    -- Chromosome: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'Chromosome', 'Chromosome is invalid'
    --WHERE d.Chromosome IS NOT NULL AND TRIM(d.Chromosome) = ''

    -- ReferenceGenome: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'ReferenceGenome', 'ReferenceGenome is invalid'
    --WHERE d.ReferenceGenome IS NOT NULL AND TRIM(d.ReferenceGenome) = ''

    -- Methodology: Not null, not empty
    --UNION ALL
    --SELECT 'MISSING_VALUE', 'Methodology', 'Methodology is missing or empty'
    --WHERE d.Methodology IS NULL OR TRIM(d.Methodology) = ''

    -- Technology: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'Technology', 'Technology is missing or empty'
    WHERE d.Technology IS NULL OR TRIM(d.Technology) = ''

    -- SpecimenSite: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'SpecimenSite', 'SpecimenSite is missing or empty'
    WHERE d.SpecimenSite IS NULL OR TRIM(d.SpecimenSite) = ''

    -- SpecimenType: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'SpecimenType', 'SpecimenType is missing or empty'
    WHERE d.SpecimenType IS NULL OR TRIM(d.SpecimenType) = ''

    -- SpecimenID: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'SpecimenID', 'SpecimenID is missing or empty'
    WHERE d.SpecimenID IS NULL OR TRIM(d.SpecimenID) = ''

    -- OrderingPhysicianNPI: Not null, numeric
    UNION ALL
    SELECT 'INVALID_VALUE', 'OrderingPhysicianNPI', 
        CASE 
            WHEN d.OrderingPhysicianNPI IS NULL THEN 'OrderingPhysicianNPI is missing'
            ELSE 'OrderingPhysicianNPI is not numeric'
        END
    WHERE d.OrderingPhysicianNPI IS NULL OR d.OrderingPhysicianNPI NOT LIKE '[0-9]%'

    -- OrderingPhysicianFullName: Not null, not empty, contains letters
    UNION ALL
    SELECT 'MISSING_VALUE', 'OrderingPhysicianFullName', 'OrderingPhysicianFullName is missing, empty, or invalid'
    WHERE d.OrderingPhysicianFullName IS NULL OR TRIM(d.OrderingPhysicianFullName) = '' OR d.OrderingPhysicianFullName NOT LIKE '%[A-Z]%'

    -- OrderingPhysicianLastName: Not null, not empty, contains letters
    UNION ALL
    SELECT 'MISSING_VALUE', 'OrderingPhysicianLastName', 'OrderingPhysicianLastName is missing, empty, or invalid'
    WHERE d.OrderingPhysicianLastName IS NULL OR TRIM(d.OrderingPhysicianLastName) = '' OR d.OrderingPhysicianLastName NOT LIKE '%[A-Z]%'

    -- OrderingPhysicianFirstName: Not null, not empty, contains letters
    UNION ALL
    SELECT 'MISSING_VALUE', 'OrderingPhysicianFirstName', 'OrderingPhysicianFirstName is missing, empty, or invalid'
    WHERE d.OrderingPhysicianFirstName IS NULL OR TRIM(d.OrderingPhysicianFirstName) = '' OR d.OrderingPhysicianFirstName NOT LIKE '%[A-Z]%'

    ---- ReferringPhysicianNPI: Not null, numeric
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'ReferringPhysicianNPI', 
    --    CASE 
    --        WHEN d.ReferringPhysicianNPI IS NULL THEN 'ReferringPhysicianNPI is missing'
    --        ELSE 'ReferringPhysicianNPI is not numeric'
    --    END
    --WHERE d.ReferringPhysicianNPI IS NULL OR d.ReferringPhysicianNPI NOT LIKE '[0-9]%'

    ---- ReferringPhysicianFullName: Not null, not empty, contains letters
    --UNION ALL
    --SELECT 'MISSING_VALUE', 'ReferringPhysicianFullName', 'ReferringPhysicianFullName is missing, empty, or invalid'
    --WHERE d.ReferringPhysicianFullName IS NULL OR TRIM(d.ReferringPhysicianFullName) = '' OR d.ReferringPhysicianFullName NOT LIKE '%[A-Z]%'

    ---- ReferringPhysicianFirstName: Not null, not empty, contains letters
    --UNION ALL
    --SELECT 'MISSING_VALUE', 'ReferringPhysicianFirstName', 'ReferringPhysicianFirstName is missing, empty, or invalid'
    --WHERE d.ReferringPhysicianFirstName IS NULL OR TRIM(d.ReferringPhysicianFirstName) = '' OR d.ReferringPhysicianFirstName NOT LIKE '%[A-Z]%'

    ---- ReferringPhysicianLastName: Not null, not empty, contains letters
    --UNION ALL
    --SELECT 'MISSING_VALUE', 'ReferringPhysicianLastName', 'ReferringPhysicianLastName is missing, empty, or invalid'
    --WHERE d.ReferringPhysicianLastName IS NULL OR TRIM(d.ReferringPhysicianLastName) = '' OR d.ReferringPhysicianLastName NOT LIKE '%[A-Z]%'

    -- LocationZip: Not null, valid US ZIP code format (5 digits or 9 digits with hyphen)
    UNION ALL
    SELECT 'INVALID_VALUE', 'LocationZip', 'LocationZip is missing or invalid'
    WHERE d.LocationZip IS NULL 

    -- LocationName: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'LocationName', 'LocationName is missing or empty'
    WHERE d.LocationName IS NULL OR TRIM(d.LocationName) = ''

    -- ISHThreshold: Must be non-negative if not null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'ISHThreshold', 'ISHThreshold must be non-negative'
    --WHERE d.ISHThreshold IS NOT NULL AND (TRY_CONVERT(FLOAT, d.ISHThreshold) IS NULL OR TRY_CONVERT(FLOAT, d.ISHThreshold) < 0)

    -- ISHCellsCounted: Must be positive integer if not null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'ISHCellsCounted', 'ISHCellsCounted must be a positive integer'
    --WHERE d.ISHCellsCounted IS NOT NULL AND (TRY_CONVERT(INT, d.ISHCellsCounted) IS NULL OR TRY_CONVERT(INT, d.ISHCellsCounted) <= 0)

    -- ISHAvgGeneCopyNumber: Must be non-negative if not null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'ISHAvgGeneCopyNumber', 'ISHAvgGeneCopyNumber must be non-negative'
    --WHERE d.ISHAvgGeneCopyNumber IS NOT NULL AND (TRY_CONVERT(FLOAT, d.ISHAvgGeneCopyNumber) IS NULL OR TRY_CONVERT(FLOAT, d.ISHAvgGeneCopyNumber) < 0)

    -- ISHPercentOfCell: Must be between 0 and 100 if not null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'ISHPercentOfCell', 'ISHPercentOfCell must be between 0 and 100'
    --WHERE d.ISHPercentOfCell IS NOT NULL AND (TRY_CONVERT(FLOAT, d.ISHPercentOfCell) IS NULL OR TRY_CONVERT(FLOAT, d.ISHPercentOfCell) < 0 OR TRY_CONVERT(FLOAT, d.ISHPercentOfCell) > 100)

    -- ISHAvgControlCopyNumber: Must be non-negative if not null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'ISHAvgControlCopyNumber', 'ISHAvgControlCopyNumber must be non-negative'
    --WHERE d.ISHAvgControlCopyNumber IS NOT NULL AND (TRY_CONVERT(FLOAT, d.ISHAvgControlCopyNumber) IS NULL OR TRY_CONVERT(FLOAT, d.ISHAvgControlCopyNumber) < 0)

    -- ISHAmplification: Must be 'true' or 'false' if not null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'ISHAmplification', 'ISHAmplification must be true or false'
    --WHERE d.ISHAmplification IS NOT NULL AND d.ISHAmplification NOT IN ('true', 'false')

    -- IHCIntensity: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'IHCIntensity', 'IHCIntensity is invalid'
    --WHERE d.IHCIntensity IS NOT NULL AND TRIM(d.IHCIntensity) = ''

    -- IHCPercent: Must be between 0 and 100 if not null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'IHCPercent', 'IHCPercent must be between 0 and 100'
    --WHERE d.IHCPercent IS NOT NULL AND (TRY_CONVERT(FLOAT, d.IHCPercent) IS NULL OR TRY_CONVERT(FLOAT, d.IHCPercent) < 0 OR TRY_CONVERT(FLOAT, d.IHCPercent) > 100)

    -- IHCIntensityIC: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'IHCIntensityIC', 'IHCIntensityIC is invalid'
    --WHERE d.IHCIntensityIC IS NOT NULL AND TRIM(d.IHCIntensityIC) = ''

    -- IHCIntensityTC: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'IHCIntensityTC', 'IHCIntensityTC is invalid'
    --WHERE d.IHCIntensityTC IS NOT NULL AND TRIM(d.IHCIntensityTC) = ''

    -- IHCPercentTC: Must be between 0 and 100 if not null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'IHCPercentTC', 'IHCPercentTC must be between 0 and 100'
    --WHERE d.IHCPercentTC IS NOT NULL AND (TRY_CONVERT(FLOAT, d.IHCPercentTC) IS NULL OR TRY_CONVERT(FLOAT, d.IHCPercentTC) < 0 OR TRY_CONVERT(FLOAT, d.IHCPercentTC) > 100)

    -- IHCTumorType: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'IHCTumorType', 'IHCTumorType is invalid'
    --WHERE d.IHCTumorType IS NOT NULL AND TRIM(d.IHCTumorType) = ''

    -- IHCTumorStained: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'IHCTumorStained', 'IHCTumorStained is invalid'
    --WHERE d.IHCTumorStained IS NOT NULL AND TRIM(d.IHCTumorStained) = ''

    -- IHC_TIL: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'IHC_TIL', 'IHC_TIL is invalid'
    --WHERE d.IHC_TIL IS NOT NULL AND TRIM(d.IHC_TIL) = ''

    -- IHC_h_Score: Must be non-negative if not null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'IHC_h_Score', 'IHC_h_Score must be non-negative'
    --WHERE d.IHC_h_Score IS NOT NULL AND (TRY_CONVERT(FLOAT, d.IHC_h_Score) IS NULL OR TRY_CONVERT(FLOAT, d.IHC_h_Score) < 0)

    -- IHC_Threshold: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'IHC_Threshold', 'IHC_Threshold is invalid'
    --WHERE d.IHC_Threshold IS NOT NULL AND TRIM(d.IHC_Threshold) = ''

    -- RTPCRThreshold: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'RTPCRThreshold', 'RTPCRThreshold is invalid'
    --WHERE d.RTPCRThreshold IS NOT NULL AND TRIM(d.RTPCRThreshold) = ''

    -- BenefitDrugs: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'BenefitDrugs', 'BenefitDrugs is invalid'
    --WHERE d.BenefitDrugs IS NOT NULL AND TRIM(d.BenefitDrugs) = ''

    -- LackOfBenefitDrugs: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'LackOfBenefitDrugs', 'LackOfBenefitDrugs is invalid'
    --WHERE d.LackOfBenefitDrugs IS NOT NULL AND TRIM(d.LackOfBenefitDrugs) = ''

    -- AdditionalTestResult_1_Measure: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'AdditionalTestResult_1_Measure', 'AdditionalTestResult_1_Measure is invalid'
    --WHERE d.AdditionalTestResult_1_Measure IS NOT NULL AND TRIM(d.AdditionalTestResult_1_Measure) = ''

    -- AdditionalTestResult_1_Value: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'AdditionalTestResult_1_Value', 'AdditionalTestResult_1_Value is invalid'
    --WHERE d.AdditionalTestResult_1_Value IS NOT NULL AND TRIM(d.AdditionalTestResult_1_Value) = ''

    -- AdditionalTestResult_2_Measure: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'AdditionalTestResult_2_Measure', 'AdditionalTestResult_2_Measure is invalid'
    --WHERE d.AdditionalTestResult_2_Measure IS NOT NULL AND TRIM(d.AdditionalTestResult_2_Measure) = ''

    -- AdditionalTestResult_2_Value: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'AdditionalTestResult_2_Value', 'AdditionalTestResult_2_Value is invalid'
    --WHERE d.AdditionalTestResult_2_Value IS NOT NULL AND TRIM(d.AdditionalTestResult_2_Value) = ''

    -- AdditionalTestResult_3_Measure: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'AdditionalTestResult_3_Measure', 'AdditionalTestResult_3_Measure is invalid'
    --WHERE d.AdditionalTestResult_3_Measure IS NOT NULL AND TRIM(d.AdditionalTestResult_3_Measure) = ''

    -- AdditionalTestResult_3_Value: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'AdditionalTestResult_3_Value', 'AdditionalTestResult_3_Value is invalid'
    --WHERE d.AdditionalTestResult_3_Value IS NOT NULL AND TRIM(d.AdditionalTestResult_3_Value) = ''

    -- AdditionalTestResult_4_Measure: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'AdditionalTestResult_4_Measure', 'AdditionalTestResult_4_Measure is invalid'
    --WHERE d.AdditionalTestResult_4_Measure IS NOT NULL AND TRIM(d.AdditionalTestResult_4_Measure) = ''

    -- AdditionalTestResult_4_Value: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'AdditionalTestResult_4_Value', 'AdditionalTestResult_4_Value is invalid'
    --WHERE d.AdditionalTestResult_4_Value IS NOT NULL AND TRIM(d.AdditionalTestResult_4_Value) = ''

    -- ReportVersionType: Not null, not empty
    --UNION ALL
    --SELECT 'MISSING_VALUE', 'ReportVersionType', 'ReportVersionType is missing or empty'
    --WHERE d.ReportVersionType IS NULL OR TRIM(d.ReportVersionType) = ''

    -- ReportVersionTypeReason: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'ReportVersionTypeReason', 'ReportVersionTypeReason is invalid'
    --WHERE d.ReportVersionTypeReason IS NOT NULL AND TRIM(d.ReportVersionTypeReason) = ''

    -- UnknownSignificance_Biomarker: Can be null
    --UNION ALL
    --SELECT 'INVALID_VALUE', 'UnknownSignificance_Biomarker', 'UnknownSignificance_Biomarker is invalid'
    --WHERE d.UnknownSignificance_Biomarker IS NOT NULL AND TRIM(d.UnknownSignificance_Biomarker) = ''

    -- Path: Not null, not empty
    UNION ALL
    SELECT 'MISSING_VALUE', 'Path', 'Path is missing or empty'
    WHERE d.Path IS NULL OR TRIM(d.Path) = ''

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

    -- Logical Check: ReceiveDate >= CollectionDate
    --UNION ALL
    --SELECT 'LOGICAL_ERROR', 'ReceiveDate', 'ReceiveDate is earlier than CollectionDate'
    --WHERE TRY_CONVERT(DATE, d.ReceiveDate) < TRY_CONVERT(DATE, d.CollectionDate)

    -- Logical Check: ReportDate >= ReceiveDate
    --UNION ALL
    --SELECT 'LOGICAL_ERROR', 'ReportDate', 'ReportDate is earlier than ReceiveDate'
    --WHERE TRY_CONVERT(DATE, d.ReportDate) < TRY_CONVERT(DATE, d.ReceiveDate)

    -- Logical Check: ApproveDate >= ReportDate
    --UNION ALL
    --SELECT 'LOGICAL_ERROR', 'ApproveDate', 'ApproveDate is earlier than ReportDate'
    --WHERE TRY_CONVERT(DATE, d.ApproveDate) < TRY_CONVERT(DATE, d.ReportDate)

    -- Logical Check: OrderingPhysicianNPI matches ReferringPhysicianNPI if names match
    --UNION ALL
    --SELECT 'LOGICAL_ERROR', 'OrderingPhysicianNPI', 'OrderingPhysicianNPI and ReferringPhysicianNPI do not match when names are identical'
    --WHERE d.OrderingPhysicianFullName = d.ReferringPhysicianFullName AND d.OrderingPhysicianNPI != d.ReferringPhysicianNPI


) v(Exception_Code, Exception_Column, Exception_Description)
WHERE v.Exception_Code IS NOT NULL;

insert into MDW.[BR].[Err_Neogenomics] (Exception_Code, Exception_Column, Exception_Description, created_date)
SELECT concat(concat(b.column_name,'-'),b.delimiter_type),b.filename,'New Column/New Delimeter', getdate()
  FROM [_ETL_Logs].[dbo].[MDW_Neogenomics_File_Structure_Master]a
  right join [_ETL_Logs].[dbo].[MDW_Neogenomics_File_Structure_Transaction]b
  on a.column_name=b.column_name and a.delimiter_type=b.delimiter_type
  where a.column_name is null




