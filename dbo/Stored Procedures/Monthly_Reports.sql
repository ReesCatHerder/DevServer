
CREATE PROCEDURE [dbo].[Monthly_Reports] (@StartDate date, @BioMarker varchar(50), @QuestionNo INT)
	-- Add the parameters for the stored procedure here
AS
BEGIN
SET @StartDate = CASE WHEN @STARTDATE=CAST(GETDATE() AS DATE) THEN '1/1/1900' ELSE @STARTDATE END

Set @BioMarker = CASE when @BioMarker is null or @BioMarker = '' Then '' Else @BioMarker END

--Question 1: Total Patients
IF @QuestionNo=1 or @QuestionNo=6
Begin
Select count(Distinct Patient_MDWID) as PatCountRefLab from MDW_LabTestData
Select count(Distinct IKM_PatientID) as PatCountOntada from MDW_Patient
END


--Question 2: Number of Patients tested and Number of Patient 
IF @QuestionNo=2 or @QuestionNo=6
Begin
Select Biomarker, Count(Distinct Patient_MDWID) as PatCountDetected
From MDW_Resultant_Biomarkers MRB
INNER JOIN MDW_LabTestData ML on MRB.LabTestDataID=ML.LabTestDataID
WHERE (Biomarker=@BioMarker or @BioMarker='') and ML.CollectionDate_Tumor>=@StartDate
and MRB.RawResult_viz_txopm = 'Detected'
Group by Biomarker
Order by Biomarker

Select Biomarker, Count(Distinct Patient_MDWID) as PatCountTested
From MDW_LabTestData ML
INNER JOIN MDW_TestPanel_Lookup MTL on ML.TestName=MTL.Test_PanelName
WHERE (Biomarker=@BioMarker or @BioMarker='') and ML.CollectionDate_Tumor>=@StartDate
Group by Biomarker
Order by Biomarker
End

IF @QuestionNo=3 or @QuestionNo=6
Begin
Select Coalesce(mtl.Comprehensive_Panel, mtl2.Comprehensive_Panel) as Panel_Type, Count(Distinct LabTestDataID) as 'Panels Run'
From MDW_LabTestData ML
left JOIN MDW_TestPanel_Lookup MTL on ML.PanelName=MTL.Test_PanelName
left join MDW_TestPanel_Lookup MTL2 on ML.TestName=MTL2.Test_PanelName
where mtl.Test_PanelName is not null or MTL2.Test_PanelName is not null
--WHERE ML.CollectionDate_Tumor >@StartDate
GROUP By Coalesce(mtl.Comprehensive_Panel, mtl2.Comprehensive_Panel)
ORDER BY Coalesce(mtl.Comprehensive_Panel, mtl2.Comprehensive_Panel)
End

IF @QuestionNo>3
Begin
Select Cancer_Name, Cancer_Type, Count(Distinct MDW_PatientID) as CancerPatientsCount
From MDW_Patient_Cancer 
--WHERE Diagnosis_Date >=@StartDate
GROUP BY Cancer_Name, Cancer_Type
Order by Cancer_Type, Cancer_Name
End

END
