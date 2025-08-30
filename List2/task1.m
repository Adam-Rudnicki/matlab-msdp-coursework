% Function defining the Lorenz system
function dxyz = lorenz_system(~, xyz, sigma, r, b)
    x = xyz(1);
    y = xyz(2);
    z = xyz(3);
    
    dx = sigma * (y - x);
    dy = (r - z) * x - y;
    dz = x * y - b * z;
    
    dxyz = [dx; dy; dz];
end

% Definition of parameters
% Fluid viscosity (Prandtl number)
sigma = 10;
% Thermal conductivity (Rayleigh number)
r = 28;
% Area where convection occurs
b = 8/3;

% Definition of time span
tspan = [0 100];

% Initial conditions
x0 = 0; 
y0 = 0.5; 
z0 = 1; 
initial_conditions = [x0 y0 z0];

% Solving the system of equations using ode45
[t, sol] = ode45(@(t, xyz) lorenz_system(t, xyz, sigma, r, b), tspan, initial_conditions);

% Extracting results
x = sol(:,1);
y = sol(:,2);
z = sol(:,3);

% Plotting the trajectory in phase space over time
figure;
plot3(x, y, z, 'b', 'LineWidth', 1);
xlabel('x - Convective motion');
ylabel('y - Temperature difference');
zlabel('z - Vertical temperature distribution in the atmosphere');
title('Lorenz Attractor');
grid on;
axis tight;
view(45, 30); % Set view angle

% The system is chaotic – very sensitive to initial conditions.
% Two different solutions with minimally different initial conditions can diverge over time, demonstrating the butterfly effect (sensitive dependence on initial conditions, a presentation of deterministic chaos).
