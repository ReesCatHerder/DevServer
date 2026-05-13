CREATE TABLE [BR].[err_ellkay_Result_Comment] (
    [ResultID]      BIGINT        NULL,
    [CreatedDate]   DATETIME      NULL,
    [CreatedBy]     VARCHAR (50)  NULL,
    [UpdatedDate]   DATETIME      NULL,
    [UpdatedBy]     VARCHAR (50)  NULL,
    [Deleted]       BIT           NULL,
    [CommentText1]  VARCHAR (MAX) NULL,
    [CommentText2]  VARCHAR (MAX) NULL,
    [ETL_date]      DATETIME      NOT NULL,
    [InfoOrCrit]    VARCHAR (1)   NOT NULL,
    [ErDescription] VARCHAR (200) NULL,
    [Status]        VARCHAR (50)  NULL,
    [ResolveDate]   DATE          NULL
);

