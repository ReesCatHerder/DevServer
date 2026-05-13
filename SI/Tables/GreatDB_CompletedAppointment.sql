CREATE TABLE [SI].[GreatDB_CompletedAppointment] (
    [apptId]            INT            NOT NULL,
    [unitnum]           NVARCHAR (50)  NULL,
    [patientName]       NVARCHAR (50)  NULL,
    [dob]               DATETIME       NULL,
    [gender]            VARCHAR (6)    NULL,
    [apptDateTime]      DATETIME       NULL,
    [riskDataStarted]   DATETIME       NULL,
    [riskDataCompleted] DATETIME       NULL,
    [SurveyStart]       DATETIME       NULL,
    [SurveyEnd]         DATETIME       NULL,
    [visitNumber]       VARCHAR (200)  NULL,
    [accessionNumber]   NVARCHAR (60)  NULL,
    [homePhone]         NVARCHAR (50)  NULL,
    [cellPhone]         NVARCHAR (50)  NULL,
    [email]             NVARCHAR (254) NULL,
    [address1]          NVARCHAR (100) NULL,
    [address2]          NVARCHAR (100) NULL,
    [city]              NVARCHAR (50)  NULL,
    [state]             NVARCHAR (2)   NULL,
    [country]           NVARCHAR (50)  NULL,
    [clinicId]          INT            NULL,
    [clinicName]        NVARCHAR (50)  NULL,
    [apptProviderId]    INT            NULL,
    [apptProviderName]  NVARCHAR (MAX) NULL,
    [refProviderId]     INT            NULL,
    [refProviderName]   VARCHAR (5000) NULL,
    [assessmentType]    NVARCHAR (50)  NULL
);


GO
CREATE NONCLUSTERED INDEX [IX_GreatDB_CompletedAppointment_apptId]
    ON [SI].[GreatDB_CompletedAppointment]([apptId] ASC)
    INCLUDE([patientName], [unitnum], [dob], [gender], [apptDateTime], [riskDataCompleted], [assessmentType], [refProviderName], [clinicName]);

