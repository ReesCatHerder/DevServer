CREATE TABLE [SI].[ucl_RawResult_old] (
    [RefLab]              VARCHAR (50)   NULL,
    [Biomarker]           VARCHAR (200)  NULL,
    [RawResult]           VARCHAR (3000) NULL,
    [RawResult_txopm]     VARCHAR (100)  NULL,
    [RawResult_viz_txopm] VARCHAR (150)  NULL,
    [Status]              VARCHAR (10)   NULL,
    [CreateDate]          DATE           NULL,
    [EndDate]             DATE           NULL,
    [Comments]            VARCHAR (1000) NULL,
    [Verified]            NUMERIC (1)    NULL
);


GO
CREATE NONCLUSTERED INDEX [IX_ucl_RawResult_GreatDB]
    ON [SI].[ucl_RawResult_old]([RawResult] ASC, [RefLab] ASC, [Biomarker] ASC)
    INCLUDE([RawResult_txopm], [RawResult_viz_txopm]) WHERE ([Reflab]='GreatDB');


GO
CREATE NONCLUSTERED INDEX [IX_ucl_rawresult_Guardant]
    ON [SI].[ucl_RawResult_old]([RawResult] ASC, [RefLab] ASC)
    INCLUDE([RawResult_txopm], [RawResult_viz_txopm]) WHERE ([RefLab]='Guardant');


GO
CREATE NONCLUSTERED INDEX [IX_ucl_RawResult_Neogenomics]
    ON [SI].[ucl_RawResult_old]([RawResult] ASC, [RefLab] ASC)
    INCLUDE([RawResult_txopm], [RawResult_viz_txopm]) WHERE ([RefLab]='Neogenomics');


GO
CREATE NONCLUSTERED INDEX [RawResult_Reflab]
    ON [SI].[ucl_RawResult_old]([RefLab] ASC);

