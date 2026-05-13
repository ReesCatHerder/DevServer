CREATE TABLE [dbo].[MDW_Provider] (
    [MDW_ProviderID]      INT           IDENTITY (1, 1) NOT NULL,
    [ProviderNPI]         VARCHAR (50)  NULL,
    [Provider_LastName]   VARCHAR (250) NULL,
    [Provider_FirstName]  VARCHAR (250) NULL,
    [Provider_MiddleName] VARCHAR (250) NULL,
    [Provider_FullName]   VARCHAR (500) NULL,
    [Provider_Specialty]  VARCHAR (300) NULL,
    [IKM_ProviderID]      NUMERIC (19)  NULL,
    PRIMARY KEY CLUSTERED ([MDW_ProviderID] ASC)
);

