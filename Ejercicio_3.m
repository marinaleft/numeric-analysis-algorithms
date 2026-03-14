lda = -1;
f = @(t, y) lda*y;
eps = 0.5; 
t_in = 0;
t_fin = 2;
y_0 = 1;
T = t_fin - t_in;

% y = exp(lda * t)
% y' = lda * y = lda * exp(lda * t)
% y'' = lda * y' = lda^2 * exp(lda * t)
% y^(n) = lda^n * exp(lda * t)

L_lips = abs(lda);

if lda > 0
    M_y2 = abs(lda^2) * exp(lda*t_fin); 
    M_y3 = abs(lda^3) * exp(lda*t_fin); 
else 
    M_y2 = abs(lda^2) * exp(lda*t_in);  
    M_y3 = abs(lda^3) * exp(lda*t_in);  
end

cota_ee = (exp(T*L_lips)-1) / (2*L_lips) * M_y2;
h_ee = eps / cota_ee; 
N_ee = ceil(T/h_ee);

cota_em = ((exp(L_lips*T)-1) / (6*L_lips)) * M_y3;
h_em = sqrt(eps / cota_em); 
N_em = ceil(T/h_em);

[t, y] = euler_exp(N_ee, t_in, t_fin, f, y_0);
plot(t, y, 'c-o', 'DisplayName', ['N (exp) = ' num2str(N_ee)])
hold on
[t, y] = euler_mej(N_em, t_in, t_fin, f, y_0);
plot(t, y, 'g-s', 'DisplayName', ['N (mej) = ' num2str(N_em)])
hold on
t = t_in:0.01:t_fin;
plot(t, exp(lda*t),'r-', 'DisplayName', 'solución exacta')
grid on
legend show
title 'lambda = -1'