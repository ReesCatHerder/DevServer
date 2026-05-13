CREATE TABLE [BR].[err_Guardant_Therapy_Treatment] (
    [xRptID]                   VARCHAR (100) NOT NULL,
    [AccessionID]              VARCHAR (500) NULL,
    [Gene]                     VARCHAR (500) NULL,
    [trmt_oth_Ther_Name]       VARCHAR (500) NULL,
    [trmt_oth_Ther_Tag]        VARCHAR (500) NULL,
    [trmt_ther_drug]           VARCHAR (500) NULL,
    [trmt_ther_trade_name]     VARCHAR (500) NULL,
    [trmt_ther_disease]        VARCHAR (500) NULL,
    [trmt_ther_status]         VARCHAR (500) NULL,
    [trmt_ther_rationale]      VARCHAR (MAX) NULL,
    [trmt_ther_other_diseases] VARCHAR (MAX) NULL,
    [trmt_ther_other_status]   VARCHAR (500) NULL,
    [err_Desc]                 VARCHAR (100) NOT NULL,
    [InfoOrCrit]               VARCHAR (1)   NOT NULL,
    [Err_Date]                 DATE          NOT NULL,
    [Res_Date]                 DATE          NULL
);

