CREATE TABLE [BR].[Tempus_somaticPotentiallyActionableCopyNumberVariants_1_4_2] (
    [Filename]           VARCHAR (255)  NULL,
    [order_accessionId]  VARCHAR (1000) NULL,
    [variantType]        VARCHAR (1000) NULL,
    [gene]               VARCHAR (1000) NULL,
    [geneDescription]    VARCHAR (MAX)  NULL,
    [hgncId]             VARCHAR (50)   NULL,
    [entrezId]           VARCHAR (50)   NULL,
    [display]            VARCHAR (MAX)  NULL,
    [variantDescription] VARCHAR (MAX)  NULL,
    [therapy]            VARCHAR (255)  NULL,
    [drugClass]          VARCHAR (255)  NULL,
    [tissue]             VARCHAR (255)  NULL,
    [status]             VARCHAR (1000) NULL,
    [evidenceType]       VARCHAR (1000) NULL,
    [variant]            VARCHAR (MAX)  NULL,
    [association]        VARCHAR (MAX)  NULL,
    [isOnLabel]          VARCHAR (10)   NULL,
    [pubMedId]           VARCHAR (50)   NULL,
    [url]                VARCHAR (1000) NULL,
    [fdaApproved]        VARCHAR (10)   NULL
);

