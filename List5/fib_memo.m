function f = fib_memo(n)
    persistent cache
    if isempty(cache)
        cache = containers.Map('KeyType','double','ValueType','double');
    end
    if isKey(cache, n)
        f = cache(n);
        return
    end

    if n == 1 || n == 2
        f = 1;
    else
        f = fib_memo(n-1) + fib_memo(n-2);
    end

    cache(n) = f;
end
