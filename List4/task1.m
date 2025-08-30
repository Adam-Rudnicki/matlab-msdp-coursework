% --- Lorenz System: Full Equilibrium & Stability Analysis ---

%% 1. Parameters
sigma = 10;    % Prandtl number
beta  = 8/3;   % Geometric factor

%% 2. Symbolic setup
syms x y z rho real

%% 3. Define the Lorenz equations
f = [ sigma*(y - x);
    (rho - z)*x - y;
    x*y       - beta*z ];

%% 4. Compute equilibrium points analytically
eqPoints = solve(f(1)==0, f(2)==0, f(3)==0, [x y z], 'Real', true);

% Unpack equilibria
E0  = [ eqPoints.x(1), eqPoints.y(1), eqPoints.z(1) ];      % (0,0,0)
Epm = [ eqPoints.x(2:3), eqPoints.y(2:3), eqPoints.z(2:3) ]; % % (±sqrt(beta*(rho-1)), ±sqrt(beta*(rho-1)), rho-1)

fprintf('Equilibrium points:\n');
fprintf('  E0  = (%.3g, %.3g, %.3g)\n', E0);

% For E± we must print the symbolic expressions as text:
Eplus  = sprintf('(%s, %s, %s)', ...
    char(eqPoints.x(2)), char(eqPoints.y(2)), char(eqPoints.z(2)));
Eminus = sprintf('(%s, %s, %s)', ...
    char(eqPoints.x(3)), char(eqPoints.y(3)), char(eqPoints.z(3)));

fprintf('  E+  = %s\n', Eplus);
fprintf('  E-  = %s\n\n', Eminus);

%% 5. Jacobian matrix
J = jacobian(f, [x; y; z]);

%% 6. Helper for eigenvalues at a given point & rho
getEigenvalues = @(pt, rv) eig( subs(J, [x y z rho], [pt, rv]) );

%% 7. Stability of E0 for general rho
fprintf('Eigenvalues at E0 (symbolic):\n');
disp( simplify( getEigenvalues([0,0,0], rho) ) );

%% 8. Evaluate E0 stability at specific rho values
for rhoVal = [0.5, 1.0, 2.0]
    lambdas = double( getEigenvalues([0,0,0], rhoVal) );
    fprintf('  rho = %.1f, eigenvalues = [%.3g, %.3g, %.3g]\n', ...
        rhoVal, lambdas(1), lambdas(2), lambdas(3));
    if all(real(lambdas)<0)
        fprintf('     E0 is asymptotically stable (all eigenvalues < 0)\n\n');
    elseif any(real(lambdas)>0)
        fprintf('     E0 is unstable (one eigenvalue > 0)\n\n');
    else
        fprintf('     E0 is marginally stable (one eigenvalue = 0)\n\n');
    end
end
% For rho <= 1, E0 is stable (pitchfork bifurcation at rho=1)

%% 9. Critical rho for E± stability
rhoCrit = sigma*(sigma + beta + 3)/(sigma - beta - 1);
fprintf('Critical rho for E± stability: rhoCrit = %.4f\n\n', rhoCrit);

%% 10. Stability of E± at various rho
for rhoVal = [0.5, 1.0, 2.0, 10.0, 20.0, 28.0, rhoCrit]
    if rhoVal < 1
        fprintf('rho = %.1f, E± do not exist as real point (only E0)\n\n', rhoVal);
        continue;
    end
    if rhoVal == 1
        fprintf('rho = %.1f, E± collide with E0 and become marginal\n\n', rhoVal);
        continue;
    end
    if rhoVal == rhoCrit
        fprintf('rho = %.1f, E± is marginally unstable\n\n', rhoVal);
    end

    % Compute E+ and E–
    xEq =  sqrt(beta*(rhoVal-1));
    zEq =  rhoVal - 1;
    for sign = [+1, -1]
        pt = [sign*xEq, sign*xEq, zEq];
        lambdas = double( getEigenvalues(pt, rhoVal) );
        fprintf('  rho = %.1f, E%+d eigenvalues = [%.3g, %.3g, %.3g]\n', ...
            rhoVal, sign, lambdas(1), lambdas(2), lambdas(3));
        if all(real(lambdas)<0)
            fprintf('     E%+d is asymptotically stable\n\n', sign);
        else
            fprintf('     E%+d is unstable\n\n', sign);
        end
    end
end
% E± exist only for rho > 1 and are stable for 1 < rho < rhoCrit
