v = splitter_shape(0.8,0.4,2,0.5,0.2,101); assert(isequal(size(v),[202 2]) && abs(v(1,2)-0.25) < 1e-12 && abs(v(101,2)-0.6) < 1e-12 && abs(v(51,2)-0.8) < 1e-12 && abs(v(152,2)+0.4) < 1e-12,'control points');
f = [tempname '.mat']; n = make_inputs(f,[0.3 0.5 0.7],2); s = load(f); delete(f); assert(n == 81 && size(unique([s.htopa s.hbota],'rows'),1) == 81 && isequal(size(s.htopa),[81 2]),'inputs');
t = fileread('run_splitters.lsf'); assert(sum(t == '(') == sum(t == ')') && sum(t == '{') == sum(t == '}'),'script brackets'); disp('PASS lumerical-power-splitter-fdtd');
