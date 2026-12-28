clc;
clear;

pigeons = input('Enter number of objects: ');
holes = input('Enter number of containers: ');

minimum = ceil(pigeons / holes);

fprintf('Minimum guaranteed objects in one container: %d\n',minimum);

if pigeons > holes
    fprintf('At least one container must contain more than one object.\n');
else
    fprintf('No container is guaranteed to have multiple objects.\n');
end
