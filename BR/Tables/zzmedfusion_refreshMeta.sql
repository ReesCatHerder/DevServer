CREATE TABLE [BR].[zzmedfusion_refreshMeta] (
    [refreshMetaId]        UNIQUEIDENTIFIER NOT NULL,
    [refreshMetaTimeStart] DATETIME         NOT NULL,
    PRIMARY KEY CLUSTERED ([refreshMetaId] ASC)
);


GO
CREATE NONCLUSTERED INDEX [index_timeStart]
    ON [BR].[zzmedfusion_refreshMeta]([refreshMetaTimeStart] ASC);

