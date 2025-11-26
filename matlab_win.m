clear;
% list1 = [9 12 17 19 34 42];
list1 = [1 6 9 11 14 16 18 19];
data_all = zeros(100,3);

% win = 1
data = zeros(100,length(list1));
for i=1:length(list1)
    path = ['window2/',num2str(list1(i)),'best loss1.csv'];
    data(:,i)=csvread(path);
end
data_all(:,1) = mean(data,2);

% win = 3
data = zeros(100,length(list1));
for i=1:length(list1)
    path = ['window2/',num2str(list1(i)),'best loss3.csv'];
    data(:,i)=csvread(path);
end
data_all(:,2) = mean(data,2);

% win = 5
data = zeros(100,length(list1));
for i=1:length(list1)
    path = ['window2/',num2str(list1(i)),'best loss5.csv'];
    data(:,i)=csvread(path);
end
data_all(:,3) = mean(data,2);

x = 1:100;
y1 = data_all(:,1);
y2 = data_all(:,2);
y3 = data_all(:,3);
figure(1);
set(gcf, 'defaultAxesFontName', 'Euclid');
set(gcf, 'defaultAxesFontSize', 8);
plot(x,y1,'red',x,y2,'blue',x,y3,'black','LineWidth',0.5)
lg1=legend('window size=1','window size=3','window size=5');
xlabel('迭代次数', 'FontName','宋体','FontSize',8);
ylabel('最佳可利用度', 'FontName','宋体','FontSize',8);
set(gcf,'unit','centimeters','position',[10 10 6 6]);
set(gca,'Position',[0.2 0.16666 0.66666 0.66666]);
% set(gca,'ylim',[0,0.06]);
set(gca,'xlim',[1,100]);
% set(gca,'xtick',x);

