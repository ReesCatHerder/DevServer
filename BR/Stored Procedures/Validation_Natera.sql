/****** Script for SelectTopNRows command from SSMS  ******/
CREATE Proc [BR].[Validation_Natera]
as

TRUNCATE TABLE MDW.[BR].[err_Natera_Json];

INSERT INTO MDW.[BR].[err_Natera_Json] 
(
    recordId, reportableId, published, dateOfReport, dateOfCollection, dateOfReceipt, dateOfService,
    sampleBarcode, sentOn, documentId, overallResultCode, overallResultDisplayName, panels,
    testResults_panelName, testResults_resultCode, testResults_status,
    historicalMtmValues_date, historicalMtmValues_mtm, historicalMtmValues_resultCode,
    filename, filepath, foldername, load_date,
    Exception_Code, Exception_Column, Exception_Description,
    created_date, Exception_Status, ResolvedDate
)
SELECT
    d.recordId, d.reportableId, d.published, d.dateOfReport, d.dateOfCollection, d.dateOfReceipt, d.dateOfService,
    d.sampleBarcode, d.sentOn, d.documentId, d.overallResultCode, d.overallResultDisplayName, d.panels,
    d.testResults_panelName, d.testResults_resultCode, d.testResults_status,
    d.historicalMtmValues_date, d.historicalMtmValues_mtm, d.historicalMtmValues_resultCode,
    d.filename, d.filepath, d.foldername, d.load_date,
    v.Exception_Code, v.Exception_Column, v.Exception_Description,
    GETDATE(), '', '' 
FROM MDW.[BR].[Natera_JSON] d
CROSS APPLY (
    -- recordId: Not null, numeric
    SELECT 'INVALID_VALUE', 'recordId', 'recordId is missing or not numeric'
    WHERE d.recordId IS NULL OR d.recordId NOT LIKE '[0-9]%'

    UNION ALL
    -- reportableId: Not null, numeric
    SELECT 'INVALID_VALUE', 'reportableId', 'reportableId is missing or not numeric'
    WHERE d.reportableId IS NULL OR d.reportableId NOT LIKE '[0-9]%'

    UNION ALL
    -- dateOfReport: valid date, not in future
    SELECT 'INVALID_DATE', 'dateOfReport',
        CASE 
            WHEN d.dateOfReport IS NULL THEN 'dateOfReport is missing'
            --WHEN TRY_CONVERT(DATETIMEOFFSET, d.dateOfReport) IS NULL THEN 'dateOfReport is invalid'
            --ELSE 'dateOfReport is in the future'
        END
    WHERE d.dateOfReport IS NULL 
       --OR TRY_CONVERT(DATETIMEOFFSET, d.dateOfReport) IS NULL
       --OR TRY_CONVERT(DATETIMEOFFSET, d.dateOfReport) > SYSDATETIMEOFFSET()

    UNION ALL
    -- dateOfCollection: valid date, not in future
    SELECT 'INVALID_DATE', 'dateOfCollection',
        CASE 
            WHEN d.dateOfCollection IS NULL THEN 'dateOfCollection is missing'
            --WHEN TRY_CONVERT(DATETIMEOFFSET, d.dateOfCollection) IS NULL THEN 'dateOfCollection is invalid'
            --ELSE 'dateOfCollection is in the future'
        END
    WHERE d.dateOfCollection IS NULL
       --OR TRY_CONVERT(DATETIMEOFFSET, d.dateOfCollection) IS NULL
       --OR TRY_CONVERT(DATETIMEOFFSET, d.dateOfCollection) > SYSDATETIMEOFFSET()

    UNION ALL
    -- dateOfReceipt: valid date, not in future
    SELECT 'INVALID_DATE', 'dateOfReceipt',
        CASE 
            WHEN d.dateOfReceipt IS NULL THEN 'dateOfReceipt is missing'
            --WHEN TRY_CONVERT(DATETIMEOFFSET, d.dateOfReceipt) IS NULL THEN 'dateOfReceipt is invalid'
            --ELSE 'dateOfReceipt is in the future'
        END
    WHERE d.dateOfReceipt IS NULL
       --OR TRY_CONVERT(DATETIMEOFFSET, d.dateOfReceipt) IS NULL
       --OR TRY_CONVERT(DATETIMEOFFSET, d.dateOfReceipt) > SYSDATETIMEOFFSET()

    UNION ALL
    -- sampleBarcode: Not null, not empty
    SELECT 'MISSING_VALUE', 'sampleBarcode', 'sampleBarcode is missing or empty'
    WHERE d.sampleBarcode IS NULL OR TRIM(d.sampleBarcode) = ''

    UNION ALL
    -- overallResultCode: Not null, valid value (NEGATIVE / POSITIVE / INDETERMINATE)
    SELECT 'INVALID_VALUE', 'overallResultCode', 'overallResultCode is missing or invalid'
    WHERE d.overallResultCode IS NULL --OR d.overallResultCode NOT IN ('NEGATIVE','POSITIVE','INDETERMINATE')

    UNION ALL
    -- filename: Not null, not empty
    SELECT 'MISSING_VALUE', 'filename', 'filename is missing or empty'
    WHERE d.filename IS NULL OR TRIM(d.filename) = ''

    UNION ALL
    -- filepath: Not null, not empty
    SELECT 'MISSING_VALUE', 'filepath', 'filepath is missing or empty'
    WHERE d.filepath IS NULL OR TRIM(d.filepath) = ''

    UNION ALL
    -- load_date: valid datetime, not in future
    SELECT 'INVALID_DATE', 'load_date',
        CASE 
            WHEN d.load_date IS NULL THEN 'load_date is missing'
            WHEN TRY_CONVERT(DATETIME, d.load_date) IS NULL THEN 'load_date is invalid'
            ELSE 'load_date is in the future'
        END
    WHERE d.load_date IS NULL 
       OR TRY_CONVERT(DATETIME, d.load_date) IS NULL
       OR d.load_date > GETDATE()
) v(Exception_Code, Exception_Column, Exception_Description)
WHERE v.Exception_Code IS NOT NULL;




