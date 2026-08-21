% fzeroScript.m: this code performs rootfinding using MATLAB's built-in
% fzero function, using both examples that we've been using to explore the 
% bisection algorithm. 

%%
% The first example is approximating the root of the function 
% f(x) = x^3 + 4*x^2 - 10 over the interval [1,2] to an accuracy that is 
% within 10^(-4). 

% define the function f(x)
f = @(x) x.^3 + 4*(x.^2) - 10;

% define initial interval
x0 = [1 2];

% set options for optimization - accuracy tolerance and intermediate
% display of results
opts = optimset('TolX',10^(-4),...
    'Display','iter');

% approximate root using fzero
p = fzero(f,x0,opts);

%%
% The second example is approximating the root of the function 
% f(x) = (x - pi)*(1 + x^2)*exp(pi-x) over the interval [2,4] to an 
% accuracy that is within 10^(-5). 

%define the function f(x)
f = @(x) (x - pi).*(1 + x.^2).*exp(pi-x);

% define initial interval
x0 = [2 4];

% set options for optimization - accuracy tolerance and intermediate
% display of results
opts = optimset('TolX',10^(-4),...
    'Display','iter');

% approximate root using fzero
p = fzero(f,x0,opts);
