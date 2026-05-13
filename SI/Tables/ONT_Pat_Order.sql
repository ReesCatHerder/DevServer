CREATE TABLE [SI].[ONT_Pat_Order] (
    [ID]            NUMERIC (18)  NOT NULL,
    [CreatedDate]   DATETIME      NULL,
    [ModifiedDate]  DATETIME      NULL,
    [Patient]       NUMERIC (18)  NULL,
    [AGEINYEARS]    NUMERIC (10)  NULL,
    [ORDERABLENAME] VARCHAR (255) NULL
);

