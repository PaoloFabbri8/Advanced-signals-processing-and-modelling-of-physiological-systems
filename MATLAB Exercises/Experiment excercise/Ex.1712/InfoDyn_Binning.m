%% SELF ENTROPY WITH BINNING and NON-UNIFORM EMBEDDING
% Courtesy of Prof. Luca Faes

% Computes the self entropy of a scalar target variable (column jj of Y)
% V= assigned embedding vector (only the components of jj are used)

%%% inputs are:
% Y: data matrix (N*M).
% jj: index of target variable si specifica quali delle colonne si vuole
% utilizare.
% V: vector of candidates (to be pre-determined from uniform embedding or using CEnu_bin.m)
% c: n. of quantization levels for binning
% quantizza: set at 'n' to skip quantization (if you pass data already quantized)
% p è il numero di lag utilizzati

function out=InfoDyn_Binning(Y,p,jj,c,quantizza)


V=[ones(p,1) (1:p)'];

Y=Y(:,jj); %we will use only the target

% time series uniform quantization (UQ)
if ~exist('quantizza'), quantizza='y'; end
if quantizza=='n'
    Yq=Y;
else
    Yq=its_quantization(Y,c)-1;
end

% Hy=its_Ebin(Yq(:,jj),c,'n');
Hy=its_Ebin(Yq,c,'n',exp(1));

if isempty(V)
    out.Hy=Hy;
    out.Hy_y=Hy;
    out.Sy=0;
%     SE=0;
    return
end


% tmp=V(:,1);
% V=V(tmp==1,:); %remove components other than jj

M_yY=its_buildvectors(Yq,1,V);
M_Y=M_yY(:,2:end);

if isempty(M_Y)
    Hy_y=Hy;
else
    Hy_y=its_CEbin(M_yY);
end

Sy=Hy-Hy_y;

out.Hy=Hy;
out.Hy_y=Hy_y;
out.Sy=Sy;


end




%% Binning Estimation of the Shannon Entropy
% Computes the shannon entropy of the columns of the matrix A
function e=its_Ebin(Y,c,quantizza,base)

[n,M]=size(Y);

% time series uniform quantization (UQ)
% if ~exist('base'), base=exp(1); end %%%
if ~exist('quantizza'), quantizza='y'; end
if quantizza=='n'
    Yq=Y;
else
    for m=1:M
        Yq(:,m)=its_quantization(Y(:,m),c)-1;
    end
end
Q=Yq;

%%% compute Shannon entropy
% count identical patterns inside the matrix A (cnt)
% [n,M]=size(A);
% Q=A;
cnt=[];
while ~isempty(Q)
    cmp=[];
    for m=1:M
        cmp=[cmp Q(:,m)==Q(1,m)];
    end
    tmp=(sum(cmp,2)==M);
    cnt=[cnt; sum(tmp)];
    Q(tmp,:)=[];
end

%%% Entropy of A
p=cnt./n;
e=0;
for i=1:length(cnt)
   if p(i)== 0
   else
      e=e-p(i)*log(p(i))/log(base);
   end   
end

end


%% Binning Estimation of the Conditional Entropy
% Computes the conditional entropy of the first column of B conditioned to the remaining columns (A)
% uses the fast version which recalls countmember.m
% NB: B has to be in quantized form

function [ce,e2,e]=its_CEbin(B)

%% compute Conditional entropy
yj=B(:,1); 
A=B; A(:,1)=[];

% count identical patterns inside restricted matrix A (cnt) and total matrix B (cnt2)
[n,M]=size(A);
Q=A;
cnt=[];cnt2=[];
while ~isempty(Q)
    cmp=[];
    for m=1:M
        cmp=[cmp Q(:,m)==Q(1,m)];
    end
    tmp=(sum(cmp,2)==M);
    cnt=[cnt; sum(tmp)];
    cnt2=[cnt2; its_countmember(unique(yj(tmp)),yj(tmp))];
    Q(tmp,:)=[]; yj(tmp,:)=[];
end

%%% Entropy of A
p=cnt./n;
e=0;
for i=1:length(cnt)
   if p(i)== 0
   else
      e=e-p(i)*log(p(i));
   end   
end

%%% Entropy of B
p2=cnt2./n;
e2=0;
for i=1:length(cnt2)
   if p2(i)== 0
   else
      e2=e2-p2(i)*log(p2(i));
   end   
end

%%% Conditional Entropy
ce=e2-e;
end

%%
function C = its_countmember(A,B)
% COUNTMEMBER - count members
%
%   C = COUNTMEMBER(A,B) counts the number of times the elements of array A are
%   present in array B, so that C(k) equals the number of occurences of
%   A(k) in B. A may contain non-unique elements. C will have the same size as A.
%   A and B should be of the same type, and can be cell array of strings.
%
%   Examples:
%     countmember([1 2 1 3],[1 2 2 2 2]) 
%        -> 1     4     1     0
%     countmember({'a','b','c'},{'a','x','a'}) 
%        -> 2     0     0
%
%   See also ISMEMBER, UNIQUE, HISTC

% for Matlab R13 and up
% version 1.2 (dec 2008)
% (c) Jos van der Geest
% email: jos@jasen.nl

% History:
% 1.0 (2005) created
% 1.1 (??): removed dum variable from [AU,dum,j] = unique(A(:)) to reduce
%    overhead
% 1.2 (dec 2008) - added comments, fixed some spelling and grammar
%    mistakes, after being selected as Pick of the Week (dec 2008)

error(nargchk(2,2,nargin)) ;

if ~isequal(class(A),class(B)),
    error('Both inputs should be the same class.') ;
end
if isempty(B),
    C = zeros(size(A)) ;
    return
elseif isempty(A),
    C = [] ;
    return
end

% which elements are unique in A, 
% also store the position to re-order later on
[AU,j,j] = unique(A(:)) ; 
% assign each element in B a number corresponding to the element of A
[L, L] = ismember(B,AU) ; 
% count these numbers
N = histc(L(:),1:length(AU)) ;
% re-order according to A, and reshape
C = reshape(N(j),size(A)) ;    
end



%% quantizes the series y with c quantization levels
% y: input series, column data
% c: number of quantization levels
function x=its_quantization(y,c)

% clear; close all; clc;
% y=[9 0.2 0.1 0.8 6.3 9.9 8.2 5.1 7 4.2 3.1 4 8 0.9 9.8 9.1]';
% c=6;

n=size(y,1);

x=zeros(n,1);
ma=max(y); mi=min(y);
q=(ma-mi)/c; % amplitude of quantization level

l=zeros(c,1);
for i=1:c %quantization levels
   l(i)=mi+i*q;
end

for i=1:n
   j=1;
   while (y(i)>=l(j))&&(j<c)
      j=j+1;
   end
   x(i)=j;
end

end

function B=its_buildvectors(Y,j,V)

% clear;close all;clc;
% tmp=[5 0 0 0 3 5 4 3 4 2 1 2 4 0 5 5]'; Y =[tmp tmp tmp];
% Y=[(1:10)' (11:20)' (21:30)'];
% V=[1 1; 1 3; 2 4; 3 1; 2 1]; % V=[y1(n-1),y1(n-3),y2(n-4),y3(n-1),y2(n-1)]
% V=[1 1; 2 2];
% j=1;


if isempty(V) %if no conditioning, give back the jth series of Y
    B=Y(:,j);
else
    [N,M]=size(Y);
    Nc=size(V,1); % number of candidates

    Lmax=max(V(:,2)); %maximum lag (across all signals)

    A=NaN*ones(N-Lmax,Nc);
    for n=Lmax+1:N
        for i=1:Nc %fill the i-th row of A
            A(n-Lmax,i)=Y(n-V(i,2),V(i,1)); 
        end
    end
    B=[Y((Lmax+1:N)',j) A]; % add current value
end

end












