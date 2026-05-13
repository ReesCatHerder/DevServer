

-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [BR].[Ellkay_03_Validate]

AS
BEGIN

--Validate Appointment
INSERT INTO br.err_ellkay_RptPatient select distinct  bra.*, 'I' as InfoOrCrit, 'BirthDate null' as ErDescription, NULL, NULL
  from br.ellkay_RptPatient bra
where BirthDate is null 

INSERT INTO br.err_ellkay_RptPatient select distinct  bra.*, 'I' as InfoOrCrit, 'Patient demographics null' as ErDescription, NULL, NULL
  from br.ellkay_RptPatient bra
where Patient_No is null or len(Patient_No)=0 or LastName is null or len(LastName)=0
or FirstName is null or len(FirstName)=0


INSERT INTO br.err_ellkay_Result select distinct  bra.*, 'I' as InfoOrCrit, cast('null dates ' as varchar(200))  as ErDescription, NULL, NULL
 from br.ellkay_Result bra
where CreatedDate is null or ResultDt is null


INSERT INTO br.err_ellkay_Result select distinct  bra.*, 'I' as InfoOrCrit, cast('null Result' as varchar(200))  as ErDescription, NULL, NULL
 from br.ellkay_Result bra
where  value is null


INSERT INTO br.err_ellkay_RptTest select distinct  bra.*, 'I' as InfoOrCrit, cast('null  TestDesc or TestType' as varchar(200))  as ErDescription, NULL, NULL
 from br.ellkay_RptTest bra
where TestDesc is null or TestType is null


INSERT INTO br.err_ellkay_LabReport select distinct  bra.*, 'I' as InfoOrCrit, cast('null  AccessionNum' as varchar(200))  as ErDescription, NULL, NULL
   from br.Ellkay_LabReport bra
where  AccessionNum is null

INSERT INTO br.err_ellkay_LabReport select distinct  bra.*, 'I' as InfoOrCrit, cast('null  AccessionNum' as varchar(200))  as ErDescription, NULL, NULL
   from br.Ellkay_LabReport bra
where  SpecimenSource is null or len(SpecimenSource)=0


INSERT INTO br.err_ellkay_Orders select distinct  bra.*, 'I' as InfoOrCrit, cast('null  dates' as varchar(200))  as ErDescription, NULL, NULL
   from br.Ellkay_Orders bra
where  CreatedDate  is null or OrderDate is null or ReceivedDate  is null

INSERT INTO br.err_ellkay_Orders select distinct  bra.*, 'I' as InfoOrCrit, cast('null  OrderNum or OrderingMD' as varchar(200))  as ErDescription, NULL, NULL
   from br.Ellkay_Orders bra
where   OrderNum  is null or  OrderingMD is null



INSERT INTO br.err_ellkay_labaccession select distinct  bra.*, 'I' as InfoOrCrit, cast('null  AccessionNum or OrderNum' as varchar(200))  as ErDescription, NULL, NULL
  from br.Ellkay_labaccession bra
where   OrderNum  is null or  AccessionNum is null



INSERT INTO br.err_ellkay_labaccession select distinct  bra.*, 'I' as InfoOrCrit, cast('null CollectionDt' as varchar(200))  as ErDescription, NULL, NULL
  from br.Ellkay_labaccession bra
where   CollectionDt  is null 


INSERT INTO br.err_ellkay_Result_Comment select distinct  bra.*, 'I' as InfoOrCrit, cast('null CommentText1' as varchar(200))  as ErDescription, NULL, NULL
 from br.Ellkay_Result_Comment bra
where   CommentText1  is null or len(CommentText1)=0


INSERT INTO br.err_ellkay_ResultDetail  select distinct  bra.*, 'I' as InfoOrCrit, cast('null ResultDt' as varchar(200))  as ErDescription, NULL, NULL
 from br.Ellkay_ResultDetail  bra
where   ResultDt  is null


INSERT INTO br.err_ellkay_ResultDetail  select distinct  bra.*, 'I' as InfoOrCrit, cast('null ResultDt' as varchar(200))  as ErDescription, NULL, NULL
 from br.Ellkay_ResultDetail  bra
where   ResultDt  is null



INSERT INTO br.err_ellkay_ResultDetail  select distinct  bra.*, 'I' as InfoOrCrit, cast('null value' as varchar(200))  as ErDescription, NULL, NULL
 from br.Ellkay_ResultDetail  bra
where   Value  is null or len(Value)=0


INSERT INTO br.err_ellkay_ResultAdditionalValues  select distinct  bra.*, 'I' as InfoOrCrit, cast('null value' as varchar(200))  as ErDescription, NULL, NULL
 from br.Ellkay_ResultAdditionalValues bra
