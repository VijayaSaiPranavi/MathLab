
clc;
clear;

f = @(x,y) x^2 + y^2;
grad = @(x,y) [2*x; 2*y];

x = 5;
y = 4;
alpha = 0.1;
e = 0.001;

while norm(grad(x,y)) > e
    g = grad(x,y);

    x = x - alpha*g(1);
    y = y - alpha*g(2);
end

disp('Minimum X:');
disp(x);

disp('Minimum Y:');
disp(y);

disp('Minimum Value:');
disp(f(x,y));
