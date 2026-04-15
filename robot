import math

# --- importar motor ---
from tapiz_math import (
    construir_T,
    construir_H,
    embedding,
    Delta,
    norma
)

# --- leer input ---
with open("input.txt", "r") as f:
    text = f.read().strip()

# --- convertir texto a señal numérica simple ---
# (puedes mejorar esto luego)
signal = sum(ord(c) for c in text)

# --- parámetros ---
N = 5
n_dim = 3

# --- construir espacio ---
T = construir_T(N)
H = construir_H(T)
V = embedding(H, n_dim)

# --- mapear señal a nodos ---
i = signal % N
j = (signal // N) % N

# --- calcular Δ ---
d = Delta(V, i, j)
dist = norma(d)

# --- interpretación ---
if dist > 2.5:
    decision = "Alta tensión estructural"
elif dist > 1.5:
    decision = "Tensión media"
else:
    decision = "Estado estable"

# --- salida ---
output = f"""
TAPIZ RESULT

Input: {text}

Indices: ({i} → {j})
Δ: {d}
||Δ||: {round(dist,3)}

Decision: {decision}
"""

with open("output.txt", "w") as f:
    f.write(output)

print(output)
