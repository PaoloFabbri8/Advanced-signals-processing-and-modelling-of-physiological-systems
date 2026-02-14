function [H, A_out] = mvar_H(Ar, f, Fs)

p =size(Ar,3);
Nf = length(f);
chan = size(Ar,1);
H = complex(zeros(chan,chan,Nf));
A_out = complex(zeros(chan,chan,Nf));

z= zeros(p,Nf);
for m = 1:p
       z(m,:)= exp(-m*2*pi*1j*f/Fs);
end
for fi = 1:length(f)
    A = eye(chan,chan);
    for m = 1:p
       A = A - squeeze(Ar(:,:,m))*z(m,fi);    
    end
    H(:,:,fi) = A^(-1);
    A_out(:,:,fi) = A;
end

end