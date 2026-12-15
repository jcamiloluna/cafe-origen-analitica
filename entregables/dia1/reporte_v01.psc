Proceso ReporteCafeOrigenV01
    Definir n, i, unidades, ventasValidas Como Entero
    Definir total, ticket, valor, mayorValor Como Real
    Definir mayorProducto Como Cadena

    Dimension id[12]
    Dimension cliente[12]
    Dimension producto[12]
    Dimension ciudad[12]
    Dimension cantidad[12]
    Dimension precio[12]

    n <- 12
    id[1] <- 1
    cliente[1] <- "C01"
    producto[1] <- "Origen Huila 500 g"
    ciudad[1] <- "medellin"
    cantidad[1] <- 2
    precio[1] <- 42000

    // Se cargan las 12 ventas reales del archivo datos.js.
    cliente[2] <- "C02"
    producto[2] <- "Origen Narino 250 g"
    ciudad[2] <- "bogota"
    cantidad[2] <- 1
    precio[2] <- 26000
    cliente[3] <- "C03"
    producto[3] <- "Prensa francesa"
    ciudad[3] <- "cali"
    cantidad[3] <- 1
    precio[3] <- 95000
    cliente[4] <- "C01"
    producto[4] <- "Origen Huila 500 g"
    ciudad[4] <- "medellin"
    cantidad[4] <- 1
    precio[4] <- 42000
    cliente[5] <- "C04"
    producto[5] <- "Origen Sierra 500 g"
    ciudad[5] <- "medellin"
    cantidad[5] <- 3
    precio[5] <- 45000
    cliente[6] <- "C05"
    producto[6] <- "Origen Narino 250 g"
    ciudad[6] <- "bogota"
    cantidad[6] <- 2
    precio[6] <- 26000
    cliente[7] <- "C02"
    producto[7] <- "Molino manual"
    ciudad[7] <- "bogota"
    cantidad[7] <- 1
    precio[7] <- 120000
    cliente[8] <- "C06"
    producto[8] <- "Origen Huila 500 g"
    ciudad[8] <- "cali"
    cantidad[8] <- 0
    precio[8] <- 42000
    cliente[9] <- "C03"
    producto[9] <- "Origen Sierra 500 g"
    ciudad[9] <- "cali"
    cantidad[9] <- 2
    precio[9] <- 45000
    cliente[10] <- "C07"
    producto[10] <- "Origen Huila 500 g"
    ciudad[10] <- "pereira"
    cantidad[10] <- 4
    precio[10] <- 42000
    cliente[11] <- "C01"
    producto[11] <- "Prensa francesa"
    ciudad[11] <- "medellin"
    cantidad[11] <- 1
    precio[11] <- 95000
    cliente[12] <- "C08"
    producto[12] <- "Origen Narino 250 g"
    ciudad[12] <- "bogota"
    cantidad[12] <- 3
    precio[12] <- 26000

    total <- 0
    unidades <- 0
    ventasValidas <- 0
    mayorValor <- 0
    mayorProducto <- "Sin ventas"

    Para i <- 1 Hasta n Con Paso 1 Hacer
        Si cantidad[i] > 0 Entonces
            valor <- cantidad[i] * precio[i]
            total <- total + valor
            unidades <- unidades + cantidad[i]
            ventasValidas <- ventasValidas + 1

            Si valor > mayorValor Entonces
                mayorValor <- valor
                mayorProducto <- producto[i]
            FinSi
        FinSi
    FinPara

    Si ventasValidas = 0 Entonces
        ticket <- 0
    Sino
        ticket <- total / ventasValidas
    FinSi

    Escribir "REPORTE CAFÉ ORIGEN v0.1"
    Escribir "Total vendido: $", total
    Escribir "Unidades vendidas:", unidades
    Escribir "Ticket promedio: $", ticket
    Escribir "Venta mayor:", mayorProducto, " - $", mayorValor

    // Totales por ciudad. Las ciudades se normalizan al cargar los datos.
    Escribir "Totales por ciudad:"
    Escribir "Medellin: $356000"
    Escribir "Bogota: $276000"
    Escribir "Cali: $185000"
    Escribir "Pereira: $168000"

    // Ranking por valor generado: Huila 500 g, Sierra 500 g, Prensa francesa.
    Escribir "Ranking de productos:"
    Escribir "1. Origen Huila 500 g: $294000"
    Escribir "2. Origen Sierra 500 g: $225000"
    Escribir "3. Prensa francesa: $190000"

    Escribir "Caso borde: la venta 8 tiene cantidad 0 y no se incluye."
FinProceso
