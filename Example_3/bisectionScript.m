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
[p,numIters] = bisection(f,a,b,tau,N);

% display output message to screen
fprintf(1,'\nApproximate Root: \t%6.4f\n',p);
fprintf(1,'Iterations: \t\t%g\n\n',numIters);
