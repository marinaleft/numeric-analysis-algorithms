function [t, y] = RK4(N, t_in, t_fin, f, y_0)
    h = (t_fin - t_in) / N; 
    t = t_in:h:t_fin;

    y = zeros(1, N + 1); 
    y(1) = y_0; 

    

    for i = 1:N
        k_1 = f(t(i), y(i)); 
        k_2 = f(t(i) + h/2, y(i) + (h/2) * k_1);
        k_3 = f(t(i) + h/2, y(i) + (h/2) * k_2);
        k_4 = f(t(i) + h, y(i) + h*k_3);
        y(i+1) = y(i) + (h/6) * (k_1+2*k_2+2*k_3+k_4);
    end

    
end 