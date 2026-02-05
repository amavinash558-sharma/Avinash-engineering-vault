function [nodes, edges] = mapData()

nodes = [
    1 0 0;
    2 2 1;
    3 4 1;
    4 6 0;
    5 8 1
];

edges = [
    1 2;
    2 3;
    3 4;
    4 5;
    1 3;
    2 4
];

end
