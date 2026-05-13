CREATE TABLE [BR].[Medfusion_Labseq] (
    [order_number]              VARCHAR (8000) NULL,
    [requisition_number]        VARCHAR (8000) NULL,
    [panel_cancelled]           VARCHAR (8000) NULL,
    [first_name]                VARCHAR (8000) NULL,
    [last_name]                 VARCHAR (8000) NULL,
    [gender]                    VARCHAR (8000) NULL,
    [date_of_birth]             VARCHAR (8000) NULL,
    [MRN]                       VARCHAR (8000) NULL,
    [ordering_physician]        VARCHAR (8000) NULL,
    [npi]                       VARCHAR (8000) NULL,
    [site_code]                 VARCHAR (8000) NULL,
    [date_collected]            VARCHAR (8000) NULL,
    [date_ordered]              VARCHAR (8000) NULL,
    [date_received]             VARCHAR (8000) NULL,
    [date_requisition_approval] VARCHAR (8000) NULL,
    [panel_name]                VARCHAR (8000) NULL,
    [test_name]                 VARCHAR (8000) NULL,
    [biomarker]                 VARCHAR (8000) NULL,
    [raw_result]                VARCHAR (8000) NULL,
    [order_count]               VARCHAR (8000) NULL,
    [cancelled_field]           VARCHAR (8000) NULL,
    [parent_disease_type]       VARCHAR (8000) NULL,
    [specimen_type_mol]         VARCHAR (8000) NULL,
    [patient_diagnosis]         VARCHAR (8000) NULL,
    [PDL1_Status]               VARCHAR (8000) NULL,
    [MSI_Status]                VARCHAR (8000) NULL,
    [Significance]              VARCHAR (8000) NULL,
    [VAF]                       VARCHAR (8000) NULL,
    [tier]                      VARCHAR (8000) NULL,
    [LOE]                       VARCHAR (8000) NULL,
    [gene_alteration_dna]       VARCHAR (8000) NULL,
    [gene_alteration_protein]   VARCHAR (8000) NULL,
    [fusion_partner_name]       VARCHAR (8000) NULL,
    [display]                   VARCHAR (8000) NULL,
    [Report_type]               VARCHAR (8000) NULL,
    [QNS]                       VARCHAR (8000) NULL,
    [fromApprovedDate]          VARCHAR (8000) NULL,
    [toApprovedDate]            VARCHAR (8000) NULL,
    [Path]                      VARCHAR (5000) NULL,
    [Loaded_date]               VARCHAR (8)    NOT NULL,
    [FileName]                  VARCHAR (5000) NULL
);


GO
CREATE NONCLUSTERED INDEX [IX_Medfusion_Labseq_Biomarker]
    ON [BR].[Medfusion_Labseq]([biomarker] ASC)
    INCLUDE([order_number]);


GO
CREATE NONCLUSTERED INDEX [IX_Medfusion_Labseq_Loaded_date]
    ON [BR].[Medfusion_Labseq]([Loaded_date] ASC)
    INCLUDE([order_number]);


GO
CREATE NONCLUSTERED INDEX [IX_Medfusion_Labseq_order_number]
    ON [BR].[Medfusion_Labseq]([order_number] ASC)
    INCLUDE([FileName], [QNS], [Report_type], [date_ordered], [date_collected], [date_received], [date_requisition_approval], [first_name], [last_name], [MRN], [date_of_birth], [gender], [parent_disease_type], [patient_diagnosis], [panel_name], [test_name], [biomarker], [raw_result], [gene_alteration_dna], [gene_alteration_protein], [Significance], [tier], [LOE], [display], [VAF], [npi], [ordering_physician], [site_code], [Loaded_date], [specimen_type_mol]);

