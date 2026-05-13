-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE [BR].[GreatDB_04_MoveToProd_remove]


AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

    -- Insert statements for procedure here
Truncate table si.greatdb_appointment
Truncate table si.greatdb_Completedappointment
Truncate table si.greatdb_CompletedGoldenAppointment
Truncate table si.greatdb_Disease
Truncate table si.greatdb_GeneticTest
Truncate table si.greatdb_GeneticTestGene
Truncate table si.greatdb_GoldenAppointment
Truncate table si.greatdb_recommendation
Truncate table si.greatdb_relative
Truncate table si.greatdb_relativedisease
Truncate table si.greatdb_riskdata
Truncate Table si.greatdb_TestPanelGene



INSERT INTO [Si].[GreatDB_Appointment]
           ([apptid]
           ,[unitnum]
           ,[patientName]
           ,[dob]
           ,[gender]
           ,[apptdatetime]
           ,[riskdatastarted]
           ,[riskdatacompleted]
		   ,surveyStart
		   ,surveyEnd
           ,[visitNumber]
           ,[accessionNumber]
           ,[homePhone]
           ,[cellPhone]
           ,[email]
           ,[address1]
           ,[address2]
           ,[city]
           ,[state]
           ,[country]
           ,[clinicID]
           ,[clinicName]
           ,[apptProviderId]
           ,[apptProviderName]
           ,[refProviderId]
           ,[refProviderName]
           ,[assessmentType])

Select 
apptid,
unitnum,
patientname,
case when dob = 'NULL' then '1/1/1900 00:00:00.000' else dob end as dob,
gender,
apptdatetime,
case when riskdatastarted = 'NULL' then '1/1/1900 00:00:00.000' else riskdatastarted end as riskdatastarted,
case when riskdatacompleted = 'NULL' then '1/1/1900 00:00:00.000' else riskdatacompleted end as riskdatacompleted,
case when surveyStart = 'NULL' then '1/1/1900 00:00:00.000' else surveyStart end as surveyStart,
case when surveyEnd = 'NULL' then '1/1/1900 00:00:00.000' else surveyEnd end as surveyEnd,
case when visitnumber = 'NULL' THEN '' else visitnumber end as visitnumber,
case when accessionnumber = 'NULL' THEN '' else accessionnumber end as accessionnumber,
case when homephone = 'NULL' then '' else homephone end as homephone,
case when cellphone = 'NULL' then '' else cellphone end as cellphone,
case when email = 'NULL' then '' else email end as email,
case when address1 = 'NULL' then '' else address1 end as address1,
case when address2 = 'NULL' then '' else address2 end as address2,
case when City = 'NULL' then '' else City end as City,
case when State = 'NULL' then '' else State end as State,
case when Country = 'NULL' then '' else Country end as Country,
case when ClinicID = 'NULL' then 0 else ClinicID end as ClinicID,
case when ClinicName = 'NULL' then '' else ClinicName end as ClinicName,
case when apptproviderid = 'NULL' then '' else apptproviderid end as apptproviderid,
case when apptprovidername = 'NULL' then '' else apptprovidername end as apptprovidername,
case when refproviderid = 'NULL' then '' else refproviderid end as refproviderid,
case when refprovidername = 'NULL' then '' else refprovidername end as refprovidername,
case when assessmenttype = 'NULL' then '' else assessmenttype end as assessmenttype
from br.GreatDB_appointment


INSERT INTO [Si].[GreatDB_CompletedAppointment]
           ([apptid]
           ,[unitnum]
           ,[patientName]
           ,[dob]
           ,[gender]
           ,[apptdatetime]
           ,[riskdatastarted]
           ,[riskdatacompleted]
		   ,surveyStart
		   ,surveyEnd
           ,[visitNumber]
           ,[accessionNumber]
           ,[homePhone]
           ,[cellPhone]
           ,[email]
           ,[address1]
           ,[address2]
           ,[city]
           ,[state]
           ,[country]
           ,[clinicID]
           ,[clinicName]
           ,[apptProviderId]
           ,[apptProviderName]
           ,[refProviderId]
           ,[refProviderName]
           ,[assessmentType])
    Select 
