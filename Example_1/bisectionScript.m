a = 1; b = 2;
p = (a+b)/2;
fa = a^3 + 4*a^2 - 10; 
fp = p^3 + 4*p^2 - 10;
maxErr = p - a;
while (maxErr >= 10^(-4)) && (fp ~= 0)
    if fp*fa > 0
        a = p;
        fa = a^3 + 4*a^2 - 10;
    else
        b = p;
    end
    p = (a+b)/2;
    fp = p^3 + 4*p^2 - 10;
    maxErr = maxErr/2;
end

format long
p