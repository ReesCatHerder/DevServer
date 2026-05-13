CREATE TABLE [SI].[GreatDB_TestPanelGene] (
    [panelId]            INT            NOT NULL,
    [panelName]          NVARCHAR (300) NULL,
    [panelShortName]     NVARCHAR (150) NULL,
    [panelLab]           NVARCHAR (50)  NULL,
    [panelType]          NVARCHAR (50)  NULL,
    [greatBRCA]          INT            NULL,
    [greatLynch]         INT            NULL,
    [greatHereditary]    INT            NULL,
    [greatOtherGenetics] INT            NULL,
    [geneName]           NVARCHAR (50)  NULL,
    [geneGreatBRCA]      INT            NULL,
    [geneGreatLynch]     INT            NULL
);

