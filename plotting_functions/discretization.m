function yd=discretization(y,ylimit,c)

[n,m]=size(y);

yd=zeros(n,m);
ma=ylimit(2); mi=ylimit(1);
q=(ma-mi)/c; % amplitude of quantization level

l=zeros(c,1);
for i=1:c %quantization levels
   l(i)=mi+i*q;
end

for i=1:n
    for k=1:m
       j=1;
       while (y(i,k)>=l(j))&&(j<c)
          j=j+1;
       end
       yd(i,k)=j;
    end
end

end

