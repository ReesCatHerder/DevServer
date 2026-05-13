CREATE TABLE [SI].[ucl_Specimen] (
    [RefLab]              VARCHAR (50)   NULL,
    [SpecimenSite_Normal] VARCHAR (200)  NULL,
    [SpecimenSite_tumor]  VARCHAR (200)  NULL,
    [SpecimenType_Normal] VARCHAR (200)  NULL,
    [SpecimenType_Tumor]  VARCHAR (200)  NULL,
    [SpecimenSite_Txopm]  VARCHAR (200)  NULL,
    [SpecimenType_txopm]  VARCHAR (200)  NULL,
    [Status]              VARCHAR (10)   NULL,
    [CreateDate]          DATE           NULL,
    [EndDate]             DATE           NULL,
    [Comments]            VARCHAR (1000) NULL,
    [Verified]            NUMERIC (1)    NULL
);


GO
CREATE NONCLUSTERED INDEX [IX_ucl_Specimen_Foundation]
    ON [SI].[ucl_Specimen]([SpecimenSite_Normal] ASC, [RefLab] ASC)
    INCLUDE([SpecimenSite_Txopm], [SpecimenType_txopm]);


GO
CREATE NONCLUSTERED INDEX [IX_ucl_Specimen_Guardant]
    ON [SI].[ucl_Specimen]([SpecimenSite_Normal] ASC, [RefLab] ASC)
    INCLUDE([SpecimenSite_Txopm], [SpecimenType_txopm]) WHERE ([Reflab]='Guardant');


GO
CREATE NONCLUSTERED INDEX [IX_ucl_Specimen_Normal_Neogenomics]
    ON [SI].[ucl_Specimen]([SpecimenSite_Txopm] ASC, [RefLab] ASC)
    INCLUDE([SpecimenType_txopm]) WHERE ([RefLab]='Neogenomics');


GO
CREATE NONCLUSTERED INDEX [IX_ucl_Specimen_RefLab_Specimen]
    ON [SI].[ucl_Specimen]([RefLab] ASC, [SpecimenSite_tumor] ASC);


GO
CREATE NONCLUSTERED INDEX [IX_ucl_Specimen_SpecimenSite]
    ON [SI].[ucl_Specimen]([SpecimenSite_Txopm] ASC, [RefLab] ASC);


GO
CREATE NONCLUSTERED INDEX [IX_ucl_Specimen_Tumor_Foundation]
    ON [SI].[ucl_Specimen]([SpecimenSite_tumor] ASC, [RefLab] ASC)
    INCLUDE([SpecimenSite_Txopm], [SpecimenType_txopm]);


GO
CREATE NONCLUSTERED INDEX [IX_ucl_Specimen_Tumor_Neogenomics]
    ON [SI].[ucl_Specimen]([SpecimenSite_tumor] ASC, [RefLab] ASC)
    INCLUDE([SpecimenSite_Txopm], [SpecimenType_Tumor]) WHERE ([RefLab]='Neogenomics');


GO
CREATE NONCLUSTERED INDEX [IX_Ucl_SpecimenSN]
    ON [SI].[ucl_Specimen]([RefLab] ASC, [SpecimenSite_Normal] ASC);


GO
CREATE NONCLUSTERED INDEX [IX_Ucl_SpecimenST]
    ON [SI].[ucl_Specimen]([RefLab] ASC, [SpecimenSite_tumor] ASC);


GO
CREATE NONCLUSTERED INDEX [IX_Ucl_SpecimenTS]
    ON [SI].[ucl_Specimen]([RefLab] ASC, [SpecimenType_Normal] ASC);


GO
CREATE NONCLUSTERED INDEX [IX_Ucl_SpecimenTST]
    ON [SI].[ucl_Specimen]([RefLab] ASC, [SpecimenType_Tumor] ASC);


GO
CREATE NONCLUSTERED INDEX [Specimen_Reflab]
    ON [SI].[ucl_Specimen]([RefLab] ASC);

