%% GRANGER CAUSALITY FROM EXTENDED MVAR MODEL: Y(n)=B(0)Y(n)+B(1)Y(n-1)+...+B(p)Y(n-p)+U(n)
% estimates Granger causality in multiple time series from MVAR model fitted on data
% performs also row-by-row eMVAR identification (with vector least squares)
% here the direction of instantaneous effects is passed to the function through ZeroLag

%%% input:
% Y, M*N matrix of time series (each time series is in a row)
% p, model order
% ZeroLag, M*M matrix with 1 in the position ij when an instantaneous effect has been assignd from j to i

%%% output:
% EGC, M*M extended Granger Causality matrix - ij element is the eGC from j to i
% p_val, p values of F test associated to GC causality
% Bm=[B(1)...B(p)], M*pM matrix of the estimated extended MVAR model coefficients
% B0: M*M matrix of instantaneous effects
% Sw, estimated M*M input covariance matrix
% SigmaR, M*M matrix of restricted regression residual variances

function [EGC,p_val,Bm,B0,Sw,SigmaR,ECR]=egc_gceMVAR_prior(Y,p,ZeroLag)

M=size(Y,1);
tau=ones(1,M);
u=ones(1,M);
p_vett=p*ones(1,M);

% Unrestricted regressions
Bm=NaN*ones(M,p*M);
B0=zeros(M,M);
SigmaU=NaN*ones(M,M);
for jj=1:M
    [Vu]=egc_SetLag(p_vett,tau,u,ZeroLag(jj,:));
    Nu(jj)=size(Vu,1); %number of coeff for unrestricted regression
    [Sigma,Upu,coeff]=egc_LinReg(Y',jj,Vu);  % execute linear regression
    SigmaU(jj,:)=Sigma;
    Upred(:,jj)=Upu; % residuals unrestricted regression
    for k=1:size(Vu,1)
        if Vu(k,2)==0
            B0(jj,Vu(k,1))=coeff(k);
        else
            Bm(jj,M*(Vu(k,2)-1)+Vu(k,1))=coeff(k);
        end
    end
end
Sw=cov(Upred);
Sw=diag(diag(Sw));

% restricted regressions
SigmaR=NaN*ones(M,M); p_val=NaN*ones(M,M);
for jj=1:M
    for ii=1:M
        p_r=p_vett; p_r(ii)=0;
        ZeroLag_tmp=ZeroLag(jj,:);
        ZeroLag_tmp(ii)=0;
        Vr=egc_SetLag(p_r,tau,u,ZeroLag_tmp);
        [Sigma,Upr,un]=egc_LinReg(Y',jj,Vr); % execute linear regression
        SigmaR(jj,ii)=Sigma;
        % Ftest for significance
        Nr=size(Vr,1);%number of coeff for restricted regression
        p_val(jj,ii) = egc_LinReg_Ftest(Upred(:,jj),Upr',Nu(jj),Nr);        
    end
end

EGC=log(SigmaR./SigmaU); % Geweke causality ratio 
ECR=(SigmaR-SigmaU)./SigmaR; %causality ratio 
% ECR=(log(SigmaR)-log(SigmaU))./log(SigmaR); %causality ratio 

end





