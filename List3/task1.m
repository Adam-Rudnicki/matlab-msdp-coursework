% Subtask 1.
% What does it mean for an equilibrium point to be stable? What does it mean for an equilibrium point to be asymptotically stable?

% An equilibrium point is said to be stable (in the Lyapunov sense) if, after a small perturbation, the system remains within a certain vicinity of that point.
% In other words, for any given small distance epsilon from the equilibrium point, one can choose a radius theta such that all trajectories starting in a ball of radius theta will remain inside a ball of radius epsilon.

% On the other hand, an equilibrium point is asymptotically stable if, in addition, the trajectory returns to the equilibrium point after some time and converges to it as time t approaches infinity.
% In practice, this means that the system not only does not stray far from the equilibrium point but actually returns to it and remains in that state.


% Subtask 2.
% Basic properties of the Lyapunov function. Draw the function V(x1,x2) = x1^2 + x2^2

% The function V(x1,x2) = x1^2 + x2^2 is a scalar function because it takes a single value for each pair (x1,x2).
% It is convex because its graph is a paraboloid that rises upwards as one moves away from the point (0,0).
% It is non-negative because for all x1 and x2, V(x1,x2) >= 0.
% It has a continuous derivative because it is a polynomial function, and all polynomial functions are continuous and differentiable at every point in their domain.

% Gradient vector of the function V(x1,x2) = x1^2 + x2^2 is grad(V(x1,x2)) = [2*x1, 2*x2].

x1 = -10:0.1:10;
x2 = -10:0.1:10;
% 2D matrices that define the grid of points in the x1-x2 plane
[X1, X2] = meshgrid(x1, x2);

% 2D matrix that contains the values of the function V at each point in the grid point
V = X1.^2 + X2.^2;

figure(1)
% 3D surface plot of the function V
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

% Gradient calculation: grad(V) = [2*x1; 2*x2]
gradX1 = 2 * X1q;
gradX2 = 2 * X2q;
% The component in the z-direction is zero (the function depends only on x1 and x2)
gradV = zeros(size(X1q));

% Drawing the gradient vectors on the plot
quiver3(X1q, X2q, Vq, gradX1, gradX2, gradV, 'r', 'LineWidth', 1)

hold off