apptid,
unitnum,
patientname,
case when dob = 'NULL' then '1/1/1900 00:00:00.000' else dob end as dob,
gender,
apptdatetime,
case when riskdatastarted = 'NULL' then '1/1/1900 00:00:00.000' else riskdatastarted end as riskdatastarted,
case when riskdatacompleted = 'NULL' then '1/1/1900 00:00:00.000' else riskdatacompleted end as riskdatacompleted,
case when surveyStart = 'NULL' then '1/1/1900 00:00:00.000' else surveyStart end as surveyStart,
case when surveyEnd = 'NULL' then '1/1/1900 00:00:00.000' else surveyEnd end as surveyEnd,
case when visitnumber = 'NULL' THEN '' else visitnumber end as visitnumber,
case when accessionnumber = 'NULL' THEN '' else accessionnumber end as accessionnumber,
case when homephone = 'NULL' then '' else homephone end as homephone,
case when cellphone = 'NULL' then '' else cellphone end as cellphone,
case when email = 'NULL' then '' else email end as email,
case when address1 = 'NULL' then '' else address1 end as address1,
case when address2 = 'NULL' then '' else address2 end as address2,
case when City = 'NULL' then '' else City end as City,
case when State = 'NULL' then '' else State end as State,
case when Country = 'NULL' then '' else Country end as Country,
case when ClinicID = 'NULL' then 0 else ClinicID end as ClinicID,
case when ClinicName = 'NULL' then '' else ClinicName end as ClinicName,
case when apptproviderid = 'NULL' then '' else apptproviderid end as apptproviderid,
case when apptprovidername = 'NULL' then '' else apptprovidername end as apptprovidername,
case when refproviderid = 'NULL' then '' else refproviderid end as refproviderid,
case when refprovidername = 'NULL' then '' else refprovidername end as refprovidername,
case when assessmenttype = 'NULL' then '' else assessmenttype end as assessmenttype
from br.GreatDB_CompletedAppointment


INSERT INTO [Si].[GreatDB_CompletedGoldenAppointment]
           ([apptid]
           ,[unitnum]
           ,[patientName]
           ,[dob]
           ,[gender]
           ,[apptdatetime]
           ,[riskdatastarted]
           ,[riskdatacompleted]
		   ,surveyStart
		   ,surveyEnd
           ,[visitNumber]
           ,[accessionNumber]
           ,[homePhone]
           ,[cellPhone]
           ,[email]
           ,[address1]
           ,[address2]
           ,[city]
           ,[state]
           ,[country]
           ,[clinicID]
           ,[clinicName]
           ,[apptProviderId]
           ,[apptProviderName]
           ,[refProviderId]
           ,[refProviderName]
           ,[assessmentType])
    Select 
apptid,
unitnum,
patientname,
case when dob = 'NULL' then '1/1/1900 00:00:00.000' else dob end as dob,
gender,
apptdatetime,
case when riskdatastarted = 'NULL' then '1/1/1900 00:00:00.000' else riskdatastarted end as riskdatastarted,
case when riskdatacompleted = 'NULL' then '1/1/1900 00:00:00.000' else riskdatacompleted end as riskdatacompleted,
case when surveyStart = 'NULL' then '1/1/1900 00:00:00.000' else surveyStart end as surveyStart,
case when surveyEnd = 'NULL' then '1/1/1900 00:00:00.000' else surveyEnd end as surveyEnd,
case when visitnumber = 'NULL' THEN '' else visitnumber end as visitnumber,
case when accessionnumber = 'NULL' THEN '' else accessionnumber end as accessionnumber,
case when homephone = 'NULL' then '' else homephone end as homephone,
case when cellphone = 'NULL' then '' else cellphone end as cellphone,
case when email = 'NULL' then '' else email end as email,
case when address1 = 'NULL' then '' else address1 end as address1,
case when address2 = 'NULL' then '' else address2 end as address2,
case when City = 'NULL' then '' else City end as City,
case when State = 'NULL' then '' else State end as State,
case when Country = 'NULL' then '' else Country end as Country,
case when ClinicID = 'NULL' then 0 else ClinicID end as ClinicID,
case when ClinicName = 'NULL' then '' else ClinicName end as ClinicName,
case when apptproviderid = 'NULL' then '' else apptproviderid end as apptproviderid,
case when apptprovidername = 'NULL' then '' else apptprovidername end as apptprovidername,
case when refproviderid = 'NULL' then '' else refproviderid end as refproviderid,
case when refprovidername = 'NULL' then '' else refprovidername end as refprovidername,
case when assessmenttype = 'NULL' then '' else assessmenttype end as assessmenttype
from br.GreatDB_CompletedGoldenAppointment

