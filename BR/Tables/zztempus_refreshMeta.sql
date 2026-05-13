CREATE TABLE [BR].[zztempus_refreshMeta] (
    [refreshMetaId]        UNIQUEIDENTIFIER NOT NULL,
    [refreshMetaTimeStart] DATETIME         NOT NULL,
    PRIMARY KEY CLUSTERED ([refreshMetaId] ASC)
);


GO
CREATE NONCLUSTERED INDEX [index_timeStart]
    ON [BR].[zztempus_refreshMeta]([refreshMetaTimeStart] ASC);

