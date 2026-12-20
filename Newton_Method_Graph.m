
clc;
clear;
close all;

f = @(x) x.^2 - 6*x + 10;
df = @(x) 2*x - 6;
ddf = @(x) 2;

x = 1;
history = x;

for i = 1:10
    x = x - df(x)/ddf(x);
    history(end+1) = x;
end

t = -1:0.1:7;

plot(t,f(t),'b','LineWidth',2);
hold on;

plot(history,f(history),'ro-','LineWidth',1.5);

xlabel('X');
ylabel('f(X)');
title('Newton Optimisation Method');
legend('Function','Iteration Points');
grid on;
