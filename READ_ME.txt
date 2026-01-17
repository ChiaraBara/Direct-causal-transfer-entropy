Direct-causal-transfer-entropy - Matlab toolbox for the estimation of model-based and model-free direct causality measures

It includes scripts for reproducing figures of the manuscript "Direct causality measures unravel complex networks of cardiovascular dynamics and their modifications with postural stress" submitted to PLOS Computational Biology.

References:
- Schiatti L, Nollo G, Rossato G, Faes L. Extended Granger causality: a new tool to identify the structure of physiological networks. Physiological measurement. 2015;36(4):827.
- Faes L, Kugiumtzis D, Nollo G, Jurysta F, Marinazzo D. Estimating the decomposition of predictive information in multivariate systems. Physical Review E. 2015;91(3):032904.

Data description
_________________

data_example - Matrix reporting in column physiological time series (in order: AC, MAP, RR, RESP) for a representative subject and condition.
time_domain_measures - Results of classical time domain analysis. It contains the arrays of the mean and standard deviation values of RR, MAP, and AC time series computed for each subject (in column) and condition (in row), as well as of the respiratory rate and tidal volume evaluated on the breathing signals.
causality_measures - Results of information-theoretic causal analysis. It contains structures reporting for the two investigated conditions (in cells) the mean and the standard deviation of the conditional causal measures evaluated over the whole cohort (mean_ and std_ structures), together with the number of subjects for which each link is statistically significant (sign_ structures) for both linear (_cGC_MB structures) and nearest-neighbor (_cTE_MF structures) approaches. The results of the statistical comparison between the two experimental conditions performed by using the Wilcoxon signed rank test with the FDR correction are also reported (pvalue_delta_ structures). Each matrix is organized reporting in the (id,it) element the values related to the causality from the id-th driver to the it-th target, where order of both drivers and targets is MAP, AC, RR, and RESP.


Scripts description
___________________

script_example - Script performing causality analysis for a representative subject. Conditional causality measures are computed via both MB and MF approaches by considering each possible direct link between the four involved time series. Significance analysis by means of surrogate data analysis approach is perfomed. Resulting figures depict for each of the link (each subplot refers to a specific target) a barplot reporting the conditional causality value obtained for the original series and the distributions of the values obtained on one-hundred surrogate generated data, indicating with an asterisk it the computed measure for the specific subject and condition is deemed as statistically significant.
fig2 - Script reproducing the results of the classical time domain analysis, i.e., the figure 2 of the manuscript.
fig3 - Script reproducing the results of the information-theoretic causal analysis, i.e., the figure 3 of the manuscript.


Main computational functions 
____________________________

AR_filter - High-pass autoregressive filter
egc_SetLag - Sets the vector of indexes for series and lags to be used in Conditional Entropy estimation
idMVAR - Identification of strictly casual MVAR model
mos_idMVAR - Model Order Selection for identification strictly causal MVAR model
egc_LinReg - Linear regression 
egc_LinReg_Ftest - Statistics of difference in conditional entropies estimated through linear regression
egc_gceMVAR_prior - Granger Causality estiamtion from extended MVAR model
its_SetLag - Sets the vector of indexes for series and lags to be used for conditioning
buildvectors - Generate of the observation matrix
its_CMIknn - k-nearest neighbor estimation of Conditional Mutual Information
its_NUEknn - Nonuniform mixed embedding for Conditional Mutual Information based on nearest neighbors
its_PTEknn - k-nearest neighbor estimation of the Partial Transfer Entropy
surriaafft - Generate surrogate data ....
surrshuf - Generate surrogate data shuffling time series samples randomly
nn_search, nn_prepare, range_search - mex functions for nearest neighbors searching and counting


Other functions
_______________
discretization - Discretize a series by using the binning approach
funct_notboxplot_stattest - Boxplot and individual values of two distributions comapred through Wilcoxon signed
rank test for paired data.
four_node_graph_colormap - Representation of a four-node directional network where the color of the arrow are indicative of causality measures mean values and the width of the significancy class according to surrogate data analysis.
four_node_graph_pvalue - Representation of a four-node directional network indicative of a comparison between two condition where the color of the arrow indicate a positive (red) or negative (blue) variation and the width the resulting statistical pvalue. 
