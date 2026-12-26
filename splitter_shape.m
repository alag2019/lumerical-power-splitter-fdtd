function v = splitter_shape(top,bottom,L,w,D,n)
%SPLITTER_SHAPE  Outline (n x 2 points per side, um) of the junction of a 1 x 2 splitter.
%   top, bottom  half widths at equally spaced points between the ends (one or more)
%   L length, w guide width, D gap between the outputs. The ends are fixed to w/2
%   (input) and w + D/2 (outputs); a cubic spline joins the points.
if nargin < 6, n = 100; end
f = @(h) spline(linspace(0,L,numel(h)+2),[w/2 h(:).' w+D/2],linspace(0,L,n)); x = linspace(0,L,n); v = [x.' f(top).'; flipud([x.' -f(bottom).'])];
end
