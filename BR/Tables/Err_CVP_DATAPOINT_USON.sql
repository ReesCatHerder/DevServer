CREATE TABLE [BR].[Err_CVP_DATAPOINT_USON] (
    [DECISION_ID]           VARCHAR (250)  NULL,
    [TREATMENT_NAME]        VARCHAR (4000) NULL,
    [DATAPOINT_NAME]        VARCHAR (4000) NULL,
    [DATAPOINT_VAL]         VARCHAR (4000) NULL,
    [ETL_DATE]              DATETIME       NULL,
    [FILE_NAME]             VARCHAR (5000) NULL,
    [batch_id]              VARCHAR (50)   NULL,
    [Exception_Code]        VARCHAR (13)   NOT NULL,
    [Exception_Column]      VARCHAR (14)   NOT NULL,
    [Exception_Description] VARCHAR (33)   NULL,
    [created_date]          DATETIME       NOT NULL
);

