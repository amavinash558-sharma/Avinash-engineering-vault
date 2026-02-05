clc;
clear;

disp('MAIN FILE STARTED');

[nodes, edges] = mapData();

disp('MAP LOADED');

[path, cost] = routeOptimization(nodes, edges);

disp('PATH FOUND');
disp(path);

disp('ENERGY USED');
disp(cost);

results(nodes, path);

disp('GRAPH FUNCTION CALLED');

