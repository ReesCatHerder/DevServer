CREATE TABLE [SI].[ONT_Pat_Regimen] (
    [ID]           NUMERIC (18)   NOT NULL,
    [CreatedDate]  DATETIME       NULL,
    [ModifiedDate] DATETIME       NULL,
    [Patient]      NUMERIC (18)   NULL,
    [DISPLAYNAME]  VARCHAR (4000) NULL,
    [NAME]         VARCHAR (4000) NULL
);

