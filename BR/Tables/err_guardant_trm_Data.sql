CREATE TABLE [BR].[err_guardant_trm_Data] (
    [xRptID]                   VARCHAR (100) NOT NULL,
    [AccessionID]              VARCHAR (500) NULL,
    [Timepoint_Seq]            VARCHAR (500) NULL,
    [Collection_Date]          VARCHAR (500) NULL,
    [report_date]              VARCHAR (500) NULL,
    [name]                     VARCHAR (500) NULL,
    [description]              VARCHAR (500) NULL,
    [frequency]                VARCHAR (500) NULL,
    [value]                    VARCHAR (500) NULL,
    [weeks_since_surgery_date] VARCHAR (500) NULL,
    [trendline_seq]            VARCHAR (500) NULL,
    [gene]                     VARCHAR (500) NULL,
    [type]                     VARCHAR (500) NULL,
    [err_Desc]                 VARCHAR (100) NOT NULL,
    [InfoOrCrit]               VARCHAR (1)   NOT NULL,
    [Err_Date]                 DATE          NOT NULL,
    [Res_Date]                 DATE          NULL
);

