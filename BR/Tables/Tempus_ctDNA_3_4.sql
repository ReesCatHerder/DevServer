CREATE TABLE [BR].[Tempus_ctDNA_3_4] (
    [Filename]                                              NVARCHAR (255) NULL,
    [schemaVersion]                                         NVARCHAR (50)  NULL,
    [order_accessionId]                                     NVARCHAR (100) NULL,
    [ctDNA]                                                 NVARCHAR (MAX) NULL,
    [ctDNATumorFraction_code]                               NVARCHAR (255) NULL,
    [ctDNATumorFraction_quantity_amount]                    NVARCHAR (255) NULL,
    [ctDNATumorFraction_quantity_code]                      NVARCHAR (255) NULL,
    [ctDNATumorFraction_quantity_comparator]                NVARCHAR (255) NULL,
    [ctDNATumorFraction_quantity_comparator_code]           NVARCHAR (255) NULL,
    [ctDNATumorFraction_quantity_comparator_display]        NVARCHAR (255) NULL,
    [ctDNATumorFraction_quantity_comparator_system]         NVARCHAR (255) NULL,
    [ctDNATumorFraction_quantity_system]                    NVARCHAR (255) NULL,
    [ctDNATumorFraction_quantity_unitOfMeasurement_code]    NVARCHAR (255) NULL,
    [ctDNATumorFraction_quantity_unitOfMeasurement_display] NVARCHAR (255) NULL,
    [ctDNATumorFraction_quantity_unitOfMeasurement_system]  NVARCHAR (255) NULL,
    [ctDNATumorFraction_system]                             NVARCHAR (255) NULL,
    [ctDNA_disclaimer]                                      NVARCHAR (MAX) NULL,
    [ingested_at]                                           DATETIME       NULL
);

