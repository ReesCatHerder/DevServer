CREATE TABLE [BR].[zztempus_rd_specimens] (
    [idParent]                 UNIQUEIDENTIFIER NOT NULL,
    [idSelf]                   UNIQUEIDENTIFIER NOT NULL,
    [tempusSampleId]           VARCHAR (800)    DEFAULT (NULL) NULL,
    [collectionDate]           VARCHAR (800)    DEFAULT (NULL) NULL,
    [collectionDate_converted] DATE             DEFAULT (NULL) NULL,
    [receiptDate]              VARCHAR (800)    DEFAULT (NULL) NULL,
    [receiptDate_converted]    DATE             DEFAULT (NULL) NULL,
    [sampleSite]               VARCHAR (800)    DEFAULT (NULL) NULL,
    [sampleType]               VARCHAR (800)    DEFAULT (NULL) NULL,
    [notes]                    VARCHAR (800)    DEFAULT (NULL) NULL,
    [sampleCategory]           VARCHAR (800)    DEFAULT (NULL) NULL,
    [contentsReceivedLabel]    VARCHAR (800)    DEFAULT (NULL) NULL,
    [typeConversionComplete]   INT              DEFAULT ((0)) NOT NULL,
    PRIMARY KEY CLUSTERED ([idSelf] ASC),
    CHECK ([typeConversionComplete]=(1) OR [typeConversionComplete]=(0)),
    FOREIGN KEY ([idParent]) REFERENCES [BR].[zztempus_fileImport] ([fileImportId])
);


GO
CREATE NONCLUSTERED INDEX [index_idParent]
    ON [BR].[zztempus_rd_specimens]([idParent] ASC);


GO
CREATE NONCLUSTERED INDEX [index_idSelf]
    ON [BR].[zztempus_rd_specimens]([idSelf] ASC);


GO
CREATE NONCLUSTERED INDEX [index_typeConversionComplete]
    ON [BR].[zztempus_rd_specimens]([typeConversionComplete] ASC);

