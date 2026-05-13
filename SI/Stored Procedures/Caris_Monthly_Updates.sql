CREATE proc [SI].[Caris_Monthly_Updates]
as

Drop table if exists #caristttrrr

select distinct  [Accession Number],max(try_cast([Test Signed Time]  as date))  Approvedate1
into #caristttrrr
 from MDW.BR.Caris_Staging_Data_Monthly  
 group by [Accession Number]

 create unique clustered index Carisidxfddsdadffs on #caristttrrr( [Accession Number])

  Update Reflab_Staging.dbo.Caris set ApproveDate=(select Approvedate1 from #caristttrrr
 where caris.AccessionNumber=#caristttrrr.[Accession Number])
 where len(ApproveDate )=0 or ApproveDate  is null or ApproveDate='Null'


 
 Update Reflab_Staging.dbo.Caris set ApproveOrReportDate_txopm=(select Approvedate1 from #caristttrrr
 where caris.AccessionNumber=#caristttrrr.[Accession Number])
 where len(ApproveDate )=0 or ApproveDate  is null or ApproveDate='Null'

 ----------------------Updates from Monthly Caris files------------------
update MDW.Si.MDW_Std_Caris
set Transcript_ID=a.[Transcript ID]
from MDW.BR.Caris_Staging_Data_Monthly a
inner join MDW.Si.MDW_Std_Caris b
on a.[Accession Number]=b.AccessionNumber and a.Biomarker=b.Biomarker
where b.Transcript_ID='' or len(b.Transcript_ID)=0

update MDW.Si.MDW_Std_Caris
set AlleleFrequency=a.[NGS Percent Mutated]
from MDW.BR.Caris_Staging_Data_Monthly a
inner join MDW.Si.MDW_Std_Caris b 
on a.[Accession Number]=b.AccessionNumber and a.Biomarker=b.Biomarker
where b.AlleleFrequency='' or len(b.AlleleFrequency)=0

update Reflab_Staging.dbo.Caris
set ReadDepth=a.Depth
from MDW.BR.Caris_Staging_Data_Monthly a
inner join MDW.Si.MDW_Std_Caris b
on a.[Accession Number]=b.AccessionNumber and a.Biomarker=b.Biomarker
where b.ReadDepth='' or len(b.ReadDepth)=0

update Reflab_Staging.dbo.Caris
set Chromosome=a.Chromosome
from MDW.BR.Caris_Staging_Data_Monthly a
inner join MDW.Si.MDW_Std_Caris b
on a.[Accession Number]=b.AccessionNumber and a.Biomarker=b.Biomarker
where b.Chromosome='' or len(b.Chromosome)=0

update Reflab_Staging.dbo.Caris
set Exon=a.Exon
from MDW.BR.Caris_Staging_Data_Monthly a
inner join MDW.Si.MDW_Std_Caris b
on a.[Accession Number]=b.AccessionNumber and a.Biomarker=b.Biomarker
where b.Exon='' or len(b.Exon)=0

update Reflab_Staging.dbo.Caris
set Position=a.Position
from MDW.BR.Caris_Staging_Data_Monthly a
inner join MDW.Si.MDW_Std_Caris b
on a.[Accession Number]=b.AccessionNumber and a.Biomarker=b.Biomarker
where b.Position='' or len(b.Position)=0
