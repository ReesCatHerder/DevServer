CREATE TABLE [BR].[MDW_Weekly_counts] (
    [source]                     NVARCHAR (255) NULL,
    [sourcepath]                 NVARCHAR (255) NULL,
    [processedpath]              NVARCHAR (255) NULL,
    [archivepath]                NVARCHAR (255) NULL,
    [filetype]                   NVARCHAR (255) NULL,
    [received_filecount]         INT            NULL,
    [received_distinctfilecount] INT            NULL,
    [sql_recordcount]            INT            NULL,
    [sql_distinctfilecount]      INT            NULL,
    [targeted_table]             NVARCHAR (255) NULL,
    [fromdate]                   DATE           NULL,
    [todate]                     DATE           NULL
);

