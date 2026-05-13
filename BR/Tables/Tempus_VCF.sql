CREATE TABLE [BR].[Tempus_VCF] (
    [CHROM]     VARCHAR (MAX) NULL,
    [POS]       VARCHAR (MAX) NULL,
    [ID]        VARCHAR (MAX) NULL,
    [REF]       VARCHAR (MAX) NULL,
    [ALT]       VARCHAR (MAX) NULL,
    [QUAL]      VARCHAR (MAX) NULL,
    [FILTER]    VARCHAR (MAX) NULL,
    [INFO]      VARCHAR (MAX) NULL,
    [FORMAT]    VARCHAR (MAX) NULL,
    [TUMOR]     VARCHAR (MAX) NULL,
    [NORMAL]    VARCHAR (MAX) NULL,
    [filename]  VARCHAR (MAX) NULL,
    [filepath]  VARCHAR (MAX) NULL,
    [load_date] DATETIME      NULL
);


GO
CREATE NONCLUSTERED INDEX [NonClusteredIndex-20250530-033140]
    ON [BR].[Tempus_VCF]([load_date] ASC);

