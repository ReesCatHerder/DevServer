CREATE TABLE [BR].[MDW_File_Extension_Counts] (
    [SourceTable]   VARCHAR (100) NULL,
    [FileExtension] VARCHAR (20)  NULL,
    [FileCount]     INT           NULL,
    [LoadDate]      DATETIME      DEFAULT (getdate()) NULL
);

