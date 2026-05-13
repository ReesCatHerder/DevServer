CREATE TABLE [BR].[zztempus_fileContent] (
    [fileContentId] UNIQUEIDENTIFIER NOT NULL,
    [fileName]      VARCHAR (255)    NOT NULL,
    [fileSizeBytes] BIGINT           NOT NULL,
    [sha256]        VARBINARY (32)   NOT NULL,
    [md5]           VARBINARY (16)   NOT NULL,
    [fileContent]   IMAGE            NOT NULL,
    [fileText]      TEXT             NULL,
    PRIMARY KEY CLUSTERED ([fileContentId] ASC),
    CHECK ((0)<=[fileSizeBytes]),
    CHECK ((0)<len([fileName])),
    UNIQUE NONCLUSTERED ([fileName] ASC, [fileSizeBytes] ASC, [sha256] ASC, [md5] ASC)
);


GO
CREATE NONCLUSTERED INDEX [index_fileName]
    ON [BR].[zztempus_fileContent]([fileName] ASC);

