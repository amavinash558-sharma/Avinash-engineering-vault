function [path, cost] = routeOptimization(nodes, edges)

n = size(edges,1);
weights = zeros(n,1);

for i = 1:n
    distance = 1000;   % meters
    speed = 15;        % m/s
    slope = 0.02;      % road slope
    weights(i) = evEnergyModel(distance, speed, slope);
end

G = digraph(edges(:,1), edges(:,2), weights);

[path, cost] = shortestpath(G, 1, 5);

end
