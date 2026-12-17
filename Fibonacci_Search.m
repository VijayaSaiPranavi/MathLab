
clc;
clear;

f = @(x) x^2 - 6*x + 10;

a = 0;
b = 5;
n = 10;

F = zeros(1,n+1);
F(1) = 0;
F(2) = 1;

for i = 3:n+1
    F(i) = F(i-1) + F(i-2);
end

for k = 1:n-1
    x1 = a + (F(n-k)/F(n-k+2))*(b-a);
    x2 = a + (F(n-k+1)/F(n-k+2))*(b-a);

    if f(x1) > f(x2)
        a = x1;
    else
        b = x2;
    end
end

xmin = (a+b)/2;

disp('Minimum point:');
disp(xmin);

disp('Minimum value:');
disp(f(xmin));
