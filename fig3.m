clear all; close all; clc;

%% open cardiovascular data
load('causality_measures.mat');

conditions={'REST','HUT'};
ngroups = length(conditions);

name_node = {'M';'C';'H';'R'};
nsub = 39;

%% MB
Tlim_MB = [0.02, 0.226];

[N,M] = size(sign_cGC_MB{1,1});
th_sub = ceil(nsub.*[0.25 0.5 0.75]);
for ic = 1:ngroups
    w_sign_cGC_MB{1,ic} = zeros(N,M);
    r1 = find(sign_cGC_MB{1,ic}>=th_sub(1) & sign_cGC_MB{1,ic}<th_sub(2)); w_sign_cGC_MB{1,ic}(r1) = 1;
    r2 = find(sign_cGC_MB{1,ic}>=th_sub(2) & sign_cGC_MB{1,ic}<th_sub(3)); w_sign_cGC_MB{1,ic}(r2) = 3;
    r3 = find(sign_cGC_MB{1,ic}>=th_sub(3)); w_sign_cGC_MB{1,ic}(r3) = 7;
end

four_node_graph_colormap(mean_cGC_MB{1,1},Tlim_MB,w_sign_cGC_MB{1,1},name_node);
title('MB: REST');

four_node_graph_colormap(mean_cGC_MB{1,2},Tlim_MB,w_sign_cGC_MB{1,2},name_node);
title('MB: HUT');

h1_cGC_MB = (w_sign_cGC_MB{1,1}>=3 | w_sign_cGC_MB{1,2}>=3);
h_cGC_MB = (pvalue_delta_cGC_MB < 0.05); h_cGC_MB = (h_cGC_MB & h1_cGC_MB);

delta_cGC_MB = mean_cGC_MB{1,2}-mean_cGC_MB{1,1};
deltasign_cGC_MB = -1*ones(size(pvalue_delta_cGC_MB));
deltasign_cGC_MB(find(delta_cGC_MB>0)) = 1;
pLim = [0 0.05];

four_node_graph_pvalue(h_cGC_MB,pvalue_delta_cGC_MB,deltasign_cGC_MB,pLim,name_node);
title('MB: HUT vs. REST');

%% MF
Tlim_MB = [0.002, 0.159];

[N,M] = size(sign_cTE_MF{1,1});
th_sub = ceil(nsub.*[0.25 0.5 0.75]);
for ic = 1:ngroups
    w_sign_cTE_MF{1,ic} = zeros(N,M);
    r1 = find(sign_cTE_MF{1,ic}>=th_sub(1) & sign_cTE_MF{1,ic}<th_sub(2)); w_sign_cTE_MF{1,ic}(r1) = 1;
    r2 = find(sign_cTE_MF{1,ic}>=th_sub(2) & sign_cTE_MF{1,ic}<th_sub(3)); w_sign_cTE_MF{1,ic}(r2) = 3;
    r3 = find(sign_cTE_MF{1,ic}>=th_sub(3)); w_sign_cTE_MF{1,ic}(r3) = 7;
end

four_node_graph_colormap(mean_cTE_MF{1,1},Tlim_MB,w_sign_cTE_MF{1,1},name_node);
title('MF: REST');

four_node_graph_colormap(mean_cTE_MF{1,2},Tlim_MB,w_sign_cTE_MF{1,2},name_node);
title('MF: HUT');

h1_cTE_MF = (w_sign_cTE_MF{1,1}>=3 | w_sign_cTE_MF{1,2}>=3);
h_cTE_MF = (pvalue_delta_cTE_MF < 0.05); h_cTE_MF = (h_cTE_MF & h1_cTE_MF);

delta_cTE_MF = mean_cTE_MF{1,2}-mean_cTE_MF{1,1};
deltasign_cTE_MF = -1*ones(size(pvalue_delta_cTE_MF));
deltasign_cTE_MF(find(delta_cTE_MF>0)) = 1;
pLim = [0 0.05];

four_node_graph_pvalue(h_cTE_MF,pvalue_delta_cTE_MF,deltasign_cTE_MF,pLim,name_node);
title('MF: HUT vs. REST');