%Gz=tf(num,den,ts);
num=[3];
den=[1 2 3];
delay=2;

% Señal con tiempo muerto
Gs=tf(num, den, 'InputDelay', delay);

% Señal sin tiempo muerto
%Gs=tf(num, den);

[y1,t1]=step(Gs);
[y2,t2]=impulse(Gs);

% Graficar

% figure();
% hold on;
% grid on;
% plot(t1,y1,"b");
% plot(t2,y2,"r");

%% ===================== Buscar Puntos Maximos ============================

% [y1_max, x1_max] = max(y1);
% [y2_max, x2_max] = max(y2);


%% ===================== Buscar inicio de respuesta ==========
% Punto donde la señal supera 1e-3
th = 1e-3; 
idx_start_step = find(abs(y1) > th, 1, 'first');
idx_start_imp  = find(abs(y2) > th, 1, 'first');

t_start_step = t1(idx_start_step);
t_start_imp  = t2(idx_start_imp);
%% ==================== Graficar Puntos Maximos ===========================
% % Graficar puntos en los máximos
%  plot(t1(x1_max), y1_max, 'bo', 'MarkerFaceColor', 'b');
%  plot(t2(x2_max), y2_max, 'ro', 'MarkerFaceColor', 'r');

%% =========================== Gráfica ====================================

% xlabel('Tiempo (s)');
% ylabel('Amplitud');
% title('Respuesta del Sistema a Señales Arbitrarias');
% legend('Respuesta Step', 'Respuesta Impulse', 'Max Step', 'Max Impulse');

%% ======================== ESCALON =======================================
% Definir el vector de tiempo
ts=0.1;
t = 0:ts:30;  % de 0 a 30 segundos, paso de 0.1

% Inicializar la señal en ceros
u_escalon = zeros(size(t));

% Definir los tramos
u_escalon(t >= 10 & t < 20) = 5;   % de 10 a 20 vale 5
u_escalon(t >= 20) = 10;           % de 20 en adelante vale 10

% Graficar

% figure;
% plot(t, u_escalon,"k", 'LineWidth', 1);
% grid on;
% xlabel('Tiempo (s)');
% ylabel('Amplitud');
% title('Señal Arbitraria');
% ylim([-1 12]); 

[y_escalon, t_out] = lsim(Gs, u_escalon, t);

% Graficar

% figure;
% hold on;
% grid on;
% plot(t, u_escalon, 'k', 'LineWidth', 1);  % entrada
% plot(t_out, y_escalon, 'b', 'LineWidth', 1);          % salida
% xlabel('Tiempo (s)');
% ylabel('Amplitud');
% title('Respuesta del sistema Gs a una señal Arbitraria');
% legend('Entrada (u)', 'Salida (y)');

%% ==================== ESCALON Y RAMPA ===================================

t_rampa = 0:ts:40;  % de 0 a 30 segundos, paso de 0.1

% Inicializar la señal en ceros
u_rampa = zeros(size(t_rampa));

% Definir los tramos
u_rampa(t_rampa >= 10 & t_rampa < 20) = 5;  
u_rampa(t_rampa >= 20 & t_rampa < 30) = linspace(15,25); 
u_rampa(t_rampa >= 30) = 25;   

% Graficar

% figure;
% plot(t_rampa, u_rampa,"k", 'LineWidth', 1);
% grid on;
% xlabel('Tiempo (s)');
% ylabel('Amplitud');
% title('Señal Arbitraria 2');

[y_rampa, t_out_rampa] = lsim(Gs, u_rampa, t_rampa);

% Graficar

% figure;
% hold on;
% grid on;
% plot(t_rampa, u_rampa, 'k', 'LineWidth', 1);  % entrada
% plot(t_out_rampa, y_rampa, 'b', 'LineWidth', 1);          % salida
% xlabel('Tiempo (s)');
% ylabel('Amplitud');
% title('Respuesta del sistema Gs a la señal Arbitraria 2');
% legend('Entrada (u)', 'Salida (y)');


%% ====================== ACTIVIDAD RETO 1 =================================
num=[3];
den=[1 2 3];
ts = 0.1;
t_reto1 = 0:ts:50;  
u_reto1 = zeros(size(t_reto1));
Gs=tf(num, den);

