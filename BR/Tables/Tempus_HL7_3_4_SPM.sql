CREATE TABLE [BR].[Tempus_HL7_3_4_SPM] (
    [ID]                                 INT            IDENTITY (1, 1) NOT NULL,
    [MessageID]                          NVARCHAR (255) NULL,
    [Filename]                           NVARCHAR (255) NULL,
    [SegmentSequence]                    INT            NULL,
    [FileLoadDate]                       DATETIME       DEFAULT (getdate()) NULL,
    [Set ID_SPM]                         NVARCHAR (MAX) NULL,
    [Specimen Type]                      NVARCHAR (MAX) NULL,
    [Specimen Collection Site]           NVARCHAR (MAX) NULL,
    [Specimen Collection Date]           NVARCHAR (MAX) NULL,
    [Specimen CollectorID]               NVARCHAR (MAX) NULL,
    [Specimen Collection Method]         NVARCHAR (MAX) NULL,
    [Specimen Description]               NVARCHAR (MAX) NULL,
    [Specimen Type_Identifier]           NVARCHAR (MAX) NULL,
    [Specimen Type_Text]                 NVARCHAR (MAX) NULL,
    [Specimen Type_Coding System]        NVARCHAR (MAX) NULL,
    [Specimen Type_Alternate Identifier] NVARCHAR (MAX) NULL,
    [Specimen Received Date]             NVARCHAR (MAX) NULL,
    PRIMARY KEY CLUSTERED ([ID] ASC)
);

