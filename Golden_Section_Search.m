
clc;
clear;

f = @(x) x^2 - 4*x + 5;

a = 0;
b = 5;
e = 0.001;

r = (sqrt(5)-1)/2;

while abs(b-a) > e
    x1 = b - r*(b-a);
    x2 = a + r*(b-a);

    if f(x1) < f(x2)
        b = x2;
    else
        a = x1;
    end
end

xmin = (a+b)/2;

disp('Minimum point:');
disp(xmin);

disp('Minimum value:');
disp(f(xmin));
