clc;
clear;

G = [0 4 2 0 0;
     4 0 1 5 0;
     2 1 0 8 10;
     0 5 8 0 2;
     0 0 10 2 0];

n = size(G,1);
source = 1;

dist = inf(1,n);
visited = false(1,n);

dist(source) = 0;

for count = 1:n

    temp = dist;
    temp(visited) = inf;

    [minDist,u] = min(temp);

    if isinf(minDist)
        break;
    end

    visited(u) = true;

    for v = 1:n
        if G(u,v) > 0 && ~visited(v)
            newDist = dist(u) + G(u,v);

            if newDist < dist(v)
                dist(v) = newDist;
            end
        end
    end
end

disp('Shortest distances from source vertex:');
disp(dist);
