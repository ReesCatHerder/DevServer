CREATE TABLE [BR].[tempus_rowCountComparison] (
    [refreshMetaId] UNIQUEIDENTIFIER NOT NULL,
    [nameSchema]    VARCHAR (100)    NOT NULL,
    [nameTable]     VARCHAR (100)    NOT NULL,
    [totalRowsPre]  BIGINT           NOT NULL,
    [totalRowsPost] BIGINT           NULL,
    PRIMARY KEY CLUSTERED ([refreshMetaId] ASC, [nameSchema] ASC, [nameTable] ASC)
);

