%% form embedding matrix (for entropy computation)
% Y: (quantized) input multiple time series, dimension M*N
% V: list of candidates, dimension Nc*2, Nc is number of candidates; 1st column: index of the signal; 2nd column: index of the lag
% A: output matrix of the vectors specified from the signals Y according to the list V
% B: complete matrix with added the current samples as first column

function B=buildvectors(Y,j,V)

if isempty(V) % if no conditioning, simply returns the j-th column of data
    B=Y(:,j);
else
    [N,M]=size(Y);
    Nc=size(V,1); % number of candidates

    Lmax=max(V(:,2)); %maximum lag (across all signals)

    A=NaN*ones(N-Lmax,Nc);
    for n=Lmax+1:N
        for i=1:Nc             
		A(n-Lmax,i)=Y(n-V(i,2),V(i,1)); 
        end
    end
    B=[Y((Lmax+1:N)',j) A]; % add current value
end
