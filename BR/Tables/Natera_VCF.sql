CREATE TABLE [BR].[Natera_VCF] (
    [CHROM]      VARCHAR (MAX)  NULL,
    [POS]        VARCHAR (MAX)  NULL,
    [ID]         VARCHAR (MAX)  NULL,
    [REF]        VARCHAR (MAX)  NULL,
    [ALT]        VARCHAR (MAX)  NULL,
    [QUAL]       VARCHAR (MAX)  NULL,
    [FILTER]     VARCHAR (MAX)  NULL,
    [INFO]       NVARCHAR (MAX) NULL,
    [FORMAT]     VARCHAR (MAX)  NULL,
    [TUMOR]      VARCHAR (MAX)  NULL,
    [NORMAL]     VARCHAR (MAX)  NULL,
    [filename]   VARCHAR (MAX)  NULL,
    [foldername] VARCHAR (MAX)  NULL,
    [filepath]   VARCHAR (MAX)  NULL,
    [load_date]  DATETIME       NULL,
    [NAD]        NVARCHAR (MAX) NULL,
    [MD]         NVARCHAR (MAX) NULL,
    [NDP]        NVARCHAR (MAX) NULL,
    [AD]         NVARCHAR (MAX) NULL,
    [DP]         NVARCHAR (MAX) NULL
);

