N = [4 8 16]; 
t_in = 0; 
t_fin = 4; 
f = @(t, y) -y;
y_0 = 1;

colores = {'*-c', 'o-b', 's-g'};
for j = 1:length(N)
    [t, y] = euler_exp(N(j), t_in, t_fin, f, y_0);
    
    plot(t, y, colores{j}, 'DisplayName', ['N = ' num2str(N(j))]);
    hold on
end


plot(t, exp(-t), '-r', 'DisplayName', 'e^t');

grid on;
legend show;
title('Convergencia del método de Euler explícito');
xlabel('t'); ylabel('y(t)');