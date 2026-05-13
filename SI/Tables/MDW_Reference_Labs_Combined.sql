CREATE TABLE [SI].[MDW_Reference_Labs_Combined] (
    [ReferenceLab]         VARCHAR (8000) NULL,
    [AccessionNumber]      VARCHAR (8000) NULL,
    [OrderDate]            DATE           NULL,
    [ReportDate]           DATE           NULL,
    [MRN]                  VARCHAR (8000) NULL,
    [Biomarker]            VARCHAR (8000) NULL,
    [RawResult]            VARCHAR (8000) NULL,
    [DNAAlteration]        VARCHAR (8000) NULL,
    [ProteinAlteration]    VARCHAR (8000) NULL,
    [ClinicalSignificance] VARCHAR (8000) NULL,
    [VariantType]          VARCHAR (8000) NULL,
    [VariantDescription]   VARCHAR (8000) NULL,
    [Methodology]          VARCHAR (8000) NULL,
    [Technology]           VARCHAR (8000) NULL,
    [PatientKey]           VARCHAR (MAX)  NULL,
    [Staging_file_name]    VARCHAR (8000) NULL,
    [Staging_load_date]    DATETIME       NULL
);

