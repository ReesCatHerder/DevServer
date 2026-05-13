-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [BR].[Validation_GreatDB]

AS
BEGIN
truncate table MDW.br.err_GreatDB_appointment
truncate table MDW.br.err_GreatDB_Completedappointment 
truncate table MDW.br.err_GreatDB_CompletedGoldenappointment
truncate table MDW.br.err_GreatDB_GeneticTest
truncate table MDW.br.err_GreatDB_goldenappointment
truncate table MDW.br.err_GreatDB_RelativeDisease
truncate table MDW.br.err_GreatDB_RiskData

--Validate Appointment
INSERT INTO br.err_GreatDB_appointment select distinct  bra.*, 'I' as InfoOrCrit, 'Null Dates', NULL, NULL from br.GreatDB_Appointment bra
where dob is null 
or riskdatastarted is null 
or riskdatacompleted is null 
or SurveyStart is null
or SurveyEnd is null
INSERT INTO br.err_GreatDB_appointment select bra.*, 'I' as InfoOrCrit, 'No AccessionNumber', NULL, NULL from br.GreatDB_Appointment bra
where AccessionNumber is null 


--Validate CompletedAppointment
INSERT INTO br.err_GreatDB_Completedappointment select distinct  bra.*, 'I' as InfoOrCrit, 'Null Dates', NULL, NULL from br.GreatDB_CompletedAppointment bra
where dob is null 
or riskdatastarted is null 
or riskdatacompleted is null 
or SurveyStart is null
or SurveyEnd is null
INSERT INTO br.err_GreatDB_Completedappointment select bra.* , 'I' as InfoOrCrit, 'No AccessionNumber', NULL, NULL from br.GreatDB_CompletedAppointment bra
where AccessionNumber is null 

--Validate CompletedGoldenAppointment
INSERT INTO br.err_GreatDB_CompletedGoldenappointment select distinct  bra.*, 'I' as InfoOrCrit, 'Null Dates', NULL, NULL from br.GreatDB_CompletedGoldenAppointment bra
where dob is null 
or riskdatastarted is null 
or riskdatacompleted is null 
or SurveyStart is null
or SurveyEnd is null
INSERT INTO br.err_GreatDB_CompletedGoldenappointment select bra.* , 'I' as InfoOrCrit, 'No AccessionNumber', NULL, NULL from br.GreatDB_CompletedGoldenAppointment bra
where AccessionNumber is null 

--Validate GeneticTest
INSERT INTO br.err_GreatDB_GeneticTest select distinct  bra.*, 'I' as InfoOrCrit, 'Null Testdate', NULL, NULL from br.GreatDB_GeneticTest bra
where testdate is null 

--Validate GeneticTestGene
INSERT INTO br.err_GreatDB_GeneticTestGene select distinct  bra.*, 'I' as InfoOrCrit, 'Null Testdate', NULL, NULL from br.GreatDB_GeneticTestGene bra
where testdate is null 

--Validate GoldenAppointment
INSERT INTO br.err_GreatDB_goldenappointment select distinct  bra.*, 'I' as InfoOrCrit, 'Null Dates', NULL, NULL from br.GreatDB_GoldenAppointment bra
where dob is null 
or riskDataStarted is null 
or riskdatacompleted is null 
or SurveyStart is null
or SurveyEnd is null
INSERT INTO br.err_GreatDB_Goldenappointment select bra.*, 'I' as InfoOrCrit, 'No AccessionNumber', NULL, NULL from br.GreatDB_GoldenAppointment bra
where AccessionNumber is null 

--Validate RelativeDisease
INSERT INTO br.err_GreatDB_RelativeDisease select distinct  bra.*, 'I' as InfoOrCrit, 'Non Numeric Values', NULL, NULL from br.GreatDB_RelativeDisease bra
where isnumeric(diagnosismonth)=0
or isnumeric(diagnosisyear)=0
or isnumeric(PMS2Absent)=0
or isnumeric(MSH2Absent)=0
or isnumeric(MSH6Absent)=0
or isnumeric(MLH1Absent)=0

--Validate RiskData
INSERT INTO br.err_GreatDB_RiskData select distinct  bra.*, 'I' as InfoOrCrit, 'Non Numeric Values', NULL, NULL from br.GreatDB_RiskData bra
where isnumeric(HeightInches)=0
or isnumeric(WeightPounds)=0
or isnumeric(BMI)=0
or isnumeric(timespregnant)=0
or isnumeric(numchildren)=0
or isnumeric(agefirstchildborn)=0
or isnumeric(HormoneUseYears)=0
or isnumeric(HormoneYearsSinceLastUse)=0
or isnumeric(BreastCancer)=0
or isnumeric(BreastCancerAge)=0
or isnumeric(OvarianCancer)=0
or isnumeric(Colorectalendoutercancerage)=0
or isnumeric(birthcontrolage)=0
or isnumeric(birthcontrolyears)=0
or isnumeric(breastbiopsies)=0
or isnumeric(numyearssmokedcigarettes)=0
or isnumeric(breastdensityvolpara)=0
or isnumeric(breastdensityVas)=0
or isnumeric(brcaProScore)=0
or isnumeric(myriadscore)=0
or isnumeric(tcScore)=0
or isnumeric(tc7Score)=0
or isnumeric(tc8Score)=0
or isnumeric(ClausLifetimeScore)=0
or isnumeric(gailFiveYearScore)=0
or isnumeric(gailLifetimeScore)=0
or isnumeric(brcaProLifetimeScore)=0
or isnumeric(tcLifetimeScore)=0
or isnumeric(tc7LifetimeScore)=0
or isnumeric(tc8LifetimeScore)=0
or isnumeric(mmrProScore)=0
or isnumeric(premmscore)=0
or isnumeric(nccnHBOC)=0
or isnumeric(nccnLynch)=0
or isnumeric(highRiskBRCA)=0
or isnumeric(highRiskLynch)=0
or isnumeric(highRiskBreastCancer)=0
or isnumeric(moderateriskbreastcancer)=0

END
