CREATE TABLE [BR].[Agendia] (
    [Source Name]                         VARCHAR (5000) NULL,
    [TRF Req ID]                          VARCHAR (5000) NULL,
    [Order Name]                          VARCHAR (5000) NULL,
    [Report Type]                         VARCHAR (5000) NULL,
    [Collection Date]                     VARCHAR (5000) NULL,
    [Created Date]                        VARCHAR (5000) NULL,
    [Accessioned Date]                    VARCHAR (5000) NULL,
    [Actual Report Date]                  VARCHAR (5000) NULL,
    [Patient Full Name]                   VARCHAR (5000) NULL,
    [MRN]                                 VARCHAR (5000) NULL,
    [Date Of Birth]                       VARCHAR (5000) NULL,
    [Gender]                              VARCHAR (5000) NULL,
    [ICD-10 Code]                         VARCHAR (5000) NULL,
    [Tests Ordered]                       VARCHAR (5000) NULL,
    [MP Result]                           VARCHAR (5000) NULL,
    [MP Index (Numeric)]                  VARCHAR (5000) NULL,
    [BP Result]                           VARCHAR (5000) NULL,
    [BluePrint HER2 Index]                VARCHAR (5000) NULL,
    [BluePrint Luminal Index]             VARCHAR (5000) NULL,
    [BluePrint Basal Index]               VARCHAR (5000) NULL,
    [Methodology]                         VARCHAR (5000) NULL,
    [Location Comments]                   VARCHAR (5000) NULL,
    [Sample Type]                         VARCHAR (5000) NULL,
    [Surgical Pathology Block Number(s) ] VARCHAR (5000) NULL,
    [Ordering Physician NPI]              VARCHAR (5000) NULL,
    [Ordering Physician  Last Name]       VARCHAR (5000) NULL,
    [Ordering Physician  First Name]      VARCHAR (5000) NULL,
    [Ordering Physician  Middle Name]     VARCHAR (5000) NULL,
    [Account  Account Name]               VARCHAR (5000) NULL,
    [Account  Billing Zip Postal Code]    VARCHAR (5000) NULL
);


GO
CREATE NONCLUSTERED INDEX [IX_Agendia_TestsOrdered]
    ON [BR].[Agendia]([Tests Ordered] ASC)
    INCLUDE([TRF Req ID]);

