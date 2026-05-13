CREATE TABLE [BR].[err_ellkay_ResultAdditionalValues] (
    [ResultAddnlValId] INT           NULL,
    [ResultId]         BIGINT        NULL,
    [Key]              VARCHAR (500) NULL,
    [Value]            VARCHAR (MAX) NULL,
    [CreatedBy]        VARCHAR (50)  NULL,
    [CreatedDate]      DATE          NULL,
    [UpdatedBy]        VARCHAR (50)  NULL,
    [UpdatedDate]      DATE          NULL,
    [Deleted]          BIT           NULL,
    [ETL_date]         DATETIME      NOT NULL,
    [InfoOrCrit]       VARCHAR (1)   NOT NULL,
    [ErDescription]    VARCHAR (200) NULL,
    [Status]           VARCHAR (50)  NULL,
    [ResolvedDate]     DATE          NULL
);

