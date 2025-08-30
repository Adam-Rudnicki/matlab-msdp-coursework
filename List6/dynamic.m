% ------------- PARAMETERS ----------------------
n  = 6;       % number of stages
K  = 10;      % storage capacity
x0 = 2;       % initial state
c  = [4 3 5 3 4 2];   % purchase costs
v  = [6 7 4 2 4 3];   % demands

% ------------- INITIALIZATION -------------------
phi   = inf(n+1, K+1);   % phi(j,x)  (j=1..n+1, x=0..K) 
phi(n+1,:) = 0;          % phi_{n+1}(x)=0
u_opt = NaN(n,   K+1);   % optimal purchases (NaN = unreachable state)

% ------------- BACKWARD ITERATION -------------------
for j = n:-1:1
    for x = 0:K
        u_min = max(0, v(j) - x);   % minimal purchase
        u_max = K - x;              % maximal purchase (capacity constraint)
        best_cost = inf; best_u = NaN;
        for u = u_min:u_max
            x_next = x + u - v(j);      % state after stage j
            cost = c(j)*u + phi(j+1, x_next+1);
            if cost < best_cost
                best_cost = cost; best_u = u;
            end
        end
        phi(j, x+1)   = best_cost;
        u_opt(j, x+1) = best_u;
    end
end

% ------------- PRINTING PHI TABLE -----------------
fprintf('\nTable of cost function values φ(j,x):\n');
fprintf('  x_j  ');
for x = 0:K, fprintf('%6d',x); end
fprintf('\n');

for j = 1:n
    fprintf('j = %-2d ', j);
    for x = 0:K
        val = phi(j, x+1);
        if isinf(val)
            fprintf('%6s','inf');
        else 
            fprintf('%6d',val);
        end
    end
    fprintf('\n');
end

% ------------- RECONSTRUCTION OF STRATEGY -------------
x = x0;                             % current state
total_cost = 0; strategy = zeros(1,n);

fprintf('\nProgress of optimal strategy:\n');
fprintf('Stage | State x | Purchase u | Demand v | x_next | Cost\n');
fprintf('-----|--------|---------|---------|--------|-------\n');

for j = 1:n
    u = u_opt(j, x+1);              % purchase at stage j
    cost   = c(j)*u;
    x_next = x + u - v(j);

    fprintf('%4d | %6d | %7d | %7d | %6d | %6d\n', ...
            j, x, u, v(j), x_next, cost);

    strategy(j) = u; total_cost = total_cost + cost;
    x = x_next;                     % transition to the next stage
end

% ------------- SUMMARY -----------------------
fprintf('\nOptimal purchase vector u*: [%s]\n', num2str(strategy));
fprintf('Minimal total cost : %d\n', total_cost);