CREATE TABLE [BR].[zztempus_rd_results_fusionVariants] (
    [idParent]               UNIQUEIDENTIFIER NOT NULL,
    [idSelf]                 UNIQUEIDENTIFIER NOT NULL,
    [fusionType]             VARCHAR (800)    DEFAULT (NULL) NULL,
    [gene5]                  VARCHAR (800)    DEFAULT (NULL) NULL,
    [gene5Display]           VARCHAR (800)    DEFAULT (NULL) NULL,
    [gene5hgncId]            VARCHAR (800)    DEFAULT (NULL) NULL,
    [gene5entrezId]          VARCHAR (800)    DEFAULT (NULL) NULL,
    [gene3]                  VARCHAR (800)    DEFAULT (NULL) NULL,
    [gene3Display]           VARCHAR (800)    DEFAULT (NULL) NULL,
    [gene3hgncId]            VARCHAR (800)    DEFAULT (NULL) NULL,
    [gene3entrezId]          VARCHAR (800)    DEFAULT (NULL) NULL,
    [variantDescription]     VARCHAR (800)    DEFAULT (NULL) NULL,
    [structuralVariant]      VARCHAR (800)    DEFAULT (NULL) NULL,
    [geneDescription]        VARCHAR (800)    DEFAULT (NULL) NULL,
    [typeConversionComplete] INT              DEFAULT ((0)) NOT NULL,
    PRIMARY KEY CLUSTERED ([idSelf] ASC),
    CHECK ([typeConversionComplete]=(1) OR [typeConversionComplete]=(0)),
    FOREIGN KEY ([idParent]) REFERENCES [BR].[zztempus_rd_results] ([idSelf])
);


GO
CREATE NONCLUSTERED INDEX [index_idParent]
    ON [BR].[zztempus_rd_results_fusionVariants]([idParent] ASC);


GO
CREATE NONCLUSTERED INDEX [index_idSelf]
    ON [BR].[zztempus_rd_results_fusionVariants]([idSelf] ASC);


GO
CREATE NONCLUSTERED INDEX [index_typeConversionComplete]
    ON [BR].[zztempus_rd_results_fusionVariants]([typeConversionComplete] ASC);

