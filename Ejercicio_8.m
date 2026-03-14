f = @(t,u) [u(2); -sin(u(1))];
u_0 = [0; 1];
t0 = 0; 
tf = 10 * pi; 

N = 50; 

[t_eu, u_eu] = euler_mej(N, t0, tf, f, u_0);
[t_ver, u_ver] = verlet(t0, tf, u_0, N);
[t_adam, u_adam] = metodo_adams(f, t0, tf, u_0, N, 'Ab');

figure; 
plot(t_eu, u_eu(1,:), 'g', 'DisplayName', 'mejorado')
hold on
plot(t_ver, u_ver(1,:), 'c', 'DisplayName','verlet')
hold on
plot(t_adam, u_adam(1,:), 'r', 'DisplayName','adam')
title('primera componente')
legend show

figure; 
plot(t_eu, u_eu(2,:), 'g', 'DisplayName', 'mejorado')
hold on
plot(t_ver, u_ver(2,:), 'c', 'DisplayName','verlet')
hold on
plot(t_adam, u_adam(2,:), 'r', 'DisplayName','adam')
title('segunda componente')
legend show