CREATE TABLE [SI].[GreatDB_GeneticTestGene] (
    [apptId]                INT            NOT NULL,
    [relativeId]            INT            NULL,
    [instanceId]            INT            NULL,
    [panelId]               INT            NULL,
    [panelName]             NVARCHAR (300) NULL,
    [panelLab]              NVARCHAR (50)  NULL,
    [testDay]               NVARCHAR (10)  NULL,
    [testMonth]             NVARCHAR (10)  NULL,
    [testYear]              NVARCHAR (10)  NULL,
    [testDate]              DATETIME       NULL,
    [status]                NVARCHAR (50)  NULL,
    [resultStatus]          NVARCHAR (50)  NULL,
    [abnormalFlag]          NVARCHAR (50)  NULL,
    [geneName]              NVARCHAR (50)  NULL,
    [mutationName]          NVARCHAR (50)  NULL,
    [mutationAA]            NVARCHAR (50)  NULL,
    [allelicState]          NVARCHAR (50)  NULL,
    [resultSignificance]    NVARCHAR (50)  NULL,
    [asoMutationName]       NVARCHAR (50)  NULL,
    [asoMutationAA]         NVARCHAR (50)  NULL,
    [asoResultSignificance] NVARCHAR (50)  NULL,
    [asoResult]             NVARCHAR (50)  NULL
);


GO
CREATE NONCLUSTERED INDEX [IX_GreatDB_GeneticTestGene_apptId_panelId]
    ON [SI].[GreatDB_GeneticTestGene]([apptId] ASC, [panelId] ASC)
    INCLUDE([geneName], [mutationName], [mutationAA], [resultSignificance], [asoResultSignificance], [panelName]);

