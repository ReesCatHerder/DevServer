CREATE TABLE [BR].[err_guardant_Report_Definition] (
    [xRptID]                             VARCHAR (100) NOT NULL,
    [Accession_ID]                       VARCHAR (500) NULL,
    [Gene]                               VARCHAR (500) NULL,
    [Test]                               VARCHAR (500) NULL,
    [Term]                               VARCHAR (500) NULL,
    [Definition_Description]             VARCHAR (MAX) NULL,
    [Method_Limits_Description]          VARCHAR (MAX) NULL,
    [MetodLimits_Cov_Region_Description] VARCHAR (500) NULL,
    [err_Desc]                           VARCHAR (100) NOT NULL,
    [InfoOrCrit]                         VARCHAR (1)   NOT NULL,
    [Err_Date]                           DATE          NOT NULL,
    [Res_Date]                           DATE          NULL
);

