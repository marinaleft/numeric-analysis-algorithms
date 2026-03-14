t_in = 0;
t_fin = 1.4;
y_0 = 0;
f = @(t, y) 1+y^2;
tol = 1e-4;

[t, y, pasos] = RKF45(t_in, t_fin, y_0, f, tol);

figure;
subplot(2,1,1);
plot(t, y, 'b*-', 'DisplayName', 'RKF45'); hold on;
t_exacta = linspace(t_in, t_fin, 100);
plot(t_exacta, tan(t_exacta), 'r', 'DisplayName', 'Real');
title('Solución Aproximada vs Real'); legend; grid on;

subplot(2,1,2);
plot(pasos, 'm*-');
title('Evolución del tamaño del paso (h)');
xlabel('Iteración'); ylabel('h'); grid on;