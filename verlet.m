function [t, y] = verlet(t0, tf, y_0, N)
    h = (tf - t0) / N;
    t = t0 : h : tf;
    d    = length(y_0);     
    y    = zeros(d, N+1);
    y(:, 1) = y_0;
    for i = 1:N
        y(1,i+1) = y(1,i) + y(2,i)*h - (h^2/2)*sin(y(1,i));
        y(2,i+1) = y(2,i) - h*(sin(y(1,i)) + sin(y(1,i+1)))/2;
    end
end