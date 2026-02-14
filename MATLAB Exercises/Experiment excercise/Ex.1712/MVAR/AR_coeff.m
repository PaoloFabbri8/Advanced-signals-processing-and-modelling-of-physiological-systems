function [ARr,Vr]=AR_coeff(dat,p)
% INPUT:
% dat - Matrix of the input data of size  (channels, samples)
% p - model order
%
% OUTPUT:
% ARr - matrix of model coefficients of size (channels , channels, model_order)
% Vr  - matrix of residual noise (channels , channel)
%
%	Copyright (C) 2012-2020 by Maciej Kamiñski <Maciek.Kaminski@fuw.edu.pl> 
%   and Rafa³ Ku¶ <Rafal.Kus@fuw.edu.pl>	
%
%    This program is free software: you can redistribute it and/or modify
%    it under the terms of the GNU General Public License as published by
%    the Free Software Foundation, either version 3 of the License, or
%    (at your option) any later version.
%
%    This program is distributed in the hope that it will be useful,
%    but WITHOUT ANY WARRANTY; without even the implied warranty of
%    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
%    GNU General Public License for more details.
%
%    You should have received a copy of the GNU General Public License
%    along with this program.  If not, see <http://www.gnu.org/licenses/>.

chans=size(dat,1);

[AR,RCF,V] = mvar(dat', p, 1);
ARr=reshape(AR,[chans chans p]);
Vr=reshape(V,[chans chans p+1]);
Vr=squeeze(Vr(:,:,p+1));
