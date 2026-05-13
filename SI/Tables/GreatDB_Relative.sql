CREATE TABLE [SI].[GreatDB_Relative] (
    [apptId]         INT             NOT NULL,
    [relativeId]     INT             NOT NULL,
    [bloodline]      NVARCHAR (10)   NULL,
    [relationship]   NVARCHAR (50)   NULL,
    [gender]         NVARCHAR (50)   NULL,
    [age]            NVARCHAR (20)   NULL,
    [ageStatus]      NVARCHAR (10)   NULL,
    [diseaseSummary] NVARCHAR (1000) NULL
);

