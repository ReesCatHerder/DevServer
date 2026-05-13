CREATE TABLE [BR].[Ellkay_ResultAdditionalValues] (
    [ResultAddnlValId] INT           NULL,
    [ResultId]         BIGINT        NULL,
    [Key]              VARCHAR (500) NULL,
    [Value]            VARCHAR (MAX) NULL,
    [CreatedBy]        VARCHAR (50)  NULL,
    [CreatedDate]      DATE          NULL,
    [UpdatedBy]        VARCHAR (50)  NULL,
    [UpdatedDate]      DATE          NULL,
    [Deleted]          BIT           NULL,
    [ETL_date]         DATETIME      NOT NULL
);

