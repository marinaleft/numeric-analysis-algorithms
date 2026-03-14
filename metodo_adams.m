function [t, y] = metodo_adams(f, t0, tf, y0, N, metodo)  
h = (tf - t0) / N;
t = t0 : h : tf;
d      = length(y0);
y      = zeros(d, N+1);
y(:,1) = y0;
                         
k1     = f(t(1), y(:,1));
k2     = f(t(1) + h/2, y(:,1) + h/2 * k1);
y(:,2) = y(:,1) + h * k2;

switch upper(metodo)

    case 'AB'
        for n = 2 : N
            y(:,n+1) = y(:,n) + h * ( (3/2)*f(t(n),   y(:,n)) ...
                                     - (1/2)*f(t(n-1), y(:,n-1)) );
        end

    case 'AM'
        for n = 2 : N
            y_pred   = y(:,n) + h * ( (3/2)*f(t(n),   y(:,n)) ...
                                     - (1/2)*f(t(n-1), y(:,n-1)) );
            y(:,n+1) = y(:,n) + h * ( (5/12)*f(t(n+1), y_pred) ...
                                     + (8/12)*f(t(n),   y(:,n)) ...
                                     - (1/12)*f(t(n-1), y(:,n-1)) );
        end
end