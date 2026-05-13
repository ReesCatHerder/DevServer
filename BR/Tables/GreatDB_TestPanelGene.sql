CREATE TABLE [BR].[GreatDB_TestPanelGene] (
    [panelId]            VARCHAR (5000) NULL,
    [panelName]          VARCHAR (5000) NULL,
    [panelShortName]     VARCHAR (5000) NULL,
    [panelLab]           VARCHAR (5000) NULL,
    [panelType]          VARCHAR (5000) NULL,
    [greatBRCA]          VARCHAR (5000) NULL,
    [greatLynch]         VARCHAR (5000) NULL,
    [greatHereditary]    VARCHAR (5000) NULL,
    [greatOtherGenetics] VARCHAR (5000) NULL,
    [geneName]           VARCHAR (5000) NULL,
    [geneGreatBRCA]      VARCHAR (5000) NULL,
    [geneGreatLynch]     VARCHAR (5000) NULL
);


GO
CREATE NONCLUSTERED INDEX [IX_GreatDB_TestPanelGene_panelId]
    ON [BR].[GreatDB_TestPanelGene]([panelId] ASC)
    INCLUDE([panelType]);

