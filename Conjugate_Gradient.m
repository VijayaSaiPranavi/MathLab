
clc;
clear;

A = [4 1; 1 3];
b = [-1; -2];

x = [0; 0];

r = b - A*x;
p = r;

for i = 1:10

    alpha = (r'*r)/(p'*A*p);

    x = x + alpha*p;

    r_new = r - alpha*A*p;

    if norm(r_new) < 0.001
        break;
    end

    beta = (r_new'*r_new)/(r'*r);

    p = r_new + beta*p;
    r = r_new;

end

disp('Optimal Solution:');
disp(x);

disp('Minimum Value:');
disp(0.5*x'*A*x - b'*x);