where   Value  is null or len(Value)=0


INSERT INTO br.err_ellkay_ResultAdditionalValues  select distinct  bra.*, 'I' as InfoOrCrit, cast('null [Key]' as varchar(200))  as ErDescription , NULL, NULL
 from br.Ellkay_ResultAdditionalValues bra
where   [Key]  is null or len([Key])=0


INSERT INTO br.err_ellkay_ResultAdditionalValues  select distinct  bra.*, 'I' as InfoOrCrit, cast('null [Key]' as varchar(200))  as ErDescription, NULL, NULL
 from br.Ellkay_ResultAdditionalValues bra
where   [Key]  is null or len([Key])=0


INSERT INTO br.err_ellkay_RptPhys  select distinct  bra.*, 'I' as InfoOrCrit, cast('null [Name]' as varchar(200))  as ErDescription, NULL, NULL
 from br.Ellkay_RptPhys bra
where   [Name]  is null or len([Name])=0


INSERT INTO br.err_ellkay_RptPhys  select distinct  bra.*, 'I' as InfoOrCrit, cast('null [code]' as varchar(200))  as ErDescription, NULL, NULL
 from br.Ellkay_RptPhys bra
where   code  is null or len(code)=0


INSERT INTO br.err_ellkay_RptPhys  select distinct  bra.*, 'I' as InfoOrCrit, cast('null [code]' as varchar(200))  as ErDescription, NULL, NULL
 from br.Ellkay_RptPhys bra
where   code  is null or len(code)=0


INSERT INTO br.err_ellkay_RptPhys  select distinct  bra.*, 'I' as InfoOrCrit, cast('null FirstName' as varchar(200))  as ErDescription, NULL, NULL
 from br.Ellkay_RptPhys bra
where   FirstName  is null or len(FirstName)=0


INSERT INTO br.err_ellkay_Lab_Facility_Code  select distinct  bra.*, 'I' as InfoOrCrit, cast('null facility' as varchar(200))  as ErDescription, NULL, NULL
  from br.Ellkay_Lab_Facility_Code bra
where   facility  is null or len(facility)=0


INSERT INTO br.err_ellkay_Lab_Facility_Code  select distinct  bra.*, 'I' as InfoOrCrit, cast('null addr1' as varchar(200))  as ErDescription, NULL, NULL
  from br.Ellkay_Lab_Facility_Code bra
where   addr1  is null or len(addr1)=0

INSERT INTO br.err_ellkay_Lab_Facility_Code  select distinct  bra.*, 'I' as InfoOrCrit, cast('null ZipCode' as varchar(200))  as ErDescription, NULL, NULL
  from br.Ellkay_Lab_Facility_Code bra
where   ZipCode  is null or len(ZipCode)=0

INSERT INTO br.err_ellkay_Lab_Facility_Code  select distinct  bra.*, 'I' as InfoOrCrit, cast('null City' as varchar(200))  as ErDescription, NULL, NULL
  from br.Ellkay_Lab_Facility_Code bra
where   City  is null or len(City)=0


INSERT INTO br.err_ellkay_Lab_Facility_Code  select distinct  bra.*, 'I' as InfoOrCrit, cast('null [state]' as varchar(200))  as ErDescription, NULL, NULL
  from br.Ellkay_Lab_Facility_Code bra
where   [state]  is null or len([state])=0


INSERT INTO br.err_ellkay_Location  select distinct  bra.*, 'I' as InfoOrCrit, cast('null [state]' as varchar(200))  as ErDescription, NULL, NULL
  from br.Ellkay_Location bra
where   [state]  is null or len([state])=0


INSERT INTO br.err_ellkay_Location  select distinct  bra.*, 'I' as InfoOrCrit, cast('null City' as varchar(200))  as ErDescription, NULL, NULL
  from br.Ellkay_Location bra
where   City  is null or len(City)=0


INSERT INTO br.err_ellkay_Location  select distinct  bra.*, 'I' as InfoOrCrit, cast('null Zip' as varchar(200))  as ErDescription, NULL, NULL
  from br.Ellkay_Location bra
where   Zip  is null or len(Zip)=0

INSERT INTO br.err_ellkay_Location  select distinct  bra.*, 'I' as InfoOrCrit, cast('null Street1' as varchar(200))  as ErDescription, NULL, NULL
  from br.Ellkay_Location bra
where   Street1  is null or len(Street1)=0


INSERT INTO br.err_ellkay_Location  select distinct  bra.*, 'I' as InfoOrCrit, cast('null [name]' as varchar(200))  as ErDescription, NULL, NULL
  from br.Ellkay_Location bra
where   [name]  is null or len([name])=0










end











