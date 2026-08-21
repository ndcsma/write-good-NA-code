% bisectionScript.m: this code uses the bisection algorithm to approximate 
% the root of the function f(x) = x^3 + 4*x^2 - 10 over the interval [1,2] 
% to an accuracy that is within 10^(-4).

% define function f(x)
f = @(x) x.^3 + 4*(x.^2) - 10;

% define endpoints of initial interval
a = 1; b = 2;

% define accuracy tolerance
tau = 10^(-4);

% define maximum number of iterations
N = 100;

% approximate root using bisection
% This example purposefully adds an error.
% See if you can try to generate other errors!
[p,numIters] = bisection(f,b,a,1e-6,N,true);
