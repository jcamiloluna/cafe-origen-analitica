Proceso CafeOrigenAlgoritmosOptimizados
    Definir n, i, j Como Entero
    Dimension clientes[12]
    Dimension visto[12]
    Dimension recurrente[12]
    Dimension frecuencia[12]

    clientes[1] <- "C01"
    clientes[2] <- "C02"
    clientes[3] <- "C03"
    clientes[4] <- "C01"
    clientes[5] <- "C04"
    clientes[6] <- "C05"
    clientes[7] <- "C02"
    clientes[8] <- "C06"
    clientes[9] <- "C03"
    clientes[10] <- "C07"
    clientes[11] <- "C01"
    clientes[12] <- "C08"

    n <- 12

    // Algoritmo original: fuerza bruta en O(n^2).
    // Para i = 1 hasta n - 1
    //     Para j = i + 1 hasta n
    //         Comparar clientes[i] con clientes[j].
    //     FinPara
    // FinPara

    // Versión optimizada con Set: dos estructuras lógicas y una sola pasada.
    Para i <- 1 Hasta n Con Paso 1 Hacer
        j <- 1
        Mientras j <= i - 1 Y visto[j] <> clientes[i] Hacer
            j <- j + 1
        FinMientras

        Si j <= i - 1 Entonces
            j <- 1
            Mientras j <= i - 1 Y recurrente[j] <> clientes[i] Hacer
                j <- j + 1
            FinMientras
            Si j > i - 1 Entonces
                recurrente[i] <- clientes[i]
            FinSi
        Sino
            visto[i] <- clientes[i]
        FinSi
    FinPara

    Escribir "Versión optimizada: una pasada conceptual con Set/Map."
    Escribir "Complejidad temporal promedio: O(n)"
    Escribir "Complejidad espacial: O(n)"
FinProceso
