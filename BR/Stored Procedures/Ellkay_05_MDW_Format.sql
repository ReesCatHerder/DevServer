



 
 CREATE PROCEDURE [BR].[Ellkay_05_MDW_Format] as

 truncate table si.MDW_std_Ellkay --Truncate Silver layer
 insert into si.MDW_std_Ellkay
 select Result.perflabcode,'Ellkay_'+	coalesce(Ellkay_Lab_Facility_Code.facility,Result.perflabcode)  [ReferenceLab]
      ,'Elkay' [InputFile]
      ,LabAccession.AccessionNum [AccessionNumber]
      ,LabAccession.AccessionNum  [AccessionNumber_TXO]
      ,cast(null as varchar(500)) [ReportType]
      ,try_convert(date, Orders.OrderDate) [OrderDate]
      ,try_convert(date, Orders.OrderDate)   [OrderDate_txopm]
      ,LabAccession.CollectionDt [CollectionDate_normal]
      ,cast(null as varchar(500)) [CollectionDate_tumor]
      ,cast(null as varchar(500)) [ReceiveDate_normal]
      ,cast(null as varchar(500))[ReceiveDate_tumor]
      ,cast(null as varchar(500)) [ApproveDate]
      ,Result.ResultDt [ReportDate]
      ,try_cast(Result.ResultDt as date) [ApproveOrReportDate_txopm]
      ,concat(upper(RptPatient.LastName), ',', upper(RptPatient.FirstName)) [PatientFullName_txopm]
      ,concat(upper(RptPatient.LastName), ',', upper(RptPatient.FirstName)) [PatientFullName]
      ,RptPatient.LastName [PatientLastName]
      ,RptPatient.FirstName [PatientFirstName]
      ,RptPatient.MidName [PatientMiddleName]
      ,cast(RptPatient.Patient_No as varchar(30))  [MRN]
      ,RptPatient.BirthDate [DOB]
      ,RptPatient.Gender [Gender]
      ,cast(null as varchar(500)) [CancerType_txopm]
      ,orders.comments [Diagnosis]
      ,cast(null as varchar(500)) [DiagnosisCode_txopm]
      ,cast(null as varchar(500)) [Lineage]
      ,cast(null as varchar(500)) [PrimaryTumorSite]
      ,cast(null as varchar(500)) [PanelName]
      ,cast(null as varchar(500)) [TestName]
      ,RptTest.TestDesc [Biomarker]
      ,RptTest. [Biomarker_HUGO_txopm]  -- added on jan 31 2025 RptTest in silver layer Joined with HUGO_Master
      ,RptTest.HGNC_Flag  [BiomarkerType_txopm] -- added on jan 31 2025
      ,Result.Value [RawResult]
      ,cast(null as varchar(500)) [RawResult_txopm]
      ,cast(null as varchar(500)) [RawResult_Viz_txopm]
      ,cast(null as varchar(500))[DNAAlteration]
      ,cast(null as varchar(500)) [DNAAlteration_txopm]
      ,cast(null as varchar(500))[ProteinAlteration]
      ,cast(null as varchar(500)) [ProteinAlteration_3LC_txopm]
      ,cast(null as varchar(500)) [ProteinAlteration_1LC_txopm]
      ,cast(null as varchar(500)) [VariantOrigin]
      ,cast(null as varchar(500)) [ClinicalSignificance]
      ,cast(null as varchar(500)) [ClinicalTier]
      ,cast(null as varchar(500)) [ClinicalTier_LOE]
      ,cast(null as varchar(500)) [ClinicalSignificance_txopm]
      ,cast(null as varchar(500)) [ClinicalTier_txopm]
      ,cast(null as varchar(500))[AdditionalTestResult_1_Measure]
      ,cast(null as varchar(500))[AdditionalTestResult_1_Value]
      ,cast(null as varchar(500))[AdditionalTestResult_2_Measure]
      ,cast(null as varchar(500))[AdditionalTestResult_2_Value]
      ,cast(null as varchar(500))[AdditionalTestResult_3_Measure]
      ,cast(null as varchar(500))[AdditionalTestResult_3_Value]
      ,cast(null as varchar(500))[AdditionalTestResult_4_Measure]
      ,cast(null as varchar(500))[AdditionalTestResult_4_Value]
      ,cast(null as varchar(500))[AdditionalTestResult_5_Measure]
      ,cast(null as varchar(500))[AdditionalTestResult_5_Value]
      ,cast(null as varchar(500))[AdditionalTestResult_6_Measure]
      ,cast(null as varchar(500))[AdditionalTestResult_6_Value]
      ,cast(null as varchar(500))[AdditionalTestResult_7_Measure]
      ,cast(null as varchar(500))[AdditionalTestResult_7_Value]
      ,cast(null as varchar(500))[Interpretation]
      ,cast(null as varchar(500))[VariantType]
      ,cast(null as varchar(500)) [VariantType_txopm]
      ,cast(null as varchar(500)) [VariantDescription]
      ,cast(null as varchar(500)) [VariantDescription_txopm]
      ,cast(null as varchar(500)) [ReadDepth]
      ,cast(null as varchar(500)) [AlleleFrequency]
      ,cast(null as varchar(500)) [StartPositon_txopm]
      ,cast(null as varchar(500)) [StopPosition_txopm]
      ,cast(null as varchar(500)) [ReferenceAllele]
      ,cast(null as varchar(500)) [VariantAllele]
      ,cast(null as varchar(500))[Position]
      ,cast(null as varchar(500))[Exon]
      ,cast(null as varchar(500))[Transcript_ID]
      ,cast(null as varchar(500))[Protein_ID]
      ,cast(null as varchar(500))[Chromosome]
      ,cast(null as varchar(500))[ReferenceGenome]
      ,cast(null as varchar(500))[Methodology]
      ,cast(null as varchar(500))[Technology]
      ,cast(null as varchar(500)) [Technology_txopm]
      ,cast(null as varchar(500)) [SpecimenSite_normal]
      ,cast(null as varchar(500)) [SpecimenSite_tumor]
      ,cast(null as varchar(500))[SpecimenType_normal]
      , LabReport.SpecimenSource [SpecimenType_tumor]
      ,cast(null as varchar(500)) [SpecimenID_normal]
      ,cast(null as varchar(500))[SpecimenID_tumor]
      ,OrdPhys.Code [OrderingPhysicianNPI]
      ,concat(upper(OrdPhys.LastName), ',', upper(OrdPhys.FirstName))  [OrderingPhysicianFullName_txopm]
      ,concat(upper(OrdPhys.LastName), ',', upper(OrdPhys.FirstName))[OrderingPhysicianFullName]
      ,OrdPhys.LastName [OrderingPhysicianLastName]
      ,OrdPhys.FirstName [OrderingPhysicianFirstName]
      ,OrdPhys.Mid_Name  [OrderingPhysicianMiddleName]
      ,cast(null as varchar(500)) [ReferringPhysicianNPI]
      ,cast(null as varchar(500))[ReferringPhysicianFullName_txopm]
      ,cast(null as varchar(500)) [ReferringPhysicianFullName]
      ,cast(null as varchar(500))[ReferringPhysicianLastName]
      ,cast(null as varchar(500)) [ReferringPhysicianFirstName]
      ,cast(null as varchar(500)) [ReferringPhysicianMiddleName]
      ,Ord_location.Name [LocationName]
      ,Ord_location.Zip  [LocationZip]
      ,cast(null as varchar(500)) [LocationIKM]
      ,cast(null as varchar(500)) [BenefitDrugs]
      ,cast(null as varchar(500)) [LackOfBenefitDrugs]
      ,cast(null as varchar(500)) [Notes_txopm]
      ,concat(upper(RptPatient.LastName), ',', upper(RptPatient.FirstName), '-',			
		convert(varchar, RptPatient.BirthDate, 112)	
	) [PatientKey]
      ,concat(upper(RptPatient.LastName),',',upper(RptPatient.MidName), ',', upper(RptPatient.FirstName), '-',			
		convert(varchar, RptPatient.BirthDate, 112)	) [PatientKeywMiddlename]
      ,convert(varchar(8),getdate(),112)[LoadID]
      ,convert(varchar(8),getdate(),112) [Staging_load_date]
      ,'Ellkay' [Staging_file_name]
	 

	  from			
	si.ellkay_RptPatient RptPatient		
	inner join si.ellkay_Result Result on(		
		(RptPatient.PatientID = Result.PatientID)	
		and(try_convert(date, Result.CreatedDate) is not null)	
		and(Result.Status is not null )	
		and(Result.Value is not null)	
	)
		LEFT join  si.ellkay_RptTest RptTest on(		
		(Result.RptTestID = RptTest.RptTestID)	
		and(RptTest.TestDesc is not null)	
	)		
	LEFT join si.ellkay_LabReport LabReport on(		
		(Result.LabReportID = LabReport.LabReportID)	
		and(try_convert(date, LabReport.CollectionDt) is not null)	
		and(LabReport.OrderNum is not null)	
	)		
	LEFT join si.ellkay_Orders Orders on(		
		(LabReport.OrderNum = Orders.OrderNum)	
		and(try_convert(date, Orders.OrderDate) is not null))

	left join si.ellkay_LabAccession LabAccession on(		
		(LabReport.[LabAccessionID] = LabAccession.[LabAccessionID])	
		--and(try_convert(date, LabAccession.OrderDt) is not cast(null as varchar(500)))	
	)	left join si.Ellkay_Lab_Facility_Code on Ellkay_Lab_Facility_Code.LabFacilityID=LabAccession.LabFacilityID
		left join si.ellkay_RptPhys OrdPhys with(nolock) on OrdPhys.UserID=orders.OrderingMDId		
	left join si.ellkay_RptPhys Rptphys with(nolock) on Rptphys.UserID=LabReport.RptPhysID		
	left join si.ellkay_Location as Ord_location  with(nolock) on Ord_location.LocationID=orders.OrdLocId
