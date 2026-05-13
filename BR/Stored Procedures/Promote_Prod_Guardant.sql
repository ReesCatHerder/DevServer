


CREATE proc [BR].[Promote_Prod_Guardant]
as

BEGIN

/*
Created By: Rees
Created Date: 2/3/2026
Description: Promotes the Guardant Tables after validation to Silver.

*/
Select 
xRPTID, AccessionID, Report_Revision_Date, ROW_NUMBER() OVER (Partition by AccessionID Order by Report_Revision_Date DESC) Row#
Into #TargetRPTs
from br.Guardant_Report_Table

Delete
fROM #TargetRPTs where Row#>1

Truncate Table si.guardant_biomarkers
Truncate Table si.guardant_clinical_Trials
Truncate Table si.guardant_gene
Truncate Table si.Guardant_Report_Definition
Truncate Table si.Guardant_Report_References
Truncate Table si.Guardant_Report_Table
Truncate Table si.Guardant_Therapy_Treatment
Truncate Table si.Guardant_trm_data

INSERT INTO si.Guardant_biomarkers select b.* from br.guardant_Biomarkers b inner join #TargetRPTs T on b.xRptID=T.xRPTID
INSERT INTO si.Guardant_Clinical_Trials select b.* from br.Guardant_clinical_Trials b inner join #TargetRPTs T on b.xRptID=T.xRPTID
INSERT INTO si.Guardant_Gene Select b.* from br.guardant_Gene b inner join #TargetRPTs T on b.xRptID=T.xRPTID
INSERT INTO si.Guardant_Report_Definition select b.* from br.guardant_Report_Definition b inner join #TargetRPTs T on b.xRptID=T.xRPTID
INSERT INTO si.Guardant_Report_References Select b.* from br.guardant_Report_References b inner join #TargetRPTs T on b.xRptID=T.xRPTID
INSERT INTO si.Guardant_Report_table Select b.* from br.Guardant_Report_Table b inner join #TargetRPTs T on b.xRptID=T.xRPTID where not (Pat_FirstName is null or Pat_FirstName='' or Pat_LastName is null or Pat_LastName = '' or Pat_DOB is null or Pat_DOB ='' or b.AccessionID is null or b.AccessionID='') 
INSERT INTO si.Guardant_Therapy_Treatment select b.* from br.Guardant_Therapy_Treatment b inner join #TargetRPTs T on b.xRptID=T.xRPTID
INSERT INTO si.Guardant_trm_Data select b.* from br.guardant_trm_Data b inner join #TargetRPTs T on b.xRptID=T.xRPTID

END