CREATE TABLE [SI].[Ellkay_Result_Comment] (
    [ResultID]     BIGINT        NULL,
    [CreatedDate]  DATETIME      NULL,
    [CreatedBy]    VARCHAR (50)  NULL,
    [UpdatedDate]  DATETIME      NULL,
    [UpdatedBy]    VARCHAR (50)  NULL,
    [Deleted]      BIT           NULL,
    [CommentText1] VARCHAR (MAX) NULL,
    [CommentText2] VARCHAR (MAX) NULL,
    [ETL_date]     DATETIME      NOT NULL
);

