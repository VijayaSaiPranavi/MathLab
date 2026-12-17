
clc;
clear;

f = @(x) x^2 - 8*x + 16;
df = @(x) 2*x - 8;

x = 0;
alpha = 0.1;
e = 0.001;

while abs(df(x)) > e
    x = x - alpha*df(x);
end

disp('Minimum point:');
disp(x);

disp('Minimum value:');
disp(f(x));
