CREATE TABLE [BR].[MDW_Patient_Counts_YTD] (
    [SourceTable]              VARCHAR (100) NULL,
    [Patient_Count_YTD]        INT           NULL,
    [Record_Count_YTD]         INT           NULL,
    [Processed_File_Count_YTD] INT           NULL,
    [Received_File_Counts]     INT           NULL,
    [Empty_File_Counts]        INT           NULL,
    [LoadDate]                 DATETIME      DEFAULT (getdate()) NULL
);

