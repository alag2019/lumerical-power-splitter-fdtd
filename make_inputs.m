function n = make_inputs(file,values,npoints)
%MAKE_INPUTS  Write the list of shapes for run_splitters.lsf.
%   All combinations of 'values' (um) for npoints upper and npoints lower half widths.
c = cell(1,2*npoints); [c{:}] = ndgrid(values); s = cell2mat(cellfun(@(q) q(:),c,'UniformOutput',false)); htopa = s(:,1:npoints); hbota = s(:,npoints+1:end); save(file,'htopa','hbota'); n = size(s,1);
end
