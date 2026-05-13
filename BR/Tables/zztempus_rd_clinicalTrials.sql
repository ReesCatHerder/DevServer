CREATE TABLE [BR].[zztempus_rd_clinicalTrials] (
    [idParent]               UNIQUEIDENTIFIER NOT NULL,
    [idSelf]                 UNIQUEIDENTIFIER NOT NULL,
    [nctID]                  VARCHAR (800)    DEFAULT (NULL) NULL,
    [title]                  VARCHAR (800)    DEFAULT (NULL) NULL,
    [phase]                  VARCHAR (800)    DEFAULT (NULL) NULL,
    [matches]                VARCHAR (800)    DEFAULT (NULL) NULL,
    [typeConversionComplete] INT              DEFAULT ((0)) NOT NULL,
    PRIMARY KEY CLUSTERED ([idSelf] ASC),
    CHECK ([typeConversionComplete]=(1) OR [typeConversionComplete]=(0)),
    FOREIGN KEY ([idParent]) REFERENCES [BR].[zztempus_fileImport] ([fileImportId])
);


GO
CREATE NONCLUSTERED INDEX [index_idParent]
    ON [BR].[zztempus_rd_clinicalTrials]([idParent] ASC);


GO
CREATE NONCLUSTERED INDEX [index_idSelf]
    ON [BR].[zztempus_rd_clinicalTrials]([idSelf] ASC);


GO
CREATE NONCLUSTERED INDEX [index_typeConversionComplete]
    ON [BR].[zztempus_rd_clinicalTrials]([typeConversionComplete] ASC);

