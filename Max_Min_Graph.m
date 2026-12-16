
clc;
clear;
close all;

syms x

f = x^3 - 6*x^2 + 9*x + 1;

df = diff(f, x);
critical = double(solve(df == 0, x));

x_values = -1:0.1:5;
y_values = double(subs(f, x, x_values));

plot(x_values, y_values, 'b', 'LineWidth', 2);
hold on;

for i = 1:length(critical)
    y = double(subs(f, x, critical(i)));
    plot(critical(i), y, 'ro', 'MarkerSize', 8, ...
        'MarkerFaceColor', 'r');
end

xlabel('X-axis');
ylabel('Y-axis');
title('Maximum and Minimum Points');
legend('Function', 'Critical Points');
grid on;
hold off;
