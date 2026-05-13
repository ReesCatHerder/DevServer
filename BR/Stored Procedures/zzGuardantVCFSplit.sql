Create procedure [BR].[zzGuardantVCFSplit] as begin

Truncate Table br.Guardant_VCF_Split

INSERT into br.Guardant_VCF_Split
 SELECT VCF.VariantID,Split.TestNo, 
  CASE WHEN charindex('=',Step1)>0 then Left(Step1,charindex('=',Step1)-1) end as 'Catergory', 
  CASE WHEN charindex('=',Step1)>0 then Right(Step1, Len(Step1)-charindex('=',Step1)) end as Value
  From mdw.br.Guardant_VCF VCF
  Inner Join
  (Select VariantID,
	substring(filepath,charindex('-',filepath)+1,8) as 'TestNo',  value as Step1
	from br.Guardant_VCF cross apply string_split(info,';')) Split on VCF.VariantID=Split.VariantID

end
