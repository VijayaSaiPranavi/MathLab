
clc;
clear;

D = [0 3 inf 7;
     8 0 2 inf;
     5 inf 0 1;
     2 inf inf 0];

n = size(D,1);

% Floyd-Warshall Algorithm
for k = 1:n
    for i = 1:n
        for j = 1:n
            D(i,j) = min(D(i,j), D(i,k) + D(k,j));
        end
    end
end

disp('All-Pairs Shortest Path Matrix:');
disp(D);
