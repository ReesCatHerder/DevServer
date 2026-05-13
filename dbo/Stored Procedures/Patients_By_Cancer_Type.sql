
Create PROCEDURE [dbo].[Patients_By_Cancer_Type]
	-- Add the parameters for the stored procedure here
AS
BEGIN

Select Cancer_Name, Cancer_Type, Count (Distinct MDW_PatientID) as Pat_Count
FROM MDW_Patient_Cancer
Group by Cancer_Name, Cancer_Type

END
