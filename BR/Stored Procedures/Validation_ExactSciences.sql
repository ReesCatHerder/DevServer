



CREATE proc [BR].[Validation_ExactSciences]
as
INSERT INTO br.err_ExactSciences_CSV
Select *,'C' as InfoOrCrit, 'Missing Key element (Lname, FName, DOB)' as ErrDesc, Cast(getdate() as date) as ReportedDate from br.ExactSciences_CSV
Where ([Patient - First Name] IS NULL or [Patient - First Name] = '' or [Patient - Last Name] IS NULL or [Patient - Last Name] = ''
Or [Patient - Date Of Birth] IS NULL or Cast([Patient - Date Of Birth] as Date)<'1/2/1900') and Loaded_date>(Select Max(Loaded_date) from br.Err_ExactSciences_CSV)

INSERT INTO br.err_ExactSciences_CSV
Select *,'I' as InfoOrCrit, 'Bad Dates' as ErrDesc, Cast(getdate() as date) as ReportedDate from br.ExactSciences_CSV
Where (isdate([Order Start Date])=0 or isdate([Test Delivered Date])=0) and Loaded_date>(Select Max(Loaded_date) from br.Err_ExactSciences_CSV)

INSERT INTO br.Err_ExactSciences_Json
Select *, 'C' as InfoOrCrit, 'Missing Key Element (name, dob)' as ErrDesc, Cast(Getdate() as date) as ReportedDate from br.ExactSciences_Json
Where (PatientName is null or PatientName='' or DOB <'1/2/1900') and Loaddate>(Select Max(Loaddate) from br.Err_ExactSciences_json)

INSERT INTO br.Err_ExactSciences_Json
Select *,'I' as InfoOrCrit, 'Bad Dates' as ErrDesc, Cast(getdate() as date) as ReportedDate from br.ExactSciences_Json
Where (ReceivedDate<'1/2/1900' or ReportDate<'1/2/1900') and Loaddate>(Select Max(LoadDate) from br.Err_ExactSciences_json)
