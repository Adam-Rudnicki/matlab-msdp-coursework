% Subtask 3.
% Orientation of the Lyapunov function V(x1,x2) changes with respect to the function f(x).
% On the obtained drawing, draw several possible positions of the function f(x) (the function directed outward, inward, tangent to V). Which of the observed situations indicates the stability of the system?

% Definition of the domain and grid of points
x1 = -10:0.1:10;
x2 = -10:0.1:10;
[X1, X2] = meshgrid(x1, x2);

% Calculation of the Lyapunov function V(x1,x2) = x1^2 + x2^2
V = X1.^2 + X2.^2;

figure(1)
% Drawing the surface of the function V
surf(X1, X2, V)
xlabel('x1')
ylabel('x2')
zlabel('V(x1,x2)')
title('Lyapunov Function V(x1,x2) = x1^2 + x2^2')
grid on
view(3)
hold on

% Definition of a sparser grid for drawing gradient vectors
x1q = -10:2:10;
x2q = -10:2:10;
[X1q, X2q] = meshgrid(x1q, x2q);
Vq = X1q.^2 + X2q.^2;

% Definitions of the function f(x) in three variants:
% 1. f_in(x) - vectors directed inward: f_in = -[x1; x2] (corresponding to the negative derivative of the function V - asymptotically stable system)
% f_in(x) = {
%           x1' = -x1
%           x2' = -x2
%        }
f_in1 = -X1q;
f_in2 = -X2q;
f_in3 = zeros(size(X1q));

% 2. f_out(x) - vectors directed outward: f_out = [x1; x2] (corresponding to the positive derivative of the function V - unstable system)
f_out1 = X1q;
f_out2 = X2q;
f_out3 = zeros(size(X1q));

% 3. f_tan(x) - vectors tangent to the level curves of the function V: f_tan = [-x2; x1] (tangent to the level curves of the function V - marginal stability)
f_tan1 = -X2q;
f_tan2 = X1q;
f_tan3 = zeros(size(X1q));

% Drawing the vectors f(x) on the surface:
% Vectors f_in (red) - indicate the direction inward (stable case)
quiver3(X1q, X2q, Vq, f_in1, f_in2, f_in3, 'r', 'LineWidth',1.5, 'DisplayName','f_{in}');

% Vectors f_out (blue) - indicate the direction outward (unstable case)
quiver3(X1q, X2q, Vq, f_out1, f_out2, f_out3, 'b', 'LineWidth',1.5, 'DisplayName','f_{out}');

% Vectors f_tan (green) - tangent to the level curves (derivative of V is 0, marginal situation)
quiver3(X1q, X2q, Vq, f_tan1, f_tan2, f_tan3, 'g', 'LineWidth',1.5, 'DisplayName','f_{tan}');

legend
hold off

% Interpretation

% f_in (red vectors):
% They are directed opposite to the gradient of V, i.e., down the "energy" function. With this setting we have
% V'(x) = grad(V(x))Tf(x) < 0, which means that the energy of the system decreases indicating that the Lyapunov function decreases - the system is stable.

% f_out (blue vectors):
% They indicate the same direction as the gradient, i.e., the function V(x) is increasing V'(x) > 0, which suggests instability.

% f_tan (green vectors):
% They are tangent to the level curves of V(x) (orthogonal to the gradient), which gives V'(x) = 0,
% the system does not change "energy" along the trajectory, indicating marginal stability.