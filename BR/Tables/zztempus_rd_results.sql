CREATE TABLE [BR].[zztempus_rd_results] (
    [idParent]                                UNIQUEIDENTIFIER NOT NULL,
    [idSelf]                                  UNIQUEIDENTIFIER NOT NULL,
    [tumorMutationalBurden]                   VARCHAR (800)    DEFAULT (NULL) NULL,
    [tumorMutationalBurden_converted]         NUMERIC (12, 8)  DEFAULT (NULL) NULL,
    [tumorMutationBurdenPercentile]           VARCHAR (800)    DEFAULT (NULL) NULL,
    [tumorMutationBurdenPercentile_converted] INT              DEFAULT (NULL) NULL,
    [msiStatus]                               VARCHAR (800)    DEFAULT (NULL) NULL,
    [typeConversionComplete]                  INT              DEFAULT ((0)) NOT NULL,
    PRIMARY KEY CLUSTERED ([idSelf] ASC),
    CHECK ([typeConversionComplete]=(1) OR [typeConversionComplete]=(0)),
    FOREIGN KEY ([idParent]) REFERENCES [BR].[zztempus_fileImport] ([fileImportId])
);


GO
CREATE NONCLUSTERED INDEX [index_idParent]
    ON [BR].[zztempus_rd_results]([idParent] ASC);


GO
CREATE NONCLUSTERED INDEX [index_idSelf]
    ON [BR].[zztempus_rd_results]([idSelf] ASC);


GO
CREATE NONCLUSTERED INDEX [index_typeConversionComplete]
    ON [BR].[zztempus_rd_results]([typeConversionComplete] ASC);

