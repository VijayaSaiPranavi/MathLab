
clc;
clear;
close all;

f = @(x,y) (x-2).^2 + 2*(y+1).^2 + 0.5*x.*y;

x = 5;
y = 5;

alpha = 0.1;
iterations = 100;

history = zeros(iterations,1);

for i = 1:iterations

    % Optimize x while keeping y fixed
    dx = 2*(x-2) + 0.5*y;
    x = x - alpha*dx;

    % Optimize y while keeping x fixed
    dy = 4*(y+1) + 0.5*x;
    y = y - alpha*dy;

    history(i) = f(x,y);
end

fprintf('Optimal x = %.4f\n',x);
fprintf('Optimal y = %.4f\n',y);
fprintf('Minimum value = %.4f\n',f(x,y));

plot(history,'LineWidth',2);
xlabel('Iterations');
ylabel('Function Value');
title('Coordinate Descent');
grid on;
