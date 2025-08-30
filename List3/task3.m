function lyapunov(V, f)
    % V - candidate Lyapunov function (symbolic)
    % f - dynamics of the system (symbolic vector)
    n = length(f);
    syms x [1, n] real;
    equilibrium_point = zeros(1, n); % x*

    % Calculate the gradient and the derivative of the Lyapunov function along the trajectory
    gradV = gradient(V, x);
    V_dot = simplify(gradV.' * f);

    % Check basic conditions:
    v_0_in_equilibrium = subs(V, x, equilibrium_point) == 0;
    assumeAlso(x ~= equilibrium_point);
    v_greater_0_without_equilibrium = isAlways(V > 0);
    assume(x, 'real');

    % Check conditions for the derivative of the Lyapunov function:
    v_dot_less_equal_0 = isAlways(V_dot <= 0);
    v_dot_less_0 = isAlways(V_dot < 0);
    v_dot_0_in_equilibrium = subs(V_dot, x, equilibrium_point) == 0;

    assumeAlso(x ~= equilibrium_point);
    v_dot_less_0_without_equilibrium = isAlways(V_dot < 0);
    assume(x, 'real');

    % Check conditions for stability:
    condition1 = v_0_in_equilibrium && v_greater_0_without_equilibrium;
    condition2va = v_dot_less_equal_0;
    condition2vb = v_dot_less_0;
    condition2vc = v_dot_0_in_equilibrium && v_dot_less_0_without_equilibrium;

    is_stable = condition1 && condition2va;
    is_asymptotically_stable = condition1 && (condition2vb || condition2vc);

    % Display results
    print = @(msg, val) fprintf('%-50s %d\n', msg, val);
    fprintf('----- Lyapunov Stability -----\n');
    fprintf('f(x) = %s\n', char(f));
    print('(1) V(x*) = 0 i V(x) > 0 for x != x*', condition1);
    print('(2.a) Vdot(x) <= 0', condition2va);
    print('(2.b) Vdot(x) < 0', condition2vb);
    print('(2.c) Vdot(x*) = 0 & Vdot(x) < 0 for x != x*', condition2vc);
    print('Stable:', is_stable);
    print('Asymptotically Stable:', is_asymptotically_stable);
end

% syms x1 x2 real;
% V = x1^2 + x2^2;
% f = [-x2; x1];
% f = [-x1; -x2];
% f = [x1; x2];

syms x1 real;
V = x1^2;
f = -x1;

lyapunov(V, f);
