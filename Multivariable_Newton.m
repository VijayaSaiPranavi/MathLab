
clc;
clear;

syms x y

f = (x-2)^2 + (y-4)^2;

g = gradient(f,[x,y]);
H = hessian(f,[x,y]);

point = [0;0];

for i = 1:5

    G = double(subs(g,[x,y],point.'));
    H1 = double(subs(H,[x,y],point.'));

    point = point - H1\G;

end

disp('Optimal Point:');
disp(point);

disp('Minimum Value:');
disp(double(subs(f,[x,y],point.')));
