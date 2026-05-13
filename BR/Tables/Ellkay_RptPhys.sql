CREATE TABLE [BR].[Ellkay_RptPhys] (
    [RptPhysID]      INT           NOT NULL,
    [Code]           VARCHAR (40)  NOT NULL,
    [Name]           VARCHAR (255) NOT NULL,
    [Upin]           VARCHAR (15)  NULL,
    [UserID]         INT           NULL,
    [OIDPhysicianID] INT           NULL,
    [FirstName]      VARCHAR (100) NULL,
    [LastName]       VARCHAR (100) NULL,
    [Mid_Name]       VARCHAR (100) NULL,
    [Suffix]         VARCHAR (50)  NULL,
    [Prefix]         VARCHAR (50)  NULL,
    [Degree]         VARCHAR (50)  NULL,
    [ETL_date]       DATETIME      NOT NULL
);

