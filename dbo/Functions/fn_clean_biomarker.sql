
CREATE FUNCTION [dbo].[fn_clean_biomarker] (@name NVARCHAR(255))
RETURNS NVARCHAR(255)
AS
BEGIN
    SET @name = LOWER(@name);
    SET @name = REPLACE(@name, ' status', '');
    SET @name = REPLACE(@name, ' result', '');
    SET @name = REPLACE(@name, ' value', '');
    SET @name = REPLACE(@name, ' test result', '');
    SET @name = REPLACE(@name, ' gene', '');
    SET @name = REPLACE(@name, ' mutation', '');
    SET @name = REPLACE(@name, ' rearrangement', '');
    SET @name = REPLACE(@name, ' expression', '');
    SET @name = REPLACE(@name, ' testing', '');
    SET @name = REPLACE(@name, ' test', '');
    SET @name = REPLACE(@name, ' panel', '');
    SET @name = REPLACE(@name, ' overexpression', '');
    SET @name = REPLACE(@name, ' translocation', '');
    SET @name = REPLACE(@name, ' by ihc', '');
    SET @name = REPLACE(@name, ' by ish', '');
    SET @name = REPLACE(@name, ' via ngs', '');
    SET @name = REPLACE(@name, ' via ish', '');
    SET @name = REPLACE(@name, ' via ngs, ish, etc.', '');
    SET @name = REPLACE(@name, ' via ish, ngs, etc.', '');
    SET @name = REPLACE(@name, '(fish)', '');
    SET @name = REPLACE(@name, '(cps)', '');
    SET @name = REPLACE(@name, '(her2)', '');
    SET @name = REPLACE(@name, '(folate receptor alpha)', '');
    SET @name = REPLACE(@name, '(estrogen receptor 1)', '');
    SET @name = REPLACE(@name, '[apl subtype]', '');
    SET @name = REPLACE(@name, '[mlt3-mll]', '');
    SET @name = REPLACE(@name, '[pml-rara]', '');
    SET @name = REPLACE(@name, '[ews and erg]', '');
    SET @name = REPLACE(@name, '[ews and fli-1]', '');
    SET @name = REPLACE(@name, '[tel-aml1 gene]', '');
    SET @name = REPLACE(@name, '[mlt3-mll]', '');
    RETURN LTRIM(RTRIM(@name));
END
