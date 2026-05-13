CREATE TABLE [BR].[Tempus_ClinicalTrials_1_4_2] (
    [Filename]                             NVARCHAR (255) NULL,
    [order_accessionId]                    NVARCHAR (100) NULL,
    [clinicalTrial_SLNo]                   INT            NULL,
    [clinicalTrials_phase]                 NVARCHAR (100) NULL,
    [clinicalTrials_nctId]                 NVARCHAR (50)  NULL,
    [clinicalTrials_matches]               NVARCHAR (MAX) NULL,
    [clinicalTrials_title]                 NVARCHAR (MAX) NULL,
    [intervention_SLNo]                    INT            NULL,
    [clinicalTrials_interventions_agent]   NVARCHAR (MAX) NULL,
    [clinicalTrials_interventions_type]    NVARCHAR (100) NULL,
    [clinicalTrials_interventions_details] NVARCHAR (MAX) NULL
);

