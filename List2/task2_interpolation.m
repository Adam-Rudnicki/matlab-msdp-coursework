% Parameters definition
sigma = 10;
r = 28;
b = 8/3;

% Time span definition
tspan = [0 100];

% Initial conditions - two different sets
initial_conditions_1 = [0, 0.5, 1];
initial_conditions_2 = [0, 0.51, 1];

% Solving the system of equations using ode45
[t1, sol1] = ode45(@(t, xyz) lorenz_system(t, xyz, sigma, r, b), tspan, initial_conditions_1);
[t2, sol2] = ode45(@(t, xyz) lorenz_system(t, xyz, sigma, r, b), tspan, initial_conditions_2);

% Interpolation of the second trajectory to the time points of the first trajectory
x2_interp = interp1(t2, sol2(:,1), t1, 'linear');
y2_interp = interp1(t2, sol2(:,2), t1, 'spline');
z2_interp = interp1(t2, sol2(:,3), t1, 'pchip');

% Extracting results
x1 = sol1(:,1); y1 = sol1(:,2); z1 = sol1(:,3);

% Plotting the trajectory in phase space
figure;
plot3(x1, y1, z1, 'b', 'LineWidth', 1); hold on;
plot3(x2_interp, y2_interp, z2_interp, 'r', 'LineWidth', 1);
xlabel('x - Convective motion');
ylabel('y - Temperature difference');
zlabel('z - Vertical temperature distribution in the atmosphere');
title('Comparison of Lorenz Attractor Trajectories');
legend('Initial conditions (0,0.5,1)', 'Initial conditions (0,0.51,1)');
grid on;
axis tight;
view(45, 30);
hold off;

% Plotting x(t), y(t), z(t) on separate plots
figure;
subplot(3,1,1);
plot(t1, x1, 'b', t1, x2_interp, 'r');
xlabel('t'); ylabel('x(t)');
title('Comparison of x(t) trajectories');
legend('x(t) for (0,0.5,1)', 'x(t) for (0,0.51,1)');
grid on;

subplot(3,1,2);
plot(t1, y1, 'b', t1, y2_interp, 'r');
xlabel('t'); ylabel('y(t)');
title('Comparison of y(t) trajectories');
legend('y(t) for (0,0.5,1)', 'y(t) for (0,0.51,1)');
grid on;

subplot(3,1,3);
plot(t1, z1, 'b', t1, z2_interp, 'r');
xlabel('t'); ylabel('z(t)');
title('Comparison of z(t) trajectories');
legend('z(t) for (0,0.5,1)', 'z(t) for (0,0.51,1)');
grid on;

% Analysis of differences between trajectories
differences = sqrt((x1 - x2_interp).^2 + (y1 - y2_interp).^2 + (z1 - z2_interp).^2);

% Plotting differences of trajectories
figure;
plot(t1, differences, 'k', 'LineWidth', 1.5);
xlabel('t'); ylabel('Euclidean norm of the difference');
title('Difference of trajectories over time');
grid on;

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