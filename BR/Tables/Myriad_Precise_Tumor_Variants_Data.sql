CREATE TABLE [BR].[Myriad_Precise_Tumor_Variants_Data] (
    [reference_lab]                        VARCHAR (5000) NULL,
    [myriad_patient_id]                    VARCHAR (5000) NULL,
    [patient_sex_at_birth]                 VARCHAR (5000) NULL,
    [patient_first_name]                   VARCHAR (5000) NULL,
    [patient_last_name]                    VARCHAR (5000) NULL,
    [patient_date_of_birth]                VARCHAR (5000) NULL,
    [myriad_accession_id]                  VARCHAR (5000) NULL,
    [myriad_test_id]                       VARCHAR (5000) NULL,
    [hcp_assigned_patient_id]              VARCHAR (5000) NULL,
    [order_type]                           VARCHAR (5000) NULL,
    [order_subtype]                        VARCHAR (5000) NULL,
    [original_report_release_date]         VARCHAR (5000) NULL,
    [latest_report_release_date]           VARCHAR (5000) NULL,
    [precise_tumor_reported_gene_name]     VARCHAR (5000) NULL,
    [precise_tumor_reported_variant_name]  VARCHAR (5000) NULL,
    [precise_tumor_reported_variant_class] VARCHAR (5000) NULL,
    [LoadDate]                             DATETIME       NULL,
    [FileName]                             VARCHAR (5000) NULL
);

