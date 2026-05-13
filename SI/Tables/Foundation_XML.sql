CREATE TABLE [SI].[Foundation_XML] (
    [ReferenceID]         VARCHAR (25)    NULL,
    [TRF]                 VARCHAR (80)    NULL,
    [MRN]                 VARCHAR (80)    NULL,
    [PhysicianId]         VARCHAR (80)    NULL,
    [NPI]                 VARCHAR (80)    NULL,
    [SampleName]          VARCHAR (80)    NULL,
    [BlockId]             VARCHAR (80)    NULL,
    [TestType]            VARCHAR (80)    NULL,
    [ReceivedDate]        DATE            NULL,
    [Gender]              VARCHAR (15)    NULL,
    [FirstName]           VARCHAR (300)   NULL,
    [LastName]            VARCHAR (500)   NULL,
    [DOB]                 DATE            NULL,
    [OrderingMD]          VARCHAR (800)   NULL,
    [MedFacilID]          VARCHAR (10)    NULL,
    [MedicalFacilityName] VARCHAR (100)   NULL,
    [SpecimenSite]        VARCHAR (300)   NULL,
    [CollectionDate]      DATE            NULL,
    [Gene]                VARCHAR (150)   NULL,
    [VariantName]         VARCHAR (300)   NULL,
    [SubmittedDiagnosis]  VARCHAR (300)   NULL,
    [PathologyDiagnosis]  VARCHAR (500)   NULL,
    [ServerTime]          DATETIME        NULL,
    [IsVUS]               VARCHAR (15)    NULL,
    [FunctionalEffect]    VARCHAR (80)    NULL,
    [CdsEffect]           VARCHAR (1000)  NULL,
    [AlleleFraction]      VARCHAR (50)    NULL,
    [Depth]               NUMERIC (18)    NULL,
    [CopyNumber]          INT             NULL,
    [Status]              VARCHAR (20)    NULL,
    [Equivocal]           VARCHAR (10)    NULL,
    [NumberOfExons]       VARCHAR (10)    NULL,
    [Position]            VARCHAR (200)   NULL,
    [PercentReads]        NUMERIC (10, 6) NULL,
    [Transcript]          VARCHAR (1000)  NULL,
    [Strand]              VARCHAR (80)    NULL,
    [Interpretation]      VARCHAR (MAX)   NULL,
    [ClinicalTrialNote]   VARCHAR (MAX)   NULL,
    [Therapies]           VARCHAR (MAX)   NULL,
    [LoadDate]            DATE            NULL,
    [FilePath]            VARCHAR (500)   NULL,
    [ParsedByScript]      VARCHAR (80)    NULL,
    [FileName]            VARCHAR (500)   NULL
);


GO
CREATE NONCLUSTERED INDEX [IX_Foundation_XML_Gene]
    ON [SI].[Foundation_XML]([Gene] ASC)
    INCLUDE([TRF], [VariantName]);


GO
CREATE NONCLUSTERED INDEX [IX_Foundation_XML_LoadDate]
    ON [SI].[Foundation_XML]([LoadDate] ASC)
    INCLUDE([TRF], [Gene], [VariantName], [SpecimenSite], [NPI], [MedicalFacilityName]);


GO
CREATE NONCLUSTERED INDEX [IX_Foundation_XML_SpecimenSite]
    ON [SI].[Foundation_XML]([SpecimenSite] ASC)
    INCLUDE([BlockId]);

