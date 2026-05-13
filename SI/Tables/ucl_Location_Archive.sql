CREATE TABLE [SI].[ucl_Location_Archive] (
    [LocID]        INT            IDENTITY (1, 1) NOT NULL,
    [RefLab]       VARCHAR (50)   NULL,
    [LocationName] VARCHAR (200)  NULL,
    [LocationZip]  VARCHAR (15)   NULL,
    [Status]       VARCHAR (10)   NULL,
    [CreateDate]   DATE           NULL,
    [EndDate]      DATE           NULL,
    [Comments]     VARCHAR (1000) NULL,
    [Verified]     NUMERIC (1)    NULL
);

