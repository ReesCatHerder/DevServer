CREATE TABLE [SI].[ucl_HUGO_Biomarker] (
    [id]                   VARCHAR (5000) NULL,
    [Biomarker]            VARCHAR (5000) NULL,
    [Biomarker_HUGO_txopm] VARCHAR (5000) NULL,
    [BiomarkerType_txopm]  VARCHAR (5000) NULL,
    [Approved]             VARCHAR (5000) NULL,
    [Created Date]         VARCHAR (5000) NULL,
    [Created By]           VARCHAR (5000) NULL,
    [Modified Date]        VARCHAR (5000) NULL,
    [Modified By]          VARCHAR (5000) NULL,
    [Comments Changes]     VARCHAR (5000) NULL
);


GO
CREATE NONCLUSTERED INDEX [IX_Ucl_Hugo_Bio]
    ON [SI].[ucl_HUGO_Biomarker]([Biomarker] ASC);


GO
CREATE NONCLUSTERED INDEX [IX_ucl_HUGO_Biomarker_Biomarker]
    ON [SI].[ucl_HUGO_Biomarker]([Biomarker] ASC);

