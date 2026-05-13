CREATE TABLE [dbo].[MDW_TestPanel_Lookup] (
    [MDW_Test_PanelID]    VARCHAR (250) NULL,
    [Test_PanelName]      VARCHAR (250) NULL,
    [Test_panelVersion]   VARCHAR (150) NULL,
    [Test_Panel_type]     VARCHAR (250) NULL,
    [DNARNA]              VARCHAR (50)  NULL,
    [Biomarker]           VARCHAR (50)  NOT NULL,
    [Comprehensive_Panel] VARCHAR (10)  NULL,
    [Panel_From_Date]     DATE          NULL,
    [Panel_end_date]      DATE          NULL
);

