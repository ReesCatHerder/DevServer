CREATE TABLE [BR].[UCL_MappingsNeeded] (
    [UCL_Table]     VARCHAR (50)   NOT NULL,
    [RefLab]        VARCHAR (50)   NOT NULL,
    [NewValue]      VARCHAR (5000) NOT NULL,
    [DateObserverd] DATE           NOT NULL,
    [DateResolved]  DATE           NULL,
    [Resolver]      VARCHAR (50)   NULL,
    [Notes]         VARCHAR (500)  NULL
);

