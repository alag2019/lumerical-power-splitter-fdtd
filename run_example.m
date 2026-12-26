% Junction outlines, and the file that drives the Lumerical sweep (256 shapes).
clear; close all; n = make_inputs('input.mat',0.25:0.05:1,1); fprintf('input.mat written with %d shapes\n',n); figure('Color','w'); hold on; q = [0.4 0.4; 0.7 0.7; 0.9 0.5]; for i = 1:3, v = splitter_shape(q(i,1),q(i,2),2,0.5,0.2); plot(v([1:end 1],1),v([1:end 1],2),'LineWidth',1.4); end
axis equal; grid on; box on; xlabel('x (\mum)'); ylabel('y (\mum)'); legend(compose('%.1f / %.1f',q)); title('junction shapes, L = 2 \mum'); saveas(gcf,'example.png');
