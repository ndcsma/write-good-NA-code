function [p,currentIter] = bisection(f,a,b,tau,maxIter,displayFlag)
% bisection: performs bisection algorithms to find a root of f(x)  
% usage: p = bisection(f,a,b,tau,maxIter,displayFlag);
%    or: [p,numIters] = bisection(f,a,b,tau,maxIter,displayFlag);
%
% arguments:
%   f - handle to function f(x) with scalar input and output
%   a - left endpoint of initial search interval
%   b - right endpoint of initial search interval
%   tau - accuracy tolerance; difference between the actual root and the 
%       approximation of the root will be less than or equal to tau.
%       Default tau = 1e-3.
%   maxIter - maximum number of iterations to perform. Default maxIter =
%       50.
%   displayFlag - boolean scalar: displayFlag = true prints intermediate
%       and final results to the screen. displayFlag = false prints no
%       results to the screen. Default displayFlag = false.
%
%   p - approximation of the root of f(x) in [a,b]
%   numIters - number of iterations performed
%

% author: Nathan D. Cahill
% email: ndcsma@rit.edu
% date: 6 January 2024

% declare input argument validation
arguments
    f (1,1) {mustBeA(f,'function_handle')}
    a (1,1) {mustBeNumeric,mustBeReal,mustBeFinite}
    b (1,1) {mustBeFinite,mustBeReal,mustBeGreaterThan(b,a)}
    tau (1,1) {mustBePositive,mustBeReal,mustBeFinite} = 1e-3
    maxIter (1,1) {mustBeInteger,mustBePositive,mustBeFinite} = 50
    displayFlag (1,1) {mustBeNumericOrLogical} = false
end

% initialize iteration counter
currentIter = 0;

% compute midpoint of initial interval
p = (a+b)/2;

% compute values of f(x) at left endpoint and midpoint of interval
fa = f(a); 
fp = f(p);

% initialize the upper bound of the accuracy. Note that this upper bound is
% half of the length of the initial interval, or (b-a)/2. Since this is
% equivalent to p-a, which requires fewer operations, we use p-a instead.
maxErr = p - a;

% display initial iteration to screen if displayFlag is true
if displayFlag

    % title line
    fprintf(1,'\nIteration\t\tp\t\t\t\tf(p)\n');

    % initial midpoint of interval
    fprintf(1,'\t%g\t\t%8.6f\t\t%8.6f\n',currentIter,p,fp);

end

% perform iterations until the accuracy is within 10^(-4) or until we find
% an exact root
while (maxErr >= tau) && (fp ~= 0) && (currentIter < maxIter)
    
    if fp*fa > 0 % true if f(a) and f(p) have opposite signs

        % shift the left endpoint of the interval to the midpoint in order
        % to update the interval
        a = p;

        % compute the function value at the updated left endpoint
        fa = f(a);

    else         % true if f(a) and f(p) have the same sign
        
        % shift the right endpoint of the interval to the midpoint in order
        % to update the interval
        b = p;

    end

    % increment the current iteration number
    currentIter = currentIter + 1;

    % update the approximation of the root - it is the midpoint of the new
    % interval
    p = (a+b)/2;

    % compute the value of the function at the updated approximation
    fp = f(p);

    % update the upper bound of the accuracy
    maxErr = maxErr/2;

    % display intermediate result to screen if displayFlag is true
    if displayFlag
        fprintf(1,'\t%g\t\t%8.6f\t\t%8.6f\n',currentIter,p,fp);
    end

end

% display final approximation if displayFlag is true
if displayFlag
    fprintf(1,'\nApproximate Root: \t%8.6f\n',p);
    fprintf(1,'Total Iterations: \t%g\n',currentIter);
    fprintf(1,'Accuracy Within: \t%g\n',maxErr);
end

end
