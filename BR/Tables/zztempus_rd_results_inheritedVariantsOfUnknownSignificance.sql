CREATE TABLE [BR].[zztempus_rd_results_inheritedVariantsOfUnknownSignificance] (
    [idParent]               UNIQUEIDENTIFIER NOT NULL,
    [idSelf]                 UNIQUEIDENTIFIER NOT NULL,
    [note]                   VARCHAR (800)    DEFAULT (NULL) NULL,
    [typeConversionComplete] INT              DEFAULT ((0)) NOT NULL,
    PRIMARY KEY CLUSTERED ([idSelf] ASC),
    CHECK ([typeConversionComplete]=(1) OR [typeConversionComplete]=(0)),
    FOREIGN KEY ([idParent]) REFERENCES [BR].[zztempus_rd_results] ([idSelf])
);


GO
CREATE NONCLUSTERED INDEX [index_idParent]
    ON [BR].[zztempus_rd_results_inheritedVariantsOfUnknownSignificance]([idParent] ASC);


GO
CREATE NONCLUSTERED INDEX [index_idSelf]
    ON [BR].[zztempus_rd_results_inheritedVariantsOfUnknownSignificance]([idSelf] ASC);


GO
CREATE NONCLUSTERED INDEX [index_typeConversionComplete]
    ON [BR].[zztempus_rd_results_inheritedVariantsOfUnknownSignificance]([typeConversionComplete] ASC);

