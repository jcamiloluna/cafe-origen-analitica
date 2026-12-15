# Día 2 - v0.2: tabla de operaciones

Las operaciones se cuentan con los instrumentos incluidos en `src/medir.js`.
Los valores son deterministas para las funciones instrumentadas y muestran el
crecimiento lineal esperado.

| Entradas n | Primera venta (O(1)) | Total vendido (O(n)) | Venta mayor (O(n)) | Total por ciudad (O(n)) |
|---:|---:|---:|---:|---:|
| 100 | 1 | 200 | 399 | 300 |
| 1.000 | 1 | 2.000 | 3.999 | 3.000 |
| 10.000 | 1 | 20.000 | 39.999 | 30.000 |
| 100.000 | 1 | 200.000 | 399.999 | 300.000 |

Método de conteo:

- `primeraVenta`: una visita por acceso directo.
- `totalVendidoInstrumentado`: una visita y una comparación por registro.
- `ventaMayorInstrumentada`: una visita y al menos una comparación por registro;
  puede realizar comparaciones adicionales para cantidades válidas.
- `totalPorCiudadInstrumentado`: una visita por registro y comparaciones al
  validar cantidad y existencia de la ciudad.
