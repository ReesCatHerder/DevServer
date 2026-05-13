CREATE TABLE [BR].[Foundation_VCF] (
    [VariantID] INT             IDENTITY (1, 1) NOT NULL,
    [CHROM]     NVARCHAR (MAX)  NULL,
    [POS]       BIGINT          NULL,
    [VarID]     NVARCHAR (MAX)  NULL,
    [REF]       NVARCHAR (MAX)  NULL,
    [ALT]       NVARCHAR (MAX)  NULL,
    [QUAL]      NVARCHAR (MAX)  NULL,
    [FILTER]    NVARCHAR (MAX)  NULL,
    [INFO]      NVARCHAR (MAX)  NULL,
    [FilePath]  NVARCHAR (4000) NULL,
    [FileName]  NVARCHAR (4000) NULL,
    [LoadDate]  DATETIME        CONSTRAINT [DF_Foundation_VCF_LoadDate] DEFAULT (getdate()) NOT NULL
);

