CREATE TABLE [BR].[zztempus_rd_report] (
    [idParent]               UNIQUEIDENTIFIER NOT NULL,
    [idSelf]                 UNIQUEIDENTIFIER NOT NULL,
    [reportId]               VARCHAR (800)    DEFAULT (NULL) NULL,
    [signing_pathologist]    VARCHAR (800)    DEFAULT (NULL) NULL,
    [signout_date]           VARCHAR (800)    DEFAULT (NULL) NULL,
    [signout_date_converted] DATETIME         DEFAULT (NULL) NULL,
    [bioInfPipeline]         VARCHAR (800)    DEFAULT (NULL) NULL,
    [notes]                  VARCHAR (800)    DEFAULT (NULL) NULL,
    [signingPathologist]     VARCHAR (800)    DEFAULT (NULL) NULL,
    [signoutDate]            VARCHAR (800)    DEFAULT (NULL) NULL,
    [signoutDate_converted]  DATETIME         DEFAULT (NULL) NULL,
    [typeConversionComplete] INT              DEFAULT ((0)) NOT NULL,
    PRIMARY KEY CLUSTERED ([idSelf] ASC),
    CHECK ([typeConversionComplete]=(1) OR [typeConversionComplete]=(0)),
    FOREIGN KEY ([idParent]) REFERENCES [BR].[zztempus_fileImport] ([fileImportId])
);


GO
CREATE NONCLUSTERED INDEX [index_idParent]
    ON [BR].[zztempus_rd_report]([idParent] ASC);


GO
CREATE NONCLUSTERED INDEX [index_idSelf]
    ON [BR].[zztempus_rd_report]([idSelf] ASC);


GO
CREATE NONCLUSTERED INDEX [index_typeConversionComplete]
    ON [BR].[zztempus_rd_report]([typeConversionComplete] ASC);

