CREATE TABLE [SI].[ucl_ClinSig] (
    [RefLab]                     VARCHAR (50)   NULL,
    [ClinicalSignificance]       VARCHAR (8000) NULL,
    [ClinicalSignificance_txopm] VARCHAR (MAX)  NULL,
    [Status]                     VARCHAR (10)   NULL,
    [CreateDate]                 DATE           NULL,
    [EndDate]                    DATE           NULL,
    [Comments]                   VARCHAR (1000) NULL,
    [Verified]                   NUMERIC (1)    NULL
);


GO
CREATE NONCLUSTERED INDEX [ClinSig_Reflab]
    ON [SI].[ucl_ClinSig]([RefLab] ASC);


GO
CREATE NONCLUSTERED INDEX [IX_ucl_ClinSig_Guardant]
    ON [SI].[ucl_ClinSig]([ClinicalSignificance] ASC, [RefLab] ASC)
    INCLUDE([ClinicalSignificance_txopm]) WHERE ([RefLab]='Guardant');

