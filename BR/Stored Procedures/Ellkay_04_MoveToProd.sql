


-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [BR].[Ellkay_04_MoveToProd]


AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
truncate table  	si.ellkay_RptPatient
truncate table  	si.ellkay_Result
truncate table  	si.ellkay_RptTest
truncate table  	si.ellkay_LabReport
truncate table  	si.ellkay_Orders
truncate table  	si.ellkay_LabAccession
truncate table  	si.ellkay_Result_Comment
truncate table  	si.ellkay_ResultDetail
truncate table  	si.ellkay_ResultAdditionalValues
truncate table  	si.ellkay_RptPhys 
truncate table  	si.ellkay_Location
truncate table  	si.ellkay_Lab_Facility_Code

insert  into si.ellkay_RptPatient
SELECT 
    PatientID,  -- No logic applied to *ID columns
    CASE WHEN Street1 IS NULL THEN '' ELSE Street1 END AS Street1,
    CASE WHEN Street2 IS NULL THEN '' ELSE Street2 END AS Street2,
    CASE WHEN City IS NULL THEN '' ELSE City END AS City,
    CASE WHEN State IS NULL THEN '' ELSE State END AS State,
    CASE WHEN Zip IS NULL THEN '' ELSE Zip END AS Zip,
    CASE WHEN Country IS NULL THEN '' ELSE Country END AS Country,
    CASE WHEN AddressType IS NULL THEN '' ELSE AddressType END AS AddressType,
    CASE WHEN County IS NULL THEN '' ELSE County END AS County,
    RptPatientID,  -- No logic applied to *ID columns
    PracticeID,  -- No logic applied to *ID columns
    CASE WHEN LastName IS NULL THEN '' ELSE LastName END AS LastName,
    CASE WHEN FirstName IS NULL THEN '' ELSE FirstName END AS FirstName,
    CASE WHEN MidName IS NULL THEN '' ELSE MidName END AS MidName,
    CASE WHEN NameType IS NULL THEN '' ELSE NameType END AS NameType,
    CASE WHEN Gender IS NULL THEN '' ELSE Gender END AS Gender,
    CASE WHEN BirthDate IS NULL THEN '1900-01-01 00:00:00.000' ELSE BirthDate END AS BirthDate,  -- Apply default date logic
    CASE WHEN SocSec IS NULL THEN '' ELSE SocSec END AS SocSec,
    CASE WHEN Patient_No IS NULL THEN '' ELSE Patient_No END AS Patient_No,
    CASE WHEN Room_No IS NULL THEN '' ELSE Room_No END AS Room_No,
    LabID,  -- No logic applied to *ID columns
    CASE WHEN Phone IS NULL THEN '' ELSE Phone END AS Phone,
    CASE WHEN ExceptionFlag IS NULL THEN '' ELSE ExceptionFlag END AS ExceptionFlag,
    ExceptionID,  -- No logic applied to *ID columns
    CASE WHEN AltCode1 IS NULL THEN '' ELSE AltCode1 END AS AltCode1,
    CASE WHEN AltCode2 IS NULL THEN '' ELSE AltCode2 END AS AltCode2,
    CASE WHEN AltCode3 IS NULL THEN '' ELSE AltCode3 END AS AltCode3,
    CASE WHEN AltCode4 IS NULL THEN '' ELSE AltCode4 END AS AltCode4,
    CASE WHEN Custom1 IS NULL THEN '' ELSE Custom1 END AS Custom1,
    CASE WHEN Custom2 IS NULL THEN '' ELSE Custom2 END AS Custom2,
    CASE WHEN Custom3 IS NULL THEN '' ELSE Custom3 END AS Custom3,
    OIDPatientID,  -- No logic applied to *ID columns
    CASE WHEN MaritalStatus IS NULL THEN '' ELSE MaritalStatus END AS MaritalStatus,
    CASE WHEN EthnicGroup IS NULL THEN '' ELSE EthnicGroup END AS EthnicGroup,
    CASE WHEN Race IS NULL THEN '' ELSE Race END AS Race,
    CASE WHEN PhoneCountryCode IS NULL THEN '' ELSE PhoneCountryCode END AS PhoneCountryCode,
    CASE WHEN WorkPhone IS NULL THEN '' ELSE WorkPhone END AS WorkPhone,
    CASE WHEN WorkPhoneCountryCode IS NULL THEN '' ELSE WorkPhoneCountryCode END AS WorkPhoneCountryCode,
    CASE WHEN Fax IS NULL THEN '' ELSE Fax END AS Fax,
    CASE WHEN FaxCountryCode IS NULL THEN '' ELSE FaxCountryCode END AS FaxCountryCode,
    CASE WHEN MobilePhone IS NULL THEN '' ELSE MobilePhone END AS MobilePhone,
    CASE WHEN MobilePhoneCountryCode IS NULL THEN '' ELSE MobilePhoneCountryCode END AS MobilePhoneCountryCode,
    CASE WHEN GovernmentId IS NULL THEN '' ELSE GovernmentId END AS GovernmentId,
    CASE WHEN GovernmentIdLabel IS NULL THEN '' ELSE GovernmentIdLabel END AS GovernmentIdLabel,
    ETL_date   
