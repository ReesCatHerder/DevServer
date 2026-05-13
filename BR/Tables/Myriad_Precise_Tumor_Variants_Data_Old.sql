CREATE TABLE [BR].[Myriad_Precise_Tumor_Variants_Data_Old] (
    [reference_lab]                        NVARCHAR (500) NULL,
    [myriad_patient_id]                    NVARCHAR (500) NULL,
    [patient_sex_at_birth]                 NVARCHAR (500) NULL,
    [patient_first_name]                   NVARCHAR (500) NULL,
    [patient_last_name]                    NVARCHAR (500) NULL,
    [patient_date_of_birth]                NVARCHAR (500) NULL,
    [myriad_accession_id]                  NVARCHAR (500) NULL,
    [myriad_test_id]                       NVARCHAR (500) NULL,
    [hcp_assigned_patient_id]              NVARCHAR (500) NULL,
    [order_type]                           NVARCHAR (500) NULL,
    [order_subtype]                        NVARCHAR (500) NULL,
    [original_report_release_date]         NVARCHAR (500) NULL,
    [latest_report_release_date]           NVARCHAR (500) NULL,
    [precise_tumor_reported_gene_name]     NVARCHAR (500) NULL,
    [precise_tumor_reported_variant_name]  NVARCHAR (500) NULL,
    [precise_tumor_reported_variant_class] NVARCHAR (500) NULL,
    [LoadDate]                             DATETIME       DEFAULT (getdate()) NOT NULL
);

