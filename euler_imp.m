function [t, y] = euler_imp(N, t_in, t_fin, f, y_0)

    h = (t_fin - t_in) / N; 
    t = t_in:h:t_fin; 
    y = zeros(1, N + 1); 
    y(1) = y_0; 

    for i = 1:N
        % y(i+1) = y(i) + h * f(t(i+1), y(i+1));
        % y(i+1) = y(i) + h * y(i+1);
        y(i+1) = y(i)./(1-h);
    end
end

% ESTE CÓDIGO NO ESTÁ GENERALIZADO. VALE SOLO PARA y' = y