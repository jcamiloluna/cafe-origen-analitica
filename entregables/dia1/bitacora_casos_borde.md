# Día 1 - v0.1: bitácora de casos borde

| Caso | Evidencia | Regla aplicada | Resultado esperado |
|---|---|---|---|
| Ciudad con mayúscula/minúscula | `Medellín` y `medellín` | Normalizar con `trim().toLowerCase()` | Ambas pertenecen a Medellín |
| Cantidad igual a cero | Venta `id 8`, cantidad `0` | Ignorar cuando `cantidad <= 0` | No suma dinero ni unidades |
| Sin ventas válidas | Arreglo vacío o todas las cantidades en cero | Retornar `0` en el ticket | Evitar división por cero |
| Clientes repetidos | `C01`, `C02` y `C03` aparecen varias veces | Contar frecuencias sin duplicar indicadores | Reportar cada cliente una sola vez |
| Arreglo vacío en venta mayor | Ninguna venta válida | Retornar `null` o "Sin ventas" | No intentar comparar sobre datos inexistentes |
| Espacios en nombres de ciudad | Texto con espacios al inicio/final | Aplicar `trim()` antes de agrupar | No crear ciudades duplicadas |

El reporte v0.1 conserva los registros originales para trazabilidad, pero excluye cantidades no positivas de los cálculos.
