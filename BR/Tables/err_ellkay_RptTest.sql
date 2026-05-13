CREATE TABLE [BR].[err_ellkay_RptTest] (
    [DeptID]        INT           NULL,
    [RptTestID]     INT           NULL,
    [LabFacilityID] INT           NULL,
    [TestCode]      VARCHAR (20)  NULL,
    [AltCode]       VARCHAR (15)  NULL,
    [TestDesc]      VARCHAR (255) NULL,
    [ShortDesc]     VARCHAR (15)  NULL,
    [LOINCId]       INT           NULL,
    [TestType]      VARCHAR (15)  NULL,
    [FlowSheetFlag] VARCHAR (1)   NULL,
    [MasterTestID]  INT           NULL,
    [ETL_date]      DATETIME      NOT NULL,
    [InfoOrCrit]    VARCHAR (1)   NOT NULL,
    [ErDescription] VARCHAR (200) NULL,
    [Status]        VARCHAR (50)  NULL,
    [ResolveDate]   DATE          NULL
);

