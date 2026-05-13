CREATE TABLE [SI].[ucl_LabMetaData_Archive] (
    [LabID]                       INT           IDENTITY (1, 1) NOT NULL,
    [ReferenceLab]                VARCHAR (100) NOT NULL,
    [TestCode]                    VARCHAR (50)  NULL,
    [TestName]                    VARCHAR (150) NULL,
    [PanelName]                   VARCHAR (150) NULL,
    [LiquidOrSolid]               VARCHAR (150) NULL,
    [TestPanelComprehensivePanel] VARCHAR (50)  NULL,
    [BiomarkerGeneListGenomicSig] VARCHAR (20)  NULL,
    [Datapoints]                  VARCHAR (500) NULL,
    [TestFromDate]                DATE          NOT NULL,
    [TestToDate]                  DATE          NOT NULL,
    [Comments]                    VARCHAR (150) NULL,
    [CreateDate]                  DATE          NOT NULL,
    [EndDate]                     DATE          NOT NULL,
    [Validated]                   NUMERIC (1)   NOT NULL
);

