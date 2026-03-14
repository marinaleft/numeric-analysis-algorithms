N = 16; 
t_in = 0; 
t_fin = 4; 
f = @(t, y) y;
y_0 = 1;


for j = 1:length(N)
    [t, y] = euler_mod(N(j), t_in, t_fin, f, y_0);
    
    plot(t, y, 'b-o', 'DisplayName', ['N (mod) = ' num2str(N(j))]);
    hold on
end

for j = 1:length(N)
    [t, y] = euler_exp(N(j), t_in, t_fin, f, y_0);
    
    plot(t, y, 'c-o', 'DisplayName', ['N (exp) = ' num2str(N(j))]);
    hold on
end

for j = 1:length(N)
    [t, y] = euler_imp(N(j), t_in, t_fin, f, y_0);
    
    plot(t, y, 'g-o', 'DisplayName', ['N (imp) = ' num2str(N(j))]);
    hold on
end

plot(t, exp(t),'r-', 'DisplayName', 'solución exacta')
grid on;
legend show;
title('Convergencia del método de Euler modificado');
xlabel('t'); ylabel('y(t)');