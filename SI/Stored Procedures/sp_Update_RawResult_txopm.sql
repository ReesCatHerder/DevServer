


-- =============================================
-- Author:		Srithaj
-- Create date: 3/9/2026
-- Description:	This stored proc updates the rawResult_txopm in MDW_std_<LabName> table
--				Input parameter - labname
--
-- =============================================
CREATE PROCEDURE [SI].[sp_Update_RawResult_txopm] 
	@labName  VARCHAR(500)
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	if @labName = 'CARIS' 
	BEGIN
		update [MDW].[SI].[MDW_Std_Caris]
		set RawResult_txopm = 
			case when rawresult like '%Equivocal%' 
				then 'Equivocal'
			when rawresult like '%Indeterminate%' OR rawresult like '%unknown%' OR rawresult like '%undetermined%' OR rawresult like '%Inconclusive%'
				then 'Inconclusive'
			when rawresult like '%See below%' or rawresult like '%See comment%' or rawresult like '%See note%' OR rawresult like 'Other' 
				then 'Other'
--			when Biomarker in ('HLA-A','HLA-B','HLA-C') and (rawresult is null or rawresult = '') 
--				then 'detected'
			when (Biomarker ='HLA-A' and rawresult like 'A*%') OR (Biomarker ='HLA-B' and rawresult like 'B*%') OR (Biomarker ='HLA-C' and rawresult like 'C*%')
				then 'detected'
			when rawresult is null or rawresult = '' 
				then 'Not detected'
			when rawresult like '%below threshold%' OR rawresult like '%intact nuclear%' OR rawresult like '%no change%' 
				OR rawresult like '%no hybrid%' OR rawresult like '%no result%' OR rawresult like '%no reportable%' 
				OR rawresult like '%not detected%' OR rawresult like '%not amplified%' OR rawresult like '%not informative%'
				OR rawresult like '%not methylated%' OR rawresult like 'normal' OR rawresult like '%proficient%'
				OR rawresult like '%stable%' OR rawresult like '%absent%' OR rawresult like '%negative%' OR rawresult like 'N/A'  
				OR rawresult like '%low coverage amplicon%'  OR rawresult like '%unmethylated%'  OR rawresult like 'notdetected'
				OR rawresult like 'wild%type%'
			then 'Not Detected'
			when rawresult like '%canceled%' OR rawresult like '%Insufficient Tumor%' OR rawresult like '%Quality Not Sufficient%'
				OR rawresult like '%not performed%' OR rawresult like '%QNS' OR rawresult like 'TNP' OR rawresult like '%Technical Issues%' 
				OR rawresult like '%tumor depletion%' 
			then 'Test Not Performed'
			when rawresult like '%abnormal%' OR rawresult like '%above threshold%' OR rawresult like '%Aneuploidy%' 
				OR rawresult like '%benign%' OR rawresult like 'c.%' OR rawresult like '%deficient%' OR rawresult like 'Mutated%'
				OR rawresult like '%variant of unknown significance%' OR rawresult like '%detected%' OR rawresult like '%exon%'
				OR rawresult like '%fusion%' OR rawresult like '%high%' OR rawresult like 'p.%' OR rawresult like 'positive%'
				OR rawresult like '%G1%' OR rawresult like '%HER2/CEP17%' OR rawresult like '%methylated%' 
				OR rawresult like '%pathogenic%' OR rawresult like '%low%' OR rawresult like '%partially absent%' 
				OR rawresult like '%potentially actionable variants%' OR rawresult like '%present%' OR rawresult like '%risk allele%'
				OR rawresult like '%somatic%' OR rawresult like '%VUS%' OR rawresult like '%MSI-high%' OR rawresult like '%MSI-low%'
				OR rawresult like '%over%' OR rawresult like '%present%' OR rawresult like '%Q61%' OR rawresult like '%unclassifiedVD%'
				OR rawresult like '%under%' OR rawresult like '%V600E%' OR rawresult like '%variant of uncertain significance%' 
			then 'Detected'
			when PATINDEX('%[^0-9]%', rawresult) > 1 and TRY_CONVERT(int, LEFT(rawresult, PATINDEX('%[^0-9.]%', rawresult) - 1)) = 0
				then 'Not detected'
			when PATINDEX('%[^0-9]%', rawresult) > 1 and TRY_CONVERT(FLOAT, LEFT(rawresult, PATINDEX('%[^0-9.]%', rawresult) - 1)) > 0.0 
				then 'Detected' 
			else null end
		where RawResult_txopm is null;
	END
	else if @labName = 'Guardant' 
	BEGIN
		update [MDW].[SI].[MDW_Std_Guardant]
		set RawResult_txopm = 
			case when rawresult like '%false' 
				then 'Not Detected'
			when rawresult like '%Equivocal%' 
				then 'Equivocal'
			when rawresult like '%Indeterminate%' OR rawresult like '%unknown%' OR rawresult like '%undetermined%' OR rawresult like '%Inconclusive%'
				then 'Inconclusive'
			when rawresult like '%See below%' or rawresult like '%See comment%' or rawresult like '%See note%' OR rawresult like 'Other' 
				then 'Other'
			when rawresult is null or rawresult = '' 
				then 'Not detected'
			when PATINDEX('%[^0-9]%', rawresult) > 1 and TRY_CONVERT(int, LEFT(rawresult, PATINDEX('%[^0-9.]%', rawresult) - 1)) = 0
				then 'Not detected'
			when PATINDEX('%[^0-9]%', rawresult) > 1 and TRY_CONVERT(FLOAT, LEFT(rawresult, PATINDEX('%[^0-9.]%', rawresult) - 1)) > 0.0 
				then 'Detected' 
			when rawresult like '%true' 
				then 'Detected'
			else null end
		where RawResult_txopm is null;
	END
	else if @labName = 'Tempus' 
	BEGIN
		update [MDW].[SI].[MDW_Std_Tempus]
		set RawResult_txopm = 
			case when rawresult like '%Equivocal%' 
				then 'Equivocal'
			when rawresult like '%Indeterminate%' OR rawresult like '%unknown%' OR rawresult like '%undetermined%' OR rawresult like '%Inconclusive%'
				then 'Inconclusive'
			when rawresult like '%See below%' or rawresult like '%See comment%' or rawresult like '%See note%' OR rawresult like 'Other' 
				then 'Other'
			when (Biomarker ='HLA-A' and rawresult like 'A*%') OR (Biomarker ='HLA-B' and rawresult like 'B*%') OR (Biomarker ='HLA-C' and rawresult like 'C*%')
				then 'detected'
			when rawresult is null or rawresult = '' 
				then 'Not detected'
			when rawresult like '%below threshold%' OR rawresult like '%intact nuclear%' OR rawresult like '%no change%' 
				OR rawresult like '%no hybrid%' OR rawresult like '%no result%' OR rawresult like '%no reportable%' 
				OR rawresult like '%not detected%' OR rawresult like '%not amplified%' OR rawresult like '%not informative%'
				OR rawresult like '%not methylated%' OR rawresult like 'normal' OR rawresult like '%proficient%'
				OR rawresult like '%stable%' OR rawresult like '%absent%' OR rawresult like '%negative%' OR rawresult like 'N/A'  
				OR rawresult like '%low coverage amplicon%'  OR rawresult like '%unmethylated%'  OR rawresult like 'notdetected'
				OR rawresult like 'wild%type%'
			then 'Not Detected'
			when rawresult like '%canceled%' OR rawresult like '%Insufficient Tumor%' OR rawresult like '%Quality Not Sufficient%'
				OR rawresult like '%not performed%' OR rawresult like '%QNS' OR rawresult like 'TNP' OR rawresult like '%Technical Issues%' 
				OR rawresult like '%tumor depletion%' 
			then 'Test Not Performed'
			when PATINDEX('%[^0-9]%', rawresult) > 1 and TRY_CONVERT(int, LEFT(rawresult, PATINDEX('%[^0-9.]%', rawresult) - 1)) = 0
				then 'Not detected'
			when rawresult like '%abnormal%' OR rawresult like '%above threshold%' OR rawresult like '%Aneuploidy%' 
				OR rawresult like '%benign%' OR rawresult like 'c.%' OR rawresult like '%deficient%' OR rawresult like 'Mutated%'
				OR rawresult like '%variant of unknown significance%' OR rawresult like '%detected%' OR rawresult like '%exon%'
				OR rawresult like '%fusion%' OR rawresult like '%high%' OR rawresult like 'p.%' OR rawresult like 'positive%'
				OR rawresult like '%G1%' OR rawresult like '%HER2/CEP17%' OR rawresult like '%methylated%' 
				OR rawresult like '%pathogenic%' OR rawresult like '%low%' OR rawresult like '%partially absent%' 
				OR rawresult like '%potentially actionable variants%' OR rawresult like '%present%' OR rawresult like '%risk allele%'
				OR rawresult like '%somatic%' OR rawresult like '%VUS%' OR rawresult like '%MSI-high%' OR rawresult like '%MSI-low%'
				OR rawresult like '%over%' OR rawresult like '%present%' OR rawresult like '%Q61%' OR rawresult like '%unclassifiedVD%'
				OR rawresult like '%under%' OR rawresult like '%V600E%' OR rawresult like '%variant of uncertain significance%' 
			then 'Detected'
			when PATINDEX('%[^0-9]%', rawresult) > 1 and TRY_CONVERT(FLOAT, LEFT(rawresult, PATINDEX('%[^0-9.]%', rawresult) - 1)) > 0.0 
				then 'Detected' 
			else null end
		where RawResult_txopm is null;
	End

END
