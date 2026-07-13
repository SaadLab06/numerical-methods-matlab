function [x1, n] = MyNewton(f, df, x0, eps)
    n = 0;
    err = 1;
    while eps > err
        if df(x0) == 0
            error('impossible to do')
        end
        x1 = x0 - f(x0)/df(x0);
        err = abs(x1 - x0);
        x0 = x1;
        n = n=1;
        
    end
end