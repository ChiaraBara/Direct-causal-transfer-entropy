clear all; close all; clc;

load('time_domain_measures.mat');

addpath([pwd,'/plotting_functions/']);

ticks = {'REST','HUT'};

%%% RR,MAP,AC,RESP
colors = [229/255 30/255 30/255;
    145/255 204/255 216/255;
    255/255 185/255 87/255;
    0 178/255 66/255];

figure;
subplot(2,4,1);
funct_notboxplot_stattest([mean_RR(1,:)', mean_RR(2,:)'],ticks,colors(1,:));
ylabel('\mu_H [ms]');
subplot(2,4,2);
funct_notboxplot_stattest([mean_MAP(1,:)', mean_MAP(2,:)'],ticks,colors(2,:));
ylabel('\mu_M [mmHg]');
subplot(2,4,3);
funct_notboxplot_stattest([mean_AC(1,:)', mean_AC(2,:)'],ticks,colors(3,:));
ylabel('\mu_C [L/mmHg]');
subplot(2,4,4);
funct_notboxplot_stattest([resp_rate(1,:)', resp_rate(2,:)'],ticks,colors(4,:)); 
ylabel('f_R [1/min]');
subplot(2,4,5);
funct_notboxplot_stattest([std_RR(1,:)', std_RR(2,:)'],ticks,colors(1,:));
ylabel('\sigma_H [ms]');
subplot(2,4,6);
funct_notboxplot_stattest([std_MAP(1,:)', std_MAP(2,:)'],ticks,colors(2,:));
ylabel('\sigma_M [mmHg]');
subplot(2,4,7);
funct_notboxplot_stattest([std_AC(1,:)', std_AC(2,:)'],ticks,colors(3,:));
ylabel('\sigma_C [L/mmHg]');
subplot(2,4,8);
funct_notboxplot_stattest([tidal_volume(1,:)', tidal_volume(2,:)'],ticks,colors(4,:)); 
ylabel('TV [L]');
set(gcf,'Position',[170,230,1044,420]);