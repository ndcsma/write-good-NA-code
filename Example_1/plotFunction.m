set(0,'DefaultAxesFontName','Serif');
set(0,'DefaultTextFontName','Serif');
set(0,'DefaultTextInterpreter','latex')

x = linspace(1,2,200);
y = x.^3 + 4*(x.^2) - 10;
figure; plot(x,y,'b','linewidth',2);
hold on; plot(x,zeros(size(x)),'k');
grid on; box on;
xlabel('$x$'); ylabel('$f\!\left(x\right)$'); 

set(gcf,'PaperPosition',[0 8 4 3]);
print('functionPlot.png','-dpng');