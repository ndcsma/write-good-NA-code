% bisectionScript.m: this code uses the bisection algorithm to approximate 
% the root of the function f(x) = x^3 + 4*x^2 - 10 over the interval [1,2] 
% to an accuracy that is within 10^(-4).

% specify endpoints of initial interval
a = 1; b = 2;

% compute midpoint of initial interval
p = (a+b)/2;

% compute values of f(x) at left endpoint and midpoint of interval
fa = a^3 + 4*a^2 - 10; 
fp = p^3 + 4*p^2 - 10;

% initialize the upper bound of the accuracy. Note that this upper bound is
% half of the length of the initial interval, or (b-a)/2. Since this is
% equivalent to p-a, which requires fewer operations, we use p-a instead.
maxErr = p - a;

% perform iterations until the accuracy is within 10^(-4) or until we find
% an exact root
while (maxErr >= 10^(-4)) && (fp ~= 0)
    
    if fp*fa > 0 % true if f(a) and f(p) have opposite signs

        % shift the left endpoint of the interval to the midpoint in order
        % to update the interval
        a = p;

        % compute the function value at the updated left endpoint
        fa = a^3 + 4*a^2 - 10;

    else         % true if f(a) and f(p) have the same sign
        
        % shift the right endpoint of the interval to the midpoint in order
        % to update the interval
        b = p;
    end

    % update the approximation of the root - it is the midpoint of the new
    % interval
    p = (a+b)/2;

    % compute the value of the function at the updated approximation
    fp = p^3 + 4*p^2 - 10;

    % update the upper bound of the accuracy
    maxErr = maxErr/2;
end

% enable display of many digits
format long

% display the final approximation to the root
p