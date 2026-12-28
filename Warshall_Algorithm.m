clc;
clear;

A = [0 1 0 0;
     0 0 1 0;
     0 0 0 1;
     0 0 0 0];

n = size(A,1);

R = A | eye(n);

for k = 1:n
    for i = 1:n
        for j = 1:n
            R(i,j) = R(i,j) | (R(i,k) & R(k,j));
        end
    end
end

disp('Original Adjacency Matrix:');
disp(A);

disp('Transitive Closure:');
disp(R);