-------------------------------------------------------------------------
TRUNCATE TABLE MDW.[BR].[err_Natera_MAF];

INSERT INTO MDW.[BR].[err_Natera_MAF] 
(
    Hugo_Symbol, Entrez_Gene_Id, Center, NCBI_Build, Chromosome, Start_Position, End_Position, Strand,
    Variant_Classification, Variant_Type, Reference_Allele, Tumor_Seq_Allele1, Tumor_Seq_Allele2,
    dbSNP_RS, dbSNP_Val_Status, Tumor_Sample_Barcode, Matched_Norm_Sample_Barcode,
    filename, filepath, FolderName, load_date,
    Exception_Code, Exception_Column, Exception_Description,
    created_date, Exception_Status, ResolvedDate
)
SELECT
    d.Hugo_Symbol, d.Entrez_Gene_Id, d.Center, d.NCBI_Build, d.Chromosome, d.Start_Position, d.End_Position, d.Strand,
    d.Variant_Classification, d.Variant_Type, d.Reference_Allele, d.Tumor_Seq_Allele1, d.Tumor_Seq_Allele2,
    d.dbSNP_RS, d.dbSNP_Val_Status, d.Tumor_Sample_Barcode, d.Matched_Norm_Sample_Barcode,
    d.filename, d.filepath, d.FolderName, d.load_date,
    v.Exception_Code, v.Exception_Column, v.Exception_Description,
    GETDATE(), '', '' 
FROM MDW.[BR].[Natera_MAF] d
CROSS APPLY (
    -- Hugo_Symbol: Not null, letters
    SELECT 'MISSING_VALUE','Hugo_Symbol','Hugo_Symbol is missing or invalid'
    WHERE d.Hugo_Symbol IS NULL OR TRIM(d.Hugo_Symbol) = '' OR d.Hugo_Symbol NOT LIKE '%[A-Z]%'

    UNION ALL
    -- Entrez_Gene_Id: Not null, numeric
    SELECT 'INVALID_VALUE','Entrez_Gene_Id','Entrez_Gene_Id is missing or not numeric'
    WHERE d.Entrez_Gene_Id IS NULL OR d.Entrez_Gene_Id NOT LIKE '[0-9]%'

    UNION ALL
    -- Chromosome: Not null, must be chr1-22, chrX, chrY, chrM
    SELECT 'INVALID_VALUE','Chromosome','Chromosome is missing or invalid'
    WHERE d.Chromosome IS NULL OR d.Chromosome NOT IN (
        'chr1','chr2','chr3','chr4','chr5','chr6','chr7','chr8','chr9','chr10',
        'chr11','chr12','chr13','chr14','chr15','chr16','chr17','chr18','chr19','chr20','chr21','chr22','chrX','chrY','chrM'
    )

    UNION ALL
    -- Start_Position: numeric, positive
    SELECT 'INVALID_VALUE','Start_Position','Start_Position is missing or invalid'
    WHERE d.Start_Position IS NULL OR d.Start_Position <= 0

    UNION ALL
    -- End_Position: numeric, positive
    SELECT 'INVALID_VALUE','End_Position','End_Position is missing or invalid'
    WHERE d.End_Position IS NULL OR d.End_Position <= 0

    UNION ALL
    -- Strand: must be + or -
    SELECT 'INVALID_VALUE','Strand','Strand must be + or -'
    WHERE d.Strand NOT IN ('+','-') OR d.Strand IS NULL

    UNION ALL
    -- Variant_Classification: Not null
    SELECT 'MISSING_VALUE','Variant_Classification','Variant_Classification is missing'
    WHERE d.Variant_Classification IS NULL OR TRIM(d.Variant_Classification) = ''

    UNION ALL
    -- Tumor_Sample_Barcode: Not null
    SELECT 'MISSING_VALUE','Tumor_Sample_Barcode','Tumor_Sample_Barcode is missing or empty'
    WHERE d.Tumor_Sample_Barcode IS NULL OR TRIM(d.Tumor_Sample_Barcode) = ''

    UNION ALL
    -- filename: Not null
    SELECT 'MISSING_VALUE','filename','filename is missing or empty'
    WHERE d.filename IS NULL OR TRIM(d.filename) = ''

    UNION ALL
    -- filepath: Not null
    SELECT 'MISSING_VALUE','filepath','filepath is missing or empty'
    WHERE d.filepath IS NULL OR TRIM(d.filepath) = ''

    UNION ALL
    -- load_date: valid datetime, not future
    SELECT 'INVALID_DATE','load_date',
        CASE 
            WHEN d.load_date IS NULL THEN 'load_date is missing'
            WHEN TRY_CONVERT(DATETIME, d.load_date) IS NULL THEN 'load_date is invalid'
            ELSE 'load_date is in the future'
        END
    WHERE d.load_date IS NULL OR TRY_CONVERT(DATETIME, d.load_date) IS NULL OR d.load_date > GETDATE()

) v(Exception_Code, Exception_Column, Exception_Description)
WHERE v.Exception_Code IS NOT NULL;