INSERT INTO [Si].[GreatDB_Disease]
           ([diseaseName]
           ,[diseaseShortName]
           ,[diseaseDisplayName]
           ,[isCancer])
     select * from br.GreatDB_disease


INSERT INTO [Si].[GreatDB_GeneticTest]
           ([apptId]
           ,[relativeId]
           ,[instanceId]
           ,[panelId]
           ,[panelName]
           ,[panelLab]
           ,[testDay]
           ,[testMonth]
           ,[testYear]
           ,[testDate]
           ,[status]
           ,[resultStatus]
           ,[abnormalFlag])
     select 
            [apptId]
           ,[relativeId]
           ,[instanceId]
           ,CASE WHEN [panelId] = 'NULL' THEN 0 else panelID end as panelID
           ,[panelName]
           ,[panelLab]
           ,[testDay]
           ,[testMonth]
           ,[testYear]
           ,CASE WHEN [testDate] = 'NULL' THEN '1/1/1900 00:00:00.000' ELSE testdate END AS testdate
           ,[status]
           ,[resultStatus]
           ,[abnormalFlag]
	from br.GreatDB_genetictest

INSERT INTO [Si].[GreatDB_GeneticTestGene]
           ([apptId]
           ,[relativeId]
           ,[instanceId]
           ,[panelId]
           ,[panelName]
           ,[panelLab]
           ,[testDay]
           ,[testMonth]
           ,[testYear]
           ,[testDate]
           ,[status]
           ,[resultStatus]
           ,[abnormalFlag]
           ,[geneName]
           ,[mutationName]
           ,[mutationAA]
           ,[allelicState]
           ,[resultSignificance]
           ,[asoMutationName]
           ,[asoMutationAA]
           ,[asoResultSignificance]
           ,[asoResult])
     SELECT
           [apptId]
           ,[relativeId]
           ,[instanceId]
           ,[panelId]
           ,[panelName]
           ,[panelLab]
           ,[testDay]
           ,[testMonth]
           ,[testYear]
           ,case when testdate = 'NULL' then '1/1/1900 00:00:00.000' else testdate end as testdate
           ,[status]
           ,[resultStatus]
           ,[abnormalFlag]
           ,[geneName]
           ,[mutationName]
           ,[mutationAA]
           ,[allelicState]
           ,[resultSignificance]
           ,[asoMutationName]
           ,[asoMutationAA]
           ,[asoResultSignificance]
           ,[asoResult]
	 from br.GreatDB_GeneticTestGene

INSERT INTO [Si].[GreatDB_GoldenAppointment]
           ([apptid]
           ,[unitnum]
           ,[patientName]
           ,[dob]
           ,[gender]
           ,[apptdatetime]
           ,[riskdatastarted]
           ,[riskdatacompleted]
		   ,surveyStart
		   ,surveyEnd
           ,[visitNumber]
           ,[accessionNumber]
           ,[homePhone]
           ,[cellPhone]
           ,[email]
           ,[address1]
           ,[address2]
           ,[city]
           ,[state]
           ,[country]
           ,[clinicID]
           ,[clinicName]
           ,[apptProviderId]
           ,[apptProviderName]
           ,[refProviderId]
           ,[refProviderName]
           ,[assessmentType])
     Select 
