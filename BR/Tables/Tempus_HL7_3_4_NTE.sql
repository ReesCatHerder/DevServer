CREATE TABLE [BR].[Tempus_HL7_3_4_NTE] (
    [ID]              INT            IDENTITY (1, 1) NOT NULL,
    [MessageID]       NVARCHAR (255) NULL,
    [Filename]        NVARCHAR (255) NULL,
    [SegmentSequence] INT            NULL,
    [FileLoadDate]    DATETIME       DEFAULT (getdate()) NULL,
    [OBR_SegmentID]   INT            NULL,
    [OBR_ID]          NVARCHAR (255) NULL,
    [OBR_ID2]         NVARCHAR (255) NULL,
    [SetID_NTE]       NVARCHAR (MAX) NULL,
    [SourceOfComment] NVARCHAR (MAX) NULL,
    [Comment]         NVARCHAR (MAX) NULL,
    [CommentType]     NVARCHAR (MAX) NULL,
    PRIMARY KEY CLUSTERED ([ID] ASC)
);