FROM 
    BR.Ellkay_RptPatient


	insert into   si.Ellkay_Result
SELECT  
    ResultID, 
    PatientID, 
    LabReportID, 
    RptPatientID, 
    DeptID, 
    RptTestID, 
    PerfLabCode, 
    Pos, 
    Value, 
    AbnormalFlag, 
    Units, 
    Abnormal, 
    Range, 
    PanicFlag, 
    CommentFlag, 
    Status, 
    CreatedDate, 
    CreatedBy, 
    UpdatedDate, 
    UpdatedBy, 
    Deleted, 
    ResultDt, 
    ValueType, 
    PerfLabID, 
    ETL_date  
FROM 
    BR.Ellkay_Result;
	

--truncate table si.Ellkay_RptTest  a
INSERT INTO si.Ellkay_RptTest
select a.DeptID, a.RptTestID, 
a.LabFacilityID, a.TestCode, a.AltCode, a.TestDesc, a.ShortDesc, a.LOINCId, a.TestType,
a.FlowSheetFlag, a.MasterTestID, a.ETL_date, a.Approved_symbol, a.HGNC_Flag from (
SELECT a.DeptID, a.RptTestID, 
a.LabFacilityID, a.TestCode, a.AltCode, a.TestDesc, a.ShortDesc, a.LOINCId, a.TestType,
a.FlowSheetFlag, a.MasterTestID, a.ETL_date, b.Biomarker_HUGO_txopm as Approved_symbol , b.BiomarkerType_txopm as HGNC_Flag
,Row_number() over (partition by rpttestid order by b.BiomarkerType_txopm, b.Biomarker_HUGO_txopm) rn 
FROM     BR.Ellkay_RptTest AS a LEFT OUTER JOIN
                 MDW.Si.ucl_HUGO_Biomarker AS b ON a.TestDesc = b.Biomarker) a  where rn=1

				  
;
INSERT INTO si.Ellkay_LabReport Select *    from br.Ellkay_LabReport;
INSERT INTO si.Ellkay_Orders select *  from br.Ellkay_Orders;
INSERT INTO si.Ellkay_LabAccession Select *   from br.ellkay_LabAccession;
INSERT INTO si.Ellkay_Result_Comment Select *   from br.ellkay_Result_Comment;
INSERT INTO si.Ellkay_ResultDetail Select *   from br.ellkay_ResultDetail;
INSERT INTO si.Ellkay_ResultAdditionalValues Select *  from br.ellkay_ResultAdditionalValues;
INSERT INTO si.Ellkay_RptPhys Select * from br.ellkay_RptPhys;
INSERT INTO si.Ellkay_Location Select *  from br.ellkay_Location;
INSERT INTO si.Ellkay_Lab_Facility_Code select * from br.ellkay_Lab_Facility_Code;






Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.ellkay_RptPatient) where MDW_Source='Ellkay' and TableName='RptPatient' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.ellkay_Result) where MDW_Source='Ellkay' and TableName='Result' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.ellkay_RptTest) where MDW_Source='Ellkay' and TableName='RptTest' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.ellkay_LabReport) where MDW_Source='Ellkay' and TableName='LabReport' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.ellkay_Orders) where MDW_Source='Ellkay' and TableName='Orders' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.Ellkay_LabAccession) where MDW_Source='Ellkay' and TableName='LabAccession' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.Ellkay_Result_Comment) where MDW_Source='Ellkay' and TableName='Result_Comment' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.Ellkay_ResultDetail) where MDW_Source='Ellkay' and TableName='ResultDetail' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.Ellkay_ResultAdditionalValues) where MDW_Source='Ellkay' and TableName='ResultAdditionalValues' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.Ellkay_RptPhys) where MDW_Source='Ellkay' and TableName='RptPhys' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.Ellkay_Location) where MDW_Source='Ellkay' and TableName='Location' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.Ellkay_Lab_Facility_Code) where MDW_Source='Ellkay' and TableName='Lab_Facility_Code' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET Issues='YES' where MDW_Source='Ellkay' and ExpectedValue<>FinalValue and filedate=cast(getdate() as date)

Update br.Ellkay_LastUpdateDate set lastupdatedate = cast(getdate() as date)



END
