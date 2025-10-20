import numpy as np
import matplotlib.pyplot as plt
import control as ctrl

# --- Sistema ---
num = [3]
den = [1, 2, 3]
Gs = ctrl.TransferFunction(num, den)

# --- Tiempo ---
ts = 0.1
t = np.arange(0, 50+ts, ts)

# --- Señal arbitraria ---
u = np.zeros_like(t)

# 5 a 10: rampa 0 a 5
idx_rampa1 = np.where((t >= 5) & (t < 10))
u[idx_rampa1] = np.linspace(0, 5, len(idx_rampa1[0]))

# 10 a 20: constante 5
u[(t >= 10) & (t < 20)] = 5

# 20 a 30: constante 10
u[(t >= 20) & (t < 30)] = 10

# 30 a 50: rampa 25 a 15
idx_rampa2 = np.where((t >= 30) & (t < 50))
u[idx_rampa2] = np.linspace(25, 15, len(idx_rampa2[0]))

# --- Simulación ---
y, t_out = ctrl.forced_response(Gs, T=t, U=u)

# --- Gráfica de la señal de entrada ---
plt.figure(figsize=(10,4))
plt.plot(t, u, 'k')
plt.grid(True)
plt.xlabel('Tiempo (s)')
plt.ylabel('Amplitud')
plt.title('Señal de Entrada (u)')
plt.show()

# --- Gráfica de la señal de salida ---
plt.figure(figsize=(10,4))
plt.plot(y.flatten(), t_out, 'b')
plt.grid(True)
plt.xlabel('Tiempo (s)')
plt.ylabel('Amplitud')
plt.title('Respuesta del Sistema (y)')
plt.show()

