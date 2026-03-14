N = 8; 
t_in = 0; 
t_fin = 4; 
f = @(t, y) y;
y_0 = 1;

for j = 1:length(N)
    [t, y] = RK4(N(j), t_in, t_fin, f, y_0);
    
    plot(t, y, 'DisplayName', ['N (RK4)= ' num2str(N(j))]);
    hold on
end

for j = 1:length(N)
    [t, y] = euler_exp(N(j), t_in, t_fin, f, y_0);
    
    plot(t, y, 'DisplayName', ['N (exp)= ' num2str(N(j))]);
    hold on
end

for j = 1:length(N)
    [t, y] = euler_mod(N(j), t_in, t_fin, f, y_0);
    
    plot(t, y, 'DisplayName', ['N (mod)= ' num2str(N(j))]);
    hold on
end




t_exacto = t_in:0.01:t_fin;
plot(t_exacto, exp(t_exacto), '-r', 'DisplayName', 'e^t');

grid on;
legend show;
title('Prueba RK4');
xlabel('t'); ylabel('y(t)');