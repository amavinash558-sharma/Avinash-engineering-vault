% -------- SOC CALCULATION --------
batteryCapacity = 5e6;   % Total battery energy in Joules
initialSOC = 100;        % Percentage

% Assume equal distance per road segment
numSegments = length(path) - 1;
energyPerSegment = cost / numSegments;

SOC = zeros(numSegments+1,1);
SOC(1) = initialSOC;

for i = 2:numSegments+1
    SOC(i) = SOC(i-1) - (energyPerSegment / batteryCapacity) * 100;
end

distance = 0:numSegments;

% -------- SOC GRAPH --------
figure;
plot(distance, SOC, '-o','LineWidth',2);
xlabel('Distance (Road Segments)');
ylabel('State of Charge (%)');
title('Battery SOC vs Distance');
grid on;
