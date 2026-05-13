CREATE TABLE [BR].[zzmedfusion_fileImport] (
    [fileImportId]      UNIQUEIDENTIFIER NOT NULL,
    [refreshMetaId]     UNIQUEIDENTIFIER NOT NULL,
    [fileContentId]     UNIQUEIDENTIFIER NOT NULL,
    [fileImportTime]    DATETIME         NOT NULL,
    [fileImportAutoKey] INT              IDENTITY (1, 1) NOT NULL,
    PRIMARY KEY CLUSTERED ([fileImportId] ASC)
);


GO
CREATE NONCLUSTERED INDEX [index_fileContentId]
    ON [BR].[zzmedfusion_fileImport]([fileContentId] ASC);


GO
CREATE NONCLUSTERED INDEX [index_fileImportAutoKey]
    ON [BR].[zzmedfusion_fileImport]([fileImportAutoKey] ASC);


GO
CREATE NONCLUSTERED INDEX [index_refreshMetaId]
    ON [BR].[zzmedfusion_fileImport]([refreshMetaId] ASC);

