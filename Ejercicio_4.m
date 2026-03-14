t_in = 0;
t_fin = 4;
eps = 0.2;
% y''(t) + y'(t) = 0
% y(0) = 1; y'(0) = 0

f = @(t,u) [u(2); -u(1)];
u_0 = [1; 0];

% Para N: 
M = 1;
L_lips = 1;
T = t_fin - t_in;

cota = ((exp(L_lips * T) - 1) * M) / (2*L_lips);
h_max = eps / cota;
N = ceil(T/h_max);

[t, u] = euler_mej(N, t_in, t_fin, f, u_0);

plot(t, u(1,:), 'g-o', 'DisplayName', ['N 1(exp) = ' num2str(N)])
hold on
plot(t, u(2,:), 'c-o', 'DisplayName', ['N 2(exp) = ' num2str(N)])
hold on
t_exacta = t_in:0.01:t_fin;
plot(t_exacta, cos(t_exacta), 'r-', 'DisplayName', 'Solución exacta 1')
hold on
plot(t_exacta, -sin(t_exacta), 'b-', 'DisplayName', 'Solución exacta 2')
legend show


cota_em = ((exp(L_lips*T)-1) / (6*L_lips)) * M;
h_em = sqrt(eps / cota_em); 
N_em = ceil(T/h_em);


[t, u] = euler_mej(N_em, t_in, t_fin, f, u_0);

figure;
plot(t, u(1,:), 'g-o', 'DisplayName', ['N 1(mej) = ' num2str(N_em)])
hold on
plot(t, u(2,:), 'c-o', 'DisplayName', ['N 2(mej) = ' num2str(N_em)])
hold on

plot(t_exacta, cos(t_exacta), 'r-', 'DisplayName', 'Solución exacta 1')
hold on
plot(t_exacta, -sin(t_exacta), 'b-', 'DisplayName', 'Solución exacta 2')
legend show
