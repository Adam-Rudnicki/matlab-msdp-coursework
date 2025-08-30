function f = fib_rec(n)
    if n == 1 || n == 2
        f = 1;
    else
        f = fib_rec(n-1) + fib_rec(n-2);
    end
end
