%% iterative amplitude adjusted fourier tranform surrogates 
% algorithm of Schreiber e Schmitz - Physical Review Letters 1996

% y: time series
% nit: number of iteration (default 7)
% stop: 'spe' with the same spectrum (default), 'dis' with the same distribution

function ys=surriaafft(y,nit,stop)

error(nargchk(1,3,nargin));
if nargin < 3, stop='spe'; end 
if nargin < 2, nit=7; end 

[ysorted,~]=sort(y); % from the lowest to the highest value
my=abs(fft(y));
ys=surrshuf(y); % shuffling

for i=1:nit
    % step 1: 
    faseys=angle(fft(ys));
    fys=my.*(cos(faseys)+1i*sin(faseys));
    ys=ifft(fys); ys=real(ys);
    ys=ys-mean(ys);

    % step 2: 
    [~,ysindice]=sort(ys);
    ypermuted=zeros(length(y),1);
    for ii=1:length(y)
        ypermuted(ysindice(ii))=ysorted(ii);
    end
    ys=ypermuted;

end

if stop == 'spe'
    faseys=angle(fft(ys));
    fys=my.*(cos(faseys)+1i*sin(faseys));
    ys=ifft(fys);ys=real(ys);
    ys=ys-mean(ys);
end




