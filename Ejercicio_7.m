clear; clc; close all;


f  = @(t, y) y;      % y'(t) = f(t, y)
t0 = 0;
tf = 6;
y0 = 1;              

N  = 16;             
h  = (tf - t0) / N;
      

y_exacta = @(t) exp(t);
[t_AB, y_AB] = metodo_adams(f, t0, tf, y0, N, 'AB');
[t_AM, y_AM] = metodo_adams(f, t0, tf, y0, N, 'AM');

t_ex = linspace(t0, tf, 500);

figure;
plot(t_ex, y_exacta(t_ex), 'r-',  'LineWidth', 2,   'DisplayName', 'Exacta');  hold on;
plot(t_AB, y_AB,            'c-o', 'LineWidth', 1.5, 'DisplayName', 'AB');
plot(t_AM, y_AM,            'b-s', 'LineWidth', 1.5, 'DisplayName', 'AM');
xlabel('t');  ylabel('y');
title(sprintf('Adams-Bashforth vs Adams-Moulton  (N = %d)', N));
legend('Location', 'northwest');
grid on;