apptid,
unitnum,
patientname,
case when dob = 'NULL' then '1/1/1900 00:00:00.000' else dob end as dob,
gender,
apptdatetime,
case when riskdatastarted = 'NULL' then '1/1/1900 00:00:00.000' else riskdatastarted end as riskdatastarted,
case when riskdatacompleted = 'NULL' then '1/1/1900 00:00:00.000' else riskdatacompleted end as riskdatacompleted,
case when surveyStart = 'NULL' then '1/1/1900 00:00:00.000' else surveyStart end as surveyStart,
case when surveyEnd = 'NULL' then '1/1/1900 00:00:00.000' else surveyEnd end as surveyEnd,
case when visitnumber = 'NULL' THEN '' else visitnumber end as visitnumber,
case when accessionnumber = 'NULL' THEN '' else accessionnumber end as accessionnumber,
case when homephone = 'NULL' then '' else homephone end as homephone,
case when cellphone = 'NULL' then '' else cellphone end as cellphone,
case when email = 'NULL' then '' else email end as email,
case when address1 = 'NULL' then '' else address1 end as address1,
case when address2 = 'NULL' then '' else address2 end as address2,
case when City = 'NULL' then '' else City end as City,
case when State = 'NULL' then '' else State end as State,
case when Country = 'NULL' then '' else Country end as Country,
case when ClinicID = 'NULL' then 0 else ClinicID end as ClinicID,
case when ClinicName = 'NULL' then '' else ClinicName end as ClinicName,
case when apptproviderid = 'NULL' then '' else apptproviderid end as apptproviderid,
case when apptprovidername = 'NULL' then '' else apptprovidername end as apptprovidername,
case when refproviderid = 'NULL' then '' else refproviderid end as refproviderid,
case when refprovidername = 'NULL' then '' else refprovidername end as refprovidername,
case when assessmenttype = 'NULL' then '' else assessmenttype end as assessmenttype
from br.GreatDB_GoldenAppointment

INSERT INTO [Si].[GreatDB_recommendation]
           ([apptId]
           ,[genTestRec]
           ,[genTestRecDesc]
           ,[mmrGenTestRec]
           ,[mmrGenTestRecDesc])
     SELECT
          [apptId]
           ,case when gentestrec = 'null' then 0 else gentestrec end as [genTestRec]
           ,case when [genTestRecDesc] = 'null' then '' else [genTestRecDesc] end as [genTestRecDesc]
           ,case when mmrgentestrec = 'null' then 0 else mmrgentestrec end as [mmrGenTestRec]
           ,case when [mmrGenTestRecDesc] = 'null' then '' else [mmrGenTestRecDesc] end as[mmrGenTestRecDesc]
		from br.GreatDB_recommendation

INSERT INTO [Si].[GreatDB_Relative]
           ([apptId]
           ,[relativeId]
           ,[bloodline]
           ,[relationship]
           ,[gender]
           ,[age]
           ,[ageStatus]
           ,[diseaseSummary])
     SELECT
	 [apptId]
           ,[relativeId]
           ,case when bloodline = 'null' then '' else bloodline end as [bloodline]
           ,case when relationship = 'null' then '' else relationship end as [relationship]
           ,case when gender = 'null' then '' else gender end as [gender]
           ,case when age = 'null' then '' else age end as [age]
           ,case when agestatus = 'null' then '' else agestatus end as [ageStatus]
           ,[diseaseSummary]
	FROM br.GreatDB_relative

INSERT INTO [Si].[GreatDB_RelativeDisease]
           ([apptId]
           ,[relativeID]
           ,[instanceID]
           ,[bloodline]
           ,[relationship]
           ,[gender]
           ,[age]
           ,[ageStatus]
           ,[relativeComments]
           ,[disease]
           ,[ageDiagnosis]
           ,[diseaseComments]
           ,[diagnosisMonth]
           ,[diagnosisYear]
           ,[msiResults]
           ,[location]
           ,[immunohistochemistry]
           ,[MLH1PromoterMethylation]
           ,[BRAFV600E]
           ,[PMS2Absent]
           ,[MSH2Absent]
           ,[MSH6Absent]
           ,[MLH1Absent])
     SELECT 
           [apptId]
           ,[relativeID]
           ,[instanceID]
           ,[bloodline]
           ,[relationship]
           ,[gender]
           ,[age]
           ,[ageStatus]
           ,[relativeComments]
           ,[disease]
           ,[ageDiagnosis]
           ,[diseaseComments]
           ,case when isnumeric(diagnosismonth)=0 then 0 else diagnosismonth end as [diagnosisMonth]
           ,case when isnumeric(diagnosisyear)=0 then 0 else diagnosisyear end as [diagnosisYear]
           ,[msiResults]
           ,[location]
           ,[immunohistochemistry]
           ,[MLH1PromoterMethylation]
           ,[BRAFV600E]
           ,case when isnumeric(PMS2Absent)=0 then 9999 else PMS2Absent end as [PMS2Absent]
		   ,case when isnumeric([MSH2Absent])=0 then 9999 else [MSH2Absent] end as [MSH2Absent]
		   ,case when isnumeric([MSH6Absent])=0 then 9999 else [MSH6Absent] end as [MSH6Absent]
		   ,case when isnumeric([MLH1Absent])=0 then 9999 else [MLH1Absent] end as [MLH1Absent]
		from br.GreatDB_relativedisease

