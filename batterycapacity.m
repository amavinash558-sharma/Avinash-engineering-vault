batteryCapacity = 5e6; % Joules
SOC = 100 - (cost / batteryCapacity) * 100;
disp(['Final SOC (%) = ', num2str(SOC)]);
