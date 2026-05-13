CREATE TABLE [BR].[Caris_Therapy_Daily] (
    [AccessionID]                              VARCHAR (200) NULL,
    [LoadDtm]                                  DATE          NULL,
    [therapyRecommendation_biomarker]          VARCHAR (MAX) NULL,
    [therapyRecommendation_method]             VARCHAR (MAX) NULL,
    [therapyRecommendation_analyte]            VARCHAR (MAX) NULL,
    [therapyRecommendation_result]             VARCHAR (MAX) NULL,
    [therapyRecommendation_therapyName]        VARCHAR (MAX) NULL,
    [therapyRecommendation_therapyAssociation] VARCHAR (MAX) NULL,
    [therapyRecommendation_biomarkerLevel]     VARCHAR (MAX) NULL,
    [therapyRecommendation_testType]           VARCHAR (MAX) NULL,
    [biomarker]                                VARCHAR (MAX) NULL,
    [method]                                   VARCHAR (MAX) NULL,
    [analyte]                                  VARCHAR (MAX) NULL,
    [result]                                   VARCHAR (MAX) NULL,
    [therapyName]                              VARCHAR (MAX) NULL,
    [therapyAssociation]                       VARCHAR (MAX) NULL,
    [biomarkerLevel]                           VARCHAR (MAX) NULL,
    [testType]                                 VARCHAR (MAX) NULL
);

