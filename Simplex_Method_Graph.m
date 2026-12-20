
clc;
clear;
close all;

% Objective function
f = [-3; -2];

% Constraints
A = [1 1;
     1 0;
     0 1];

b = [4; 2; 3];

% Lower bounds
lb = [0; 0];

% Solve using Simplex solver
[x, z] = linprog(f,A,b,[],[],lb,[]);

% Display results
disp('Optimal Solution:');
disp(x);

disp('Maximum Value:');
disp(-z);

% Plot feasible region
[X,Y] = meshgrid(0:0.1:5,0:0.1:5);

feasible = (X+Y <= 4) & (X <= 2) & (Y <= 3);

figure;

contourf(X,Y,double(feasible),[1 1]);
hold on;

% Constraint lines
x1 = 0:0.1:5;

plot(x1,4-x1,'r','LineWidth',2);
xline(2,'b','LineWidth',2);
yline(3,'g','LineWidth',2);

% Optimal point
plot(x(1),x(2),'ko',...
    'MarkerSize',10,...
    'MarkerFaceColor','y');

xlabel('X');
ylabel('Y');

title('Simplex Method - Feasible Region');

legend('Feasible Region',...
       'x + y = 4',...
       'x = 2',...
       'y = 3',...
       'Optimal Point');

grid on;
axis([0 5 0 5]);
