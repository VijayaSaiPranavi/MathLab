
clc;
clear;

f = @(x,y) x^2 + 2*y^2;

x = 4;
y = 3;

e = 0.001;
alpha = 0.1;

while norm([2*x; 4*y]) > e

    g = [2*x; 4*y];

    x = x - alpha*g(1);
    y = y - alpha*g(2);

end

disp('Optimal X:');
disp(x);

disp('Optimal Y:');
disp(y);

disp('Minimum Value:');
disp(f(x,y));
