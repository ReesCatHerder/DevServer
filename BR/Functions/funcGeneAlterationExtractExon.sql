--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
create   function [BR].[funcGeneAlterationExtractExon](@geneAlteration varchar(255)) returns integer as
begin
	--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
	declare @lenInput integer= 0;
	declare @posa integer= 0;
	declare @posz integer= 0;
	declare @posNonInt integer= 0;
	--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
	if(@geneAlteration is null) begin
		return(null);
	end
	--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
	set @lenInput= len(@geneAlteration);
	if(@lenInput = 0) begin
		return(null);
	end
	--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
	set @posa= patindex('%[0-9]%', @geneAlteration);
	if(@posa = 0) begin
		return(null);
	end
	--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
	set @posNonInt= patindex('%[^0-9]%', substring(@geneAlteration, @posa, @lenInput));
	set @posz= (case when(@posNonInt = 0) then(@lenInput) else(@posa + @posNonInt - 2) end);
	return(try_convert(integer, substring(@geneAlteration, @posa, (@posz - @posa + 1))));
	--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
end;
