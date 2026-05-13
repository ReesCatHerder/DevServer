CREATE TABLE [SI].[ucl_Provider] (
    [ProvID]     INT            IDENTITY (1, 1) NOT NULL,
    [RefLab]     VARCHAR (50)   NULL,
    [FullName]   VARCHAR (500)  NULL,
    [LastName]   VARCHAR (200)  NULL,
    [FirstName]  VARCHAR (200)  NULL,
    [NPI]        VARCHAR (20)   NULL,
    [Status]     VARCHAR (10)   NULL,
    [CreateDate] DATE           NULL,
    [EndDate]    DATE           NULL,
    [Comments]   VARCHAR (1000) NULL,
    [Verified]   NUMERIC (1)    NULL,
    PRIMARY KEY CLUSTERED ([ProvID] ASC)
);


GO
CREATE NONCLUSTERED INDEX [IX_Ucl_Provider]
    ON [SI].[ucl_Provider]([RefLab] ASC, [FullName] ASC);


GO
CREATE NONCLUSTERED INDEX [IX_ucl_Provider_GreatDB]
    ON [SI].[ucl_Provider]([FullName] ASC, [RefLab] ASC)
    INCLUDE([ProvID], [NPI]) WHERE ([RefLab]='GreatDB');


GO
CREATE NONCLUSTERED INDEX [IX_ucl_Provider_Guardant]
    ON [SI].[ucl_Provider]([LastName] ASC, [FirstName] ASC, [RefLab] ASC)
    INCLUDE([ProvID], [NPI], [FullName]) WHERE ([RefLab]='Guardant');


GO
CREATE NONCLUSTERED INDEX [IX_ucl_Provider_Neogenomics]
    ON [SI].[ucl_Provider]([FullName] ASC, [RefLab] ASC)
    INCLUDE([ProvID], [NPI]) WHERE ([RefLab]='Neogenomics');


GO
CREATE NONCLUSTERED INDEX [IX_ucl_Provider_NPI_Foundation]
    ON [SI].[ucl_Provider]([NPI] ASC, [RefLab] ASC)
    INCLUDE([ProvID], [FullName]);


GO
CREATE NONCLUSTERED INDEX [IX_ucl_Provider_NPI_RefLab]
    ON [SI].[ucl_Provider]([NPI] ASC, [RefLab] ASC)
    INCLUDE([FullName], [LastName], [FirstName]);


GO
CREATE NONCLUSTERED INDEX [IX_ucl_Provider_RefLab_FullName]
    ON [SI].[ucl_Provider]([RefLab] ASC, [FullName] ASC);


GO
CREATE NONCLUSTERED INDEX [Provider_Reflab]
    ON [SI].[ucl_Provider]([RefLab] ASC);

