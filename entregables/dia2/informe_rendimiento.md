# Día 2 - v0.2: informe de rendimiento

## Complejidad de cada algoritmo

| Algoritmo | Complejidad temporal | Complejidad espacial | Estrategia |
|---|---|---|---|
| Primera venta | O(1) | O(1) | Acceso directo al índice cero |
| Total vendido | O(n) | O(1) | Recorrido con acumulador |
| Unidades vendidas | O(n) | O(1) | Recorrido con acumulador |
| Ticket promedio | O(n) | O(1) | Acumula total y conteo |
| Venta mayor | O(n) | O(1) | Recorrido conservando el máximo |
| Totales por ciudad | O(n) | O(c) | Acumulador agrupado por ciudad |
| Unidades por producto | O(n) | O(p) | Acumulador agrupado por producto |
| Top productos por valor | O(n + p log p) | O(p) | Agrupar y ordenar `p` productos |
| Clientes recurrentes fuerza bruta | O(n²) o peor O(n³) | O(r) | Comparación de pares y búsquedas |
| Clientes recurrentes con Set | O(n) promedio | O(n) | Dos estructuras hash |
| Clientes recurrentes con Map | O(n) promedio | O(n) | Conteo de frecuencias |
| Combo de regalo con Map | O(n) promedio | O(n) | Búsqueda de complementos |
| Producto estrella por ciudad | O(n) promedio | O(n) | Mapas anidados |
| Primer cliente único | O(n) promedio | O(n) | Conteo y recorrido en orden |
| Mejor semana con fuerza bruta | O(n * k) | O(1) | Suma cada ventana desde cero |
| Mejor semana con ventana deslizante | O(n) | O(1) | Reutiliza la suma anterior |
| Par cercano con dos punteros | O(n log n) | O(n) | Ordenamiento más recorrido lineal |

## Informe de medición

La tabla de operaciones confirma que los algoritmos básicos crecen de forma
lineal: al multiplicar por 10 el tamaño de entrada, las operaciones observadas
también se multiplican aproximadamente por 10.

Los métodos sin recorrido, como acceder a la primera venta, permanecen en una
operación. El único recorrido básico que puede ser mayor a `n` es la búsqueda
de la venta mayor porque cuenta comparaciones adicionales.

Los tiempos reales deben interpretarse junto con las operaciones instrumentadas,
porque pueden variar por el procesador, Node.js y los datos aleatorios.
