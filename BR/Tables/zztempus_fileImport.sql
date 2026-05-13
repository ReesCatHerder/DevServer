CREATE TABLE [BR].[zztempus_fileImport] (
    [fileImportId]      UNIQUEIDENTIFIER NOT NULL,
    [refreshMetaId]     UNIQUEIDENTIFIER NOT NULL,
    [fileContentId]     UNIQUEIDENTIFIER NOT NULL,
    [fileImportTime]    DATETIME         NOT NULL,
    [fileImportAutoKey] INT              IDENTITY (1, 1) NOT NULL,
    PRIMARY KEY CLUSTERED ([fileImportId] ASC),
    FOREIGN KEY ([fileContentId]) REFERENCES [BR].[zztempus_fileContent] ([fileContentId]),
    FOREIGN KEY ([refreshMetaId]) REFERENCES [BR].[zztempus_refreshMeta] ([refreshMetaId])
);


GO
CREATE NONCLUSTERED INDEX [index_fileContentId]
    ON [BR].[zztempus_fileImport]([fileContentId] ASC);


GO
CREATE NONCLUSTERED INDEX [index_fileImportAutoKey]
    ON [BR].[zztempus_fileImport]([fileImportAutoKey] ASC);


GO
CREATE NONCLUSTERED INDEX [index_refreshMetaId]
    ON [BR].[zztempus_fileImport]([refreshMetaId] ASC);

