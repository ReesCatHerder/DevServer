
CREATE procedure [BR].[Validation_Guardant] as 
Begin

INSERT INTO br.err_guardant_biomarkers
select *,'Missing Accession_ID', 'I',Cast(getdate() as date), NULL From br.guardant_Biomarkers where Accession_ID is null or Accession_ID=''

INSERT INTO br.err_guardant_clinical_trials
select *,'Missing Accession_ID', 'I',Cast(getdate() as date), NULL From br.guardant_clinical_trials where AccessionID is null or AccessionID=''

INSERT INTO br.err_guardant_clinical_trials
select *,'Missing Gene', 'I',Cast(getdate() as date), NULL From br.guardant_clinical_trials where Gene is null or Gene=''

INSERT INTO br.err_guardant_Report_References
select *,'Missing Accession_ID', 'I',Cast(getdate() as date), NULL From br.guardant_Report_References where AccessionID is null or AccessionID=''

INSERT INTO br.err_guardant_report_Table
select *,'Accession ID Missing', 'C',Cast(getdate() as date), NULL From br.Guardant_Report_Table where AccessionID is null or AccessionID=''

INSERT INTO br.err_guardant_report_Table
select *,'First Name Missing', 'C',Cast(getdate() as date), NULL From br.Guardant_Report_Table where Pat_FirstName is null or Pat_FirstName=''

INSERT INTO br.err_guardant_report_Table
select *,'Last Name Missing', 'C',Cast(getdate() as date), NULL From br.Guardant_Report_Table where Pat_LastName is null or Pat_LastName=''

INSERT INTO br.err_guardant_report_Table
select *,'DOB Missing', 'C',Cast(getdate() as date), NULL From br.Guardant_Report_Table where Pat_DOB is null or Pat_DOB=''

UPDATE br.Guardant_Report_Table set pat_DOB = try_cast(pat_DOB as Date)
UPDATE br.Guardant_Report_Table set Accession_Date = try_cast(Accession_Date as Date)
UPDATE br.Guardant_Report_Table set Report_Date = try_cast(Report_Date as Date)
UPDATE br.Guardant_Report_Table set Report_Revision_Date = try_cast(Report_Revision_Date as Date)
UPDATE br.Guardant_Report_Table set Collection_Date = try_cast(Collection_Date as Date)
UPDATE br.Guardant_Report_Table set Receive_Date = try_cast(Receive_Date as Date)
UPDATE br.Guardant_Report_Table set Surgery_Date = try_cast(Surgery_Date as Date)
UPDATE br.Guardant_Report_Table set Baseline_Date = try_cast(Baseline_Date as Date)
UPDATE br.Guardant_Report_Table set  ETL_Loaded_At_UTC= try_cast(ETL_Loaded_At_UTC as datetime)

INSERT INTO br.err_guardant_Therapy_Treatment
select *,'Missing Accession_ID', 'I',Cast(getdate() as date), NULL From br.guardant_Therapy_Treatment where AccessionID is null or AccessionID=''

INSERT INTO br.err_guardant_Therapy_Treatment
select *,'Missing Gene', 'I',Cast(getdate() as date), NULL From br.guardant_Therapy_Treatment where Gene is null or Gene=''

INSERT INTO br.err_guardant_trm_Data
select *,'Missing Accession_ID', 'I',Cast(getdate() as date), NULL From br.guardant_trm_Data where AccessionID is null or AccessionID='';

END
