
clc;
clear;

f = @(x,y) (x-3)^2 + (y-2)^2;

x = 0;
y = 0;

step = 1;
e = 0.001;

while step > e

    old = f(x,y);

    if f(x+step,y) < f(x,y)
        x = x+step;
    elseif f(x-step,y) < f(x,y)
        x = x-step;
    end

    if f(x,y+step) < f(x,y)
        y = y+step;
    elseif f(x,y-step) < f(x,y)
        y = y-step;
    end

    if f(x,y) >= old
        step = step/2;
    end

end

disp('Optimal X:');
disp(x);

disp('Optimal Y:');
disp(y);

disp('Minimum Value:');
disp(f(x,y));
