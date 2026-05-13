CREATE TABLE [SI].[GreatDB_GeneticTest] (
    [apptId]       INT            NOT NULL,
    [relativeId]   INT            NULL,
    [instanceId]   INT            NULL,
    [panelId]      INT            NULL,
    [panelName]    NVARCHAR (300) NULL,
    [panelLab]     NVARCHAR (50)  NULL,
    [testDay]      NVARCHAR (10)  NULL,
    [testMonth]    NVARCHAR (10)  NULL,
    [testYear]     NVARCHAR (10)  NULL,
    [testDate]     DATETIME       NULL,
    [status]       NVARCHAR (50)  NULL,
    [resultStatus] NVARCHAR (50)  NULL,
    [abnormalFlag] NVARCHAR (50)  NULL
);


GO
CREATE NONCLUSTERED INDEX [IX_GreatDB_GeneticTest_apptId]
    ON [SI].[GreatDB_GeneticTest]([apptId] ASC)
    INCLUDE([testDate], [panelLab], [panelName]);

