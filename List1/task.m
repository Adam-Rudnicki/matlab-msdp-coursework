function dxdt = damped_oscillator(t, X, m, c, k)
    x = X(1);
    v = X(2);
    dxdt = [v; - (c/m) * v - (k/m) * x];
end

m = 1; c = 0.5; k = 5;
x0 = 1; v0 = 2;
X0 = [x0; v0];

[t, X] = ode45(@(t, X) damped_oscillator(t, X, m, c, k), [0 20], X0);

% Plot
plot(t, X(:,1), 'b');
xlabel('Time [s]'); ylabel('Deviation [m]');
title('Damped Oscillations');
grid on;
