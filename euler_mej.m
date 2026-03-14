function [t, y] = euler_mej(N, t_in, t_fin, f, y_0)

    h = (t_fin - t_in) / N; 
    t = t_in:h:t_fin; 

    y = zeros(length(y_0), N + 1); 
    y(:, 1) = y_0;

    for i = 1:N
        y(:, i+1) = y(:,i) + (h/2) * (f(t(i), y(:,i)) + f(t(i)+h, y(:,i)+h*f(t(i), y(:,i))));
    end

end