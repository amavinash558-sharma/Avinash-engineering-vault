function energy = evEnergyModel(distance, speed, slope)

m = 1500;
g = 9.81;
Cr = 0.01;
rho = 1.225;
Cd = 0.29;
A = 2.2;

F_roll = Cr*m*g;
F_aero = 0.5*rho*Cd*A*speed^2;
F_grade = m*g*sin(slope);

F_total = F_roll + F_aero + F_grade;

power = F_total * speed;
time = distance / speed;

energy = power * time;
end
