CREATE TABLE [BR].[Tempus_ClinicalTrials_Historical] (
    [Filename]                           NVARCHAR (255) NULL,
    [order_accessionId]                  NVARCHAR (100) NULL,
    [clinicalTrial_SLNo]                 INT            NULL,
    [clinicalTrial_phase]                NVARCHAR (100) NULL,
    [clinicalTrial_nctId]                NVARCHAR (50)  NULL,
    [clinicalTrial_matches]              NVARCHAR (MAX) NULL,
    [clinicalTrial_title]                NVARCHAR (MAX) NULL,
    [intervention_SLNo]                  INT            NULL,
    [clinicalTrial_intervention_agent]   NVARCHAR (MAX) NULL,
    [clinicalTrial_intervention_details] NVARCHAR (MAX) NULL,
    [clinicalTrial_intervention_type]    NVARCHAR (MAX) NULL,
    [schemaVersion]                      NVARCHAR (MAX) NULL
);

