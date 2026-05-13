CREATE TABLE [BR].[Tempus_HL7_3_4_MSH] (
    [ID]                   INT            IDENTITY (1, 1) NOT NULL,
    [MessageID]            NVARCHAR (255) NULL,
    [Filename]             NVARCHAR (255) NULL,
    [SegmentSequence]      INT            NULL,
    [FileLoadDate]         DATETIME       DEFAULT (getdate()) NULL,
    [EncodingCharacters]   NVARCHAR (MAX) NULL,
    [SendingApplication]   NVARCHAR (MAX) NULL,
    [SendingFacility]      NVARCHAR (MAX) NULL,
    [ReceivingApplication] NVARCHAR (MAX) NULL,
    [ReceivingFacility]    NVARCHAR (MAX) NULL,
    [DateTimeOfMessage]    NVARCHAR (MAX) NULL,
    [MessageType]          NVARCHAR (MAX) NULL,
    [TriggerEvent]         NVARCHAR (MAX) NULL,
    [MessageControlID]     NVARCHAR (MAX) NULL,
    [ProcessingID]         NVARCHAR (MAX) NULL,
    [VersionID]            NVARCHAR (MAX) NULL,
    PRIMARY KEY CLUSTERED ([ID] ASC)
);

