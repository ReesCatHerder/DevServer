CREATE TABLE [SI].[GreatDB_RelativeDisease] (
    [apptId]                  INT            NOT NULL,
    [relativeID]              INT            NULL,
    [instanceID]              INT            NULL,
    [bloodline]               NVARCHAR (10)  NULL,
    [relationship]            NVARCHAR (50)  NULL,
    [gender]                  VARCHAR (6)    NULL,
    [age]                     NVARCHAR (20)  NULL,
    [ageStatus]               NVARCHAR (10)  NULL,
    [relativeComments]        NVARCHAR (250) NULL,
    [disease]                 NVARCHAR (100) NULL,
    [ageDiagnosis]            NVARCHAR (20)  NULL,
    [diseaseComments]         NVARCHAR (MAX) NULL,
    [diagnosisMonth]          INT            NULL,
    [diagnosisYear]           INT            NULL,
    [msiResults]              NVARCHAR (50)  NULL,
    [location]                NVARCHAR (MAX) NULL,
    [immunohistochemistry]    NVARCHAR (MAX) NULL,
    [MLH1PromoterMethylation] NVARCHAR (50)  NULL,
    [BRAFV600E]               NVARCHAR (50)  NULL,
    [PMS2Absent]              INT            NULL,
    [MSH2Absent]              INT            NULL,
    [MSH6Absent]              INT            NULL,
    [MLH1Absent]              INT            NULL
);


GO
CREATE NONCLUSTERED INDEX [IX_GreatDB_RelativeDisease_apptId]
    ON [SI].[GreatDB_RelativeDisease]([apptId] ASC)
    INCLUDE([disease]);

