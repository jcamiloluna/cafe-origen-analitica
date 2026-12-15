# Día 3 - v1.0: comparación antes y después

## Optimización principal: clientes recurrentes

| Versión | Operación | Complejidad | Entradas 1.000 | Entradas 10.000 | Entradas 100.000 |
|---|---|---|---:|---:|---:|
| Original | Pares anidados + búsquedas | O(n²)/peor O(n³) | 5,850 ms | 429,822 ms | No medible en pruebas normales |
| v1.0 Set | Marcar vistos y recurrentes | O(n) promedio | 0,568 ms | 3,302 ms | 33,913 ms |
| v1.0 Map | Contar frecuencia por cliente | O(n) promedio | 0,471 ms | 2,170 ms | 19,000 ms |

Las mediciones corresponden a `src/medirRecurrentes.js` y son orientativas.

## Otras optimizaciones incluidas

| Problema | Antes | Después | Mejora |
|---|---|---|---|
| Totales y agrupaciones | Métodos encadenados o recorridos adicionales | Recorrido único con acumuladores/Map | De arreglos temporales a una pasada |
| Combo de regalo | Dos ciclos anidados, O(n²) | Complemento con Map, O(n) promedio | Una pasada |
| Mejor semana | Recalcular cada ventana, O(n*k) | Ventana deslizante, O(n) | Reutiliza sumas |
| Presupuesto | Comparaciones exhaustivas | Dos punteros después de ordenar, O(n log n) | Eliminación lineal de candidatos |

## Comparación general v0.1 vs v1.0

| Volumen | v0.1 | v1.0 | Observación |
|---:|---:|---:|---|
| 1.000 | 0,210 ms | 0,176 ms | V1.0 ligeramente más rápida |
| 10.000 | 0,952 ms | 1,548 ms | Ruido de medición y más análisis |
| 100.000 | 14,888 ms | 3,925 ms | V1.0 casi 4 veces más rápida |

Conclusión: la optimización mejora algoritmos críticos y mantiene el resultado
correcto. El rendimiento total puede variar porque v1.0 ejecuta más análisis
que v0.1.
