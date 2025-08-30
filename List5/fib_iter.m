function f = fib_iter(n)
    if n == 1 || n == 2
        f = 1;
        return
    end

    f_prev = 1;
    f_curr = 1;
    for k = 3:n
        f_next = f_curr + f_prev;
        f_prev = f_curr;
        f_curr = f_next;
    end
    f = f_curr;
end
