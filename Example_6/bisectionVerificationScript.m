% bisectionVerificationScript.m: this code attempts to verify our
% implementation of the bisection algorithm by using it to approximate 
% the root of the function f(x) = (x - pi)*(1 + x^2)*exp(pi-x) over the 
% interval [2,4] to an accuracy that is within 10^(-5).

% Analytically, we can see that f(x) has a unique root at x = pi. This
% function (and the corresponding interval [2,4]) is a good test case
% because we know that the true root (pi) is irrational, yet the midpoints 
% of each successive interval will all be rational in exact arithmetic.

% define function f(x)
f = @(x) (x - pi).*(1 + x.^2).*exp(pi-x);

% define endpoints of initial interval
a = 2; b = 4;

% define accuracy tolerance
tau = 10^(-5);

% define maximum number of iterations
N = 100;

% approximate root using bisection
[p,numIters] = bisection(f,a,b,tau,N,true);
