clear;
%path = ['10/';'10psro/';'10sp/'];
data_all = zeros(100,3);
data_mean = zeros(100,5);
%for i = 1:3
    %path2 = path(i);
for j = 21:25
    path3 = ['10_t/',num2str(j),'training loss.csv'];
    data=csvread(path3);
    data_mean(:,j-20) = data;
end
data_all(:,1) = mean(data_mean,2);
for j = 21:25
    path3 = ['10psro_t/',num2str(j),'training loss.csv'];
    data=csvread(path3);
    data_mean(:,j-20) = data;
end
data_all(:,2) = mean(data_mean,2);
for j = 21:25
    path3 = ['10sp_t/',num2str(j),'training loss.csv'];
    data=csvread(path3);
    data_mean(:,j-20) = data;
end
data_all(:,3) = mean(data_mean,2);
data_all = [0.06496821 0.06496821 0.06496821;data_all];
%end
x = 0:60;
y1 = data_all(:,1);
y2 = data_all(:,2);
y3 = data_all(:,3);
y1_ = y1(1:61,:);
y1_ = abs(y1_);
y2_ = y2(1:61,:);
y3_ = y3(1:61,:);

%figure_FontSize=8;
%set(get(gca,'XLabel'),'FontSize',figure_FontSize,'Vertical','top');
%set(get(gca,'YLabel'),'FontSize',figure_FontSize,'Vertical','middle');
%set(findobj('FontSize',10),'FontSize',figure_FontSize);
%set(findobj(get(gca,'Children'),'LineWidth',0.5),'LineWidth',2);

% 设置图的大小（单位：cm）
figure_width = 4;

figure(1);
% 设置中文字体为宋体
%set(gcf, 'defaultAxesFontName', 'SimSun');

% 设置外文字体为Euclid
set(gcf, 'defaultAxesFontName', 'Euclid');

% 设置默认字号为8 pt
set(gcf, 'defaultAxesFontSize', 8);

% 创建一个图形窗口

% 绘制图形，这里以绘制一个简单的示例图为例
plot(x,y1_,'red',x,y2_,'blue',x,y3_,'black')
lg1=legend('PMAEC','PSRO','Self-Play');
%set(lg1,'Location','eastoutside');

% 设置横轴标签和纵轴标签
xlabel('迭代次数', 'FontName','宋体','FontSize',8);
ylabel('可利用度', 'FontName','宋体','FontSize',8);
%set(gca,'FontName','Euclid','FontSize',8)

% 设置图的宽度（单位：英寸）
figure_width_inch = figure_width / 2.54;
%set(gcf, 'Units', 'inches', 'Position', [1, 1, figure_width_inch, figure_width_inch]);
set(gcf,'unit','centimeters','position',[10 10 6 6]);
set(gca,'Position',[0.16666 0.16666 0.66666 0.66666]);
set(gca,'ylim',[0,0.12]);

% 保存图为图片（可选）
%print('my_plot.png', '-dpng', '-r300');
print('my_plot.png', '-dpng');

