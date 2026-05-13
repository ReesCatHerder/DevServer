CREATE TABLE [BR].[Tempus_HL7_3_4] (
    [id]          INT            IDENTITY (1, 1) NOT NULL,
    [file_name]   NVARCHAR (255) NULL,
    [load_date]   DATETIME       NULL,
    [segment]     NVARCHAR (10)  NULL,
    [field_pos]   INT            NULL,
    [field_name]  NVARCHAR (50)  NULL,
    [field_value] NVARCHAR (MAX) NULL,
    PRIMARY KEY CLUSTERED ([id] ASC)
);

