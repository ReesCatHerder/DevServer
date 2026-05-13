CREATE TABLE [BR].[err_guardant_Report_References] (
    [xRptID]      VARCHAR (100) NOT NULL,
    [AccessionID] VARCHAR (500) NULL,
    [Title]       VARCHAR (MAX) NULL,
    [Journal]     VARCHAR (500) NULL,
    [Year]        VARCHAR (500) NULL,
    [Issue]       VARCHAR (500) NULL,
    [Page]        VARCHAR (500) NULL,
    [Authors]     VARCHAR (MAX) NULL,
    [err_Desc]    VARCHAR (100) NOT NULL,
    [InfoOrCrit]  VARCHAR (1)   NOT NULL,
    [Err_Date]    DATE          NOT NULL,
    [Res_Date]    DATE          NULL
);

