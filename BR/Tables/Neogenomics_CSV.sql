CREATE TABLE [BR].[Neogenomics_CSV] (
    [ReferenceLab]                   VARCHAR (8000) NULL,
    [InputFile]                      VARCHAR (8000) NULL,
    [AccessionNumber]                VARCHAR (8000) NULL,
    [NTP_CaseNo]                     VARCHAR (8000) NULL,
    [CollectionDate]                 VARCHAR (8000) NULL,
    [OrderDate]                      VARCHAR (8000) NULL,
    [ReceiveDate]                    VARCHAR (8000) NULL,
    [ReportDate]                     VARCHAR (8000) NULL,
    [ApproveDate]                    VARCHAR (8000) NULL,
    [PatientFullName]                VARCHAR (8000) NULL,
    [PatientLastName]                VARCHAR (8000) NULL,
    [PatientFirstName]               VARCHAR (8000) NULL,
    [PatientMiddleName]              VARCHAR (8000) NULL,
    [MRN]                            VARCHAR (8000) NULL,
    [DOB]                            VARCHAR (8000) NULL,
    [Gender]                         VARCHAR (8000) NULL,
    [Diagnosis]                      VARCHAR (8000) NULL,
    [Lineage]                        VARCHAR (8000) NULL,
    [PrimaryTumorSite]               VARCHAR (8000) NULL,
    [PanelName]                      VARCHAR (8000) NULL,
    [TestName]                       VARCHAR (8000) NULL,
    [BioMarker]                      VARCHAR (8000) NULL,
    [RawResult]                      VARCHAR (8000) NULL,
    [DNAAlteration]                  VARCHAR (8000) NULL,
    [ProteinAlteration]              VARCHAR (8000) NULL,
    [ClinicalSignificance]           VARCHAR (8000) NULL,
    [ClinicalRelevance_Tier]         VARCHAR (8000) NULL,
    [Interpretation]                 VARCHAR (8000) NULL,
    [VariantType]                    VARCHAR (8000) NULL,
    [VariantDescription]             VARCHAR (8000) NULL,
    [ReadDepth]                      VARCHAR (8000) NULL,
    [AlleleFrequency]                VARCHAR (8000) NULL,
    [VariantAllele]                  VARCHAR (8000) NULL,
    [dbVAR_ID]                       VARCHAR (8000) NULL,
    [Position]                       VARCHAR (8000) NULL,
    [Exon]                           VARCHAR (8000) NULL,
    [Transcript_ID]                  VARCHAR (8000) NULL,
    [Protein_ID]                     VARCHAR (8000) NULL,
    [Chromosome]                     VARCHAR (8000) NULL,
    [ReferenceGenome]                VARCHAR (8000) NULL,
    [Methodology]                    VARCHAR (8000) NULL,
    [Technology]                     VARCHAR (8000) NULL,
    [SpecimenSite]                   VARCHAR (8000) NULL,
    [SpecimenType]                   VARCHAR (8000) NULL,
    [SpecimenID]                     VARCHAR (8000) NULL,
    [OrderingPhysicianNPI]           VARCHAR (8000) NULL,
    [OrderingPhysicianFullName]      VARCHAR (8000) NULL,
    [OrderingPhysicianLastName]      VARCHAR (8000) NULL,
    [OrderingPhysicianFirstName]     VARCHAR (8000) NULL,
    [ReferringPhysicianNPI]          VARCHAR (8000) NULL,
    [ReferringPhysicianFullName]     VARCHAR (8000) NULL,
    [ReferringPhysicianFirstName]    VARCHAR (8000) NULL,
    [ReferringPhysicianLastName]     VARCHAR (8000) NULL,
    [LocationZip]                    VARCHAR (8000) NULL,
    [LocationName]                   VARCHAR (8000) NULL,
    [ISHThreshold]                   VARCHAR (8000) NULL,
    [ISHCellsCounted]                VARCHAR (8000) NULL,
    [ISHAvgGeneCopyNumber]           VARCHAR (8000) NULL,
    [ISHPercentOfCell]               VARCHAR (8000) NULL,
    [ISHAvgControlCopyNumber]        VARCHAR (8000) NULL,
    [ISHAmplification]               VARCHAR (8000) NULL,
    [IHCIntensity]                   VARCHAR (8000) NULL,
    [IHCPercent]                     VARCHAR (8000) NULL,
    [IHCIntensityIC]                 VARCHAR (8000) NULL,
    [IHCIntensityTC]                 VARCHAR (8000) NULL,
    [IHCPercentTC]                   VARCHAR (8000) NULL,
    [IHCTumorType]                   VARCHAR (8000) NULL,
    [IHCTumorStained]                VARCHAR (8000) NULL,
    [IHC_TIL]                        VARCHAR (8000) NULL,
    [IHC_h_Score]                    VARCHAR (8000) NULL,
    [IHC_Threshold]                  VARCHAR (8000) NULL,
    [RTPCRThreshold]                 VARCHAR (8000) NULL,
    [BenefitDrugs]                   VARCHAR (8000) NULL,
    [LackOfBenefitDrugs]             VARCHAR (8000) NULL,
    [AdditionalTestResult_1_Measure] VARCHAR (8000) NULL,
    [AdditionalTestResult_1_Value]   VARCHAR (8000) NULL,
    [AdditionalTestResult_2_Measure] VARCHAR (8000) NULL,
    [AdditionalTestResult_2_Value]   VARCHAR (8000) NULL,
    [AdditionalTestResult_3_Measure] VARCHAR (8000) NULL,
    [AdditionalTestResult_3_Value]   VARCHAR (8000) NULL,
    [AdditionalTestResult_4_Measure] VARCHAR (8000) NULL,
    [AdditionalTestResult_4_Value]   VARCHAR (8000) NULL,
    [ReportVersionType]              VARCHAR (8000) NULL,
    [ReportVersionTypeReason]        VARCHAR (8000) NULL,
    [UnknownSignificance_Biomarker]  VARCHAR (8000) NULL,
    [Path]                           VARCHAR (5000) NULL,
    [Loaded_date]                    VARCHAR (8)    NULL,
    [FileName]                       VARCHAR (5000) NULL,
    [IsTumorSite]                    AS             (case when [SpecimenSite] like '%Tissue%' OR [SpecimenSite] like '%Bone%marrow%' OR [SpecimenSite] like '%Other%' then CONVERT([bit],(1)) else CONVERT([bit],(0)) end) PERSISTED
);


GO
CREATE NONCLUSTERED INDEX [IX_Neogenomics_CSV_AccessionNumber]
    ON [BR].[Neogenomics_CSV]([AccessionNumber] ASC);


GO
CREATE NONCLUSTERED INDEX [IX_Neogenomics_CSV_IsTumorSite]
    ON [BR].[Neogenomics_CSV]([IsTumorSite] ASC, [SpecimenSite] ASC)
    INCLUDE([SpecimenType], [SpecimenID], [CollectionDate], [ReceiveDate]);


GO
CREATE NONCLUSTERED INDEX [IX_Neogenomics_CSV_Loaded_date]
    ON [BR].[Neogenomics_CSV]([Loaded_date] ASC)
    INCLUDE([AccessionNumber], [FileName], [SpecimenSite]);


GO
CREATE NONCLUSTERED INDEX [IX_Neogenomics_CSV_LoadedDate]
    ON [BR].[Neogenomics_CSV]([Loaded_date] ASC);


GO
CREATE NONCLUSTERED INDEX [IX_Neogenomics_CSV_SpecimenSite]
    ON [BR].[Neogenomics_CSV]([SpecimenSite] ASC)
    INCLUDE([Loaded_date]);