% --- Tramos ---
% 5 a 10: rampa de 0 a 5
idx_rampa1 = find(t_reto1 >= 5 & t_reto1 < 10);
u_reto1(idx_rampa1) = linspace(0, 5, numel(idx_rampa1));

% 10 a 20: constante en 5
u_reto1(t_reto1 >= 10 & t_reto1 < 20) = 5;

% 20 a 30: constante en 10
u_reto1(t_reto1 >= 20 & t_reto1 < 30) = 10;

% 30 a 50: rampa de 25 a 15
idx_rampa1 = find(t_reto1 >= 30 & t_reto1 < 50);
u_reto1(idx_rampa1) = linspace(25, 15, numel(idx_rampa1));

% figure;
% plot(t_reto1, u_reto1, 'k','LineWidth', 1);
% grid on;
% xlabel('Tiempo (s)');
% ylabel('Amplitud');
% title('Señal Arbitraria 3');

[y_reto1, t_out_reto1] = lsim(Gs, u_reto1, t_reto1);

% Graficar

% figure;
% hold on;
% grid on;
% plot(t_reto1, u_reto1, 'k', 'LineWidth', 1);  % entrada
% plot(t_out_reto1, y_reto1, 'b', 'LineWidth', 1);          % salida
% xlabel('Tiempo (s)');
% ylabel('Amplitud');
% title('Respuesta del sistema Gs a la señal Arbitraria 3');
% legend('Entrada (u)', 'Salida (y)');


%% ====================== ACTIVIDAD RETO 2 ================================
num=[3];
den=[1 2 3];
delay=2;
Gs=tf(num, den, 'InputDelay', delay);
ts = 0.1;
t_reto = 0:ts:40;   % de 0 a 40 segundos
A = 5;              % amplitud del seno
f = 1;              % frecuencia en Hz

% Inicializar la señal
u_reto = zeros(size(t_reto));

% --- Tramos ---
% 5 a 10: constante en 5
u_reto(t_reto >= 5 & t_reto < 10) = 5;

% 10 a 20: rampa de 5 a 10
idx_rampa = find(t_reto >= 10 & t_reto < 20);
u_reto(idx_rampa) = linspace(5, 10, numel(idx_rampa));

% 20 a 30: senoide que parte desde 10
idx_seno = (t_reto >= 20 & t_reto < 30);
u_reto(idx_seno) = 10 + A * sin(2*pi*f*(t_reto(idx_seno) - 20));

idx_rampa = find(t_reto >= 30 & t_reto < 35);
u_reto(idx_rampa) = linspace(10, 15, numel(idx_rampa));

idx_rampa = find(t_reto >= 35 & t_reto < 40);
u_reto(idx_rampa) = linspace(15, 10, numel(idx_rampa));

% Graficar

figure;
plot(t_reto, u_reto, 'k','LineWidth', 1);
grid on;
xlabel('Tiempo (s)');
ylabel('Amplitud');
title('Señal Arbitraria 4');

[y_reto, t_out_reto] = lsim(Gs, u_reto, t_reto);

% Graficar

figure;
hold on;
grid on;
plot(t_reto, u_reto, 'k', 'LineWidth', 1);  % entrada
plot(t_out_reto, y_reto, 'b', 'LineWidth', 1);          % salida
xlabel('Tiempo (s)');
ylabel('Amplitud');
title('Respuesta del sistema Gs la señal Arbitraria 4');
legend('Entrada (u)', 'Salida (y)');







%% ====================== Mostrar Resultados ==============================
fprintf('================== RESULTADOS ==================\n');
fprintf('Inicio Step     : %.4f s\n', t_start_step);
fprintf('Inicio Impulse  : %.4f s\n', t_start_imp);
fprintf('\n==========================================\n');
fprintf('Respuesta del Sistema con Señal Step\n');
fprintf('x_Max_Step = %.5f | y_Max_Step = %.5f\n', t1(x1_max), y1_max);
fprintf('==========================================\n');
fprintf('Respuesta del Sistema con Señal Impulse\n');
fprintf('x_Max_Impulse = %.5f | y_Max_Impulse = %.5f\n', t2(x2_max), y2_max);