INSERT INTO [Si].[GreatDB_RiskData]
           ([apptId]
           ,[racialBackground]
           ,[isHispanic]
           ,[isAshkenazi]
           ,[age]
           ,[heightInches]
           ,[weightPounds]
           ,[bmi]
           ,[startedMenstruating]
           ,[currentlyMenstruating]
           ,[stoppedMenstruating]
           ,[hadHysterectomy]
           ,[hysterectomyAge]
           ,[bothOvariesRemoved]
           ,[lmpKnown]
           ,[lastPeriodDate]
           ,[lmpConfidence]
           ,[timesPregnant]
           ,[numChildren]
           ,[ageFirstChildBorn]
           ,[hormoneUse]
           ,[hormoneCombined]
           ,[hormoneUseYears]
           ,[hormoneYearsSinceLastUse]
           ,[hormoneIntendedLength]
           ,[breastCancer]
           ,[breastCancerAge]
           ,[ovarianCancer]
           ,[coloRectalEndoUterCancerAge]
           ,[radiationTherapy]
           ,[chestRadiation]
           ,[birthControlUse]
           ,[birthControlAge]
           ,[birthControlYears]
           ,[birthControlContinuously]
           ,[takenFertilityDrugs]
           ,[takenTamoxifen]
           ,[takenRaloxifene]
           ,[breastBiopsies]
           ,[hadMastectomy]
           ,[reconstructiveSurgery]
           ,[hasAlcohol]
           ,[hasSmoked]
           ,[smokingPacksPerDay]
           ,[numYearsSmokedCigarettes]
           ,[smokingWhenQuit]
           ,[vegetableServingsPerDay]
           ,[breastDensityBirads]
           ,[breastDensityVolpara]
           ,[breastDensityVas]
           ,[brcaProScore]
           ,[myriadScore]
           ,[tcScore]
           ,[tc7Score]
           ,[tc8Score]
           ,[clausLifetimeScore]
           ,[gailFiveYearScore]
           ,[gailLifetimeScore]
           ,[brcaProLifetimeScore]
           ,[tcLifetimeScore]
           ,[tc7LifetimeScore]
           ,[tc8LifetimeScore]
           ,[mmrProScore]
           ,[premmScore]
           ,[nccnHBOC]
           ,[nccnLynch]
           ,[highRiskBRCA]
           ,[highRiskLynch]
           ,[highRiskBreastCancer]
           ,[moderateRiskBreastCancer])
     SELECT
           [apptId]
           ,[racialBackground]
           ,[isHispanic]
           ,[isAshkenazi]
           ,CASE WHEN AGE ='NULL' OR AGE < 0 then 0 else AGE end as AGE
           ,CASE WHEN ISNUMERIC(HeightInches) = 0 then '' else heightinches end as  [heightInches]
           ,CASE WHEN ISNUMERIC(weightpounds) = 0 then '' else weightpounds end as  [weightpounds]
           ,CASE WHEN ISNUMERIC(bmi) = 0 then '' else bmi end as  [bmi]
           ,[startedMenstruating]
           ,[currentlyMenstruating]
           ,[stoppedMenstruating]
           ,[hadHysterectomy]
           ,[hysterectomyAge]
           ,[bothOvariesRemoved]
           ,[lmpKnown]
           ,[lastPeriodDate]
           ,[lmpConfidence]
           ,CASE WHEN ISNUMERIC(timespregnant) = 0 then '' else timespregnant end as  [timespregnant]
           ,CASE WHEN ISNUMERIC(numchildren) = 0 then '' else numchildren end as  numchildren
           ,CASE WHEN ISNUMERIC(agefirstchildborn) = 0 then '' else agefirstchildborn end as  [agefirstchildborn]
           ,[hormoneUse]
           ,[hormoneCombined]
           ,CASE WHEN ISNUMERIC(hormoneuseyears) = 0 then '' else hormoneuseyears end as  [hormoneuseyears]
           ,CASE WHEN ISNUMERIC(hormoneyearssincelastuse) = 0 then '' else hormoneyearssincelastuse end as  [hormoneyearssincelastuse]
           ,CASE WHEN ISNUMERIC(hormoneintendedlength) = 0 then '' else hormoneintendedlength end as  [hormoneintendedlength]
           ,CASE WHEN ISNUMERIC(breastcancer) = 0 then '' else breastcancer end as  [breastcancer]
           ,CASE WHEN ISNUMERIC(breastcancerage) = 0 then '' else breastcancerage end as  [breastcancerage]
           ,CASE WHEN ISNUMERIC(ovariancancer) = 0 then '' else ovariancancer end as  [ovariancancer]
           ,CASE WHEN ISNUMERIC(colorectalendoutercancerage) = 0 then '' else colorectalendoutercancerage end as  [colorectalendoutercancerage]
           ,[radiationTherapy]
           ,[chestRadiation]
           ,[birthControlUse]
           ,CASE WHEN ISNUMERIC(birthcontrolage) = 0 then '' else birthcontrolage end as  [birthcontrolage]
           ,CASE WHEN ISNUMERIC(birthcontrolyears) = 0 then '' else birthcontrolyears end as  [birthcontrolyears]
           ,[birthControlContinuously]
           ,[takenFertilityDrugs]
           ,[takenTamoxifen]
           ,[takenRaloxifene]
           ,CASE WHEN ISNUMERIC(breastbiopsies) = 0 then '' else breastbiopsies end as  [breastbiopsies]
           ,[hadMastectomy]
           ,[reconstructiveSurgery]
           ,[hasAlcohol]
           ,[hasSmoked]
           ,[smokingPacksPerDay]
           ,CASE WHEN ISNUMERIC(numyearssmokedcigarettes) = 0 then '' else numyearssmokedcigarettes end as  [numyearssmokedcigarettes]
           ,[smokingWhenQuit]
           ,[vegetableServingsPerDay]
           ,[breastDensityBirads]
           ,CASE WHEN ISNUMERIC(breastdensityvolpara) = 0 then '' else breastdensityvolpara end as  [breastdensityvolpara]
		   ,CASE WHEN ISNUMERIC([breastDensityVas]) = 0 then '' else [breastDensityVas] end as  [breastDensityVas]
		   ,CASE WHEN ISNUMERIC([brcaProScore]) = 0 then '' else [brcaProScore] end as  [brcaProScore]
		   ,CASE WHEN ISNUMERIC([myriadScore]) = 0 then '' else [myriadScore] end as  [myriadScore]
		   ,CASE WHEN ISNUMERIC([tcScore]) = 0 then '' else [tcScore] end as  [tcScore]
		   ,CASE WHEN ISNUMERIC([tc7Score]) = 0 then '' else [tc7Score] end as  [tc7Score]
		   ,CASE WHEN ISNUMERIC([tc8Score]) = 0 then '' else [tc8Score] end as  [tc8Score]
		   ,CASE WHEN ISNUMERIC([clausLifetimeScore]) = 0 then '' else [clausLifetimeScore] end as  [clausLifetimeScore]
		   ,CASE WHEN ISNUMERIC([gailFiveYearScore]) = 0 then '' else [gailFiveYearScore] end as  [gailFiveYearScore]
		   ,CASE WHEN ISNUMERIC([gailLifetimeScore]) = 0 then '' else [gailLifetimeScore] end as  [gailLifetimeScore]
		   ,CASE WHEN ISNUMERIC([brcaProLifetimeScore]) = 0 then '' else [brcaProLifetimeScore] end as  [brcaProLifetimeScore]
		   ,CASE WHEN ISNUMERIC([tcLifetimeScore]) = 0 then '' else [tcLifetimeScore] end as  [tcLifetimeScore]
		   ,CASE WHEN ISNUMERIC([tc7LifetimeScore]) = 0 then '' else [tc7LifetimeScore] end as  [tc7LifetimeScore]
		   ,CASE WHEN ISNUMERIC([tc8LifetimeScore]) = 0 then '' else [tc8LifetimeScore] end as  [tc8LifetimeScore]
		   ,CASE WHEN ISNUMERIC([mmrProScore]) = 0 then '' else [mmrProScore] end as  [mmrProScore]
		   ,CASE WHEN ISNUMERIC([premmScore]) = 0 then '' else [premmScore] end as  [premmScore]
		   ,CASE WHEN ISNUMERIC([nccnHBOC]) = 0 then '' else [nccnHBOC] end as  [nccnHBOC]
		   ,CASE WHEN ISNUMERIC([nccnLynch]) = 0 then '' else [nccnLynch] end as  [nccnLynch]
		   ,CASE WHEN ISNUMERIC([highRiskBRCA]) = 0 then '' else [highRiskBRCA] end as  [highRiskBRCA]
		   ,CASE WHEN ISNUMERIC([highRiskLynch]) = 0 then '' else [highRiskLynch] end as  [highRiskLynch]
		   ,CASE WHEN ISNUMERIC([highRiskBreastCancer]) = 0 then '' else [highRiskBreastCancer] end as  [highRiskBreastCancer]
		   ,CASE WHEN ISNUMERIC(moderateriskbreastcancer) = 0 then '' else moderateriskbreastcancer end as [moderateRiskBreastCancer]
From br.greatdb_RiskData		   

INSERT INTO [Si].[GreatDB_TestPanelGene]
           ([panelId]
           ,[panelName]
           ,[panelShortName]
           ,[panelLab]
           ,[panelType]
           ,[greatBRCA]
           ,[greatLynch]
           ,[greatHereditary]
           ,[greatOtherGenetics]
           ,[geneName]
           ,[geneGreatBRCA]
           ,[geneGreatLynch])
     Select 
           [panelId]
           ,[panelName]
           ,[panelShortName]
           ,[panelLab]
           ,[panelType]
		   ,[greatBRCA]
           ,[greatLynch]
           ,[greatHereditary]
           ,[greatOtherGenetics]
           ,[geneName]
           ,[geneGreatBRCA]
           ,[geneGreatLynch]
		   from br.GreatDB_testpanelgene

Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.GreatDB_Appointment) where MDW_Source='Great_DB' and TableName='Appointment' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.GreatDB_CompletedAppointment) where MDW_Source='Great_DB' and TableName='CompletedAppointment' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.GreatDB_CompletedGoldenAppointment) where MDW_Source='Great_DB' and TableName='CompletedGoldenAppointment' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.GreatDB_Disease) where MDW_Source='Great_DB' and TableName='Disease' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.GreatDB_GeneticTest) where MDW_Source='Great_DB' and TableName='GeneticTest' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.GreatDB_GeneticTestGene) where MDW_Source='Great_DB' and TableName='GeneticTestGene' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.GreatDB_GoldenAppointment) where MDW_Source='Great_DB' and TableName='GoldenAppointment' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.GreatDB_recommendation) where MDW_Source='Great_DB' and TableName='Recommendation' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.GreatDB_Relative) where MDW_Source='Great_DB' and TableName='Relative' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.GreatDB_RelativeDisease) where MDW_Source='Great_DB' and TableName='RelativeDisease' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.GreatDB_RiskData) where MDW_Source='Great_DB' and TableName='RiskData' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET FinalValue = (SELECT COUNT(*) From si.GreatDB_TestPanelGene) where MDW_Source='Great_DB' and TableName='TestPanelGene' and FileDate=cast(getdate() as date) and FinalValue is null
Update _ETL_Logs.dbo.MDW_Audit SET Issues='YES' where MDW_Source='Great_DB' and ExpectedValue<>FinalValue and filedate=cast(getdate() as date)

Update br.GreatDB_LastUpdateDate set lastupdatedate = cast(getdate() as date)
END
