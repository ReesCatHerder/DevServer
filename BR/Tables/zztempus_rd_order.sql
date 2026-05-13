CREATE TABLE [BR].[zztempus_rd_order] (
    [idParent]               UNIQUEIDENTIFIER NOT NULL,
    [idSelf]                 UNIQUEIDENTIFIER NOT NULL,
    [institution]            VARCHAR (800)    DEFAULT (NULL) NULL,
    [physician]              VARCHAR (800)    DEFAULT (NULL) NULL,
    [tempusOrder_id]         VARCHAR (800)    DEFAULT (NULL) NULL,
    [accessionId]            VARCHAR (800)    DEFAULT (NULL) NULL,
    [tempusOrderId]          VARCHAR (800)    DEFAULT (NULL) NULL,
    [typeConversionComplete] INT              DEFAULT ((0)) NOT NULL,
    PRIMARY KEY CLUSTERED ([idSelf] ASC),
    CHECK ([typeConversionComplete]=(1) OR [typeConversionComplete]=(0)),
    FOREIGN KEY ([idParent]) REFERENCES [BR].[zztempus_fileImport] ([fileImportId])
);


GO
CREATE NONCLUSTERED INDEX [index_idParent]
    ON [BR].[zztempus_rd_order]([idParent] ASC);


GO
CREATE NONCLUSTERED INDEX [index_idSelf]
    ON [BR].[zztempus_rd_order]([idSelf] ASC);


GO
CREATE NONCLUSTERED INDEX [index_typeConversionComplete]
    ON [BR].[zztempus_rd_order]([typeConversionComplete] ASC);

