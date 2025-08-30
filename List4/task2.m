%% Lorenz System: ode45 Simulations

% Parameters
sigma = 10;     % Prandtl number
beta  = 8/3;    % Geometric factor

% ODE function for the Lorenz system
lorenzODE = @(t, X, rho) [
    sigma * (X(2) - X(1));
    (rho - X(3)) * X(1) - X(2);
    X(1) * X(2) - beta * X(3)
    ];

% Simulation cases: [rho, initial condition, time span]
simCases = {
    struct('rho', 0.5,  'x0', [1e-5, 0, 0],      'tspan', [0 50]);
    struct('rho', 1.0,  'x0', [0,     0, 0],     'tspan', [0 50]);
    struct('rho', 1.0,  'x0', [6,     7, 1],     'tspan', [0 50]);
    struct('rho', 1.0,  'x0', [0,     1, 1],     'tspan', [0 50]);
    struct('rho', 8.0,  'x0', [1e-5, 0, 0],      'tspan', [0 50]);
    struct('rho', 1.2,  'x0', [1,     1, 1],     'tspan', [0 50]);
    struct('rho', 8.0,  'x0', [7,     1, 2],     'tspan', [0 50]);
    struct('rho', 18.0, 'x0', [6.7,   6.7, 17],  'tspan', [0 2]);
    struct('rho', 18.0, 'x0', [6.7,   6.7, 17],  'tspan', [0 2.6]);
    struct('rho', 28.0, 'x0', [9,     8, 27],    'tspan', [0 50])
    };

% Set ODE options for accuracy (optional)
odeOpts = odeset('RelTol',1e-8, 'AbsTol',1e-10);

% Loop over each simulation case
for idx = 1:numel(simCases)
    caseInfo = simCases{idx};

    % Solve Lorenz ODE
    [T, sol] = ode45(@(t, X) lorenzODE(t, X, caseInfo.rho), ...
        caseInfo.tspan, caseInfo.x0, odeOpts);

    % Extract trajectories
    x = sol(:,1);
    y = sol(:,2);
    z = sol(:,3);

    % 3D phase-space plot
    figure;
    plot3(x, y, z, 'LineWidth', 1.2);
    grid on; axis tight; view(45, 30);

    % Labels and title
    xlabel('x');
    ylabel('y');
    zlabel('z');
    title( sprintf('Case %d: \\rho = %.2f, x_0 = [%.2g, %.2g, %.2g]', ...
        idx, caseInfo.rho, caseInfo.x0) );
end
