#======================================================================
#              UNIVERSIDAD NACIONAL DEL CENTRO DEL PERÚ
#                         FACULTAD DE ECONOMÍA
#
#                     PARTE 2: ANÁLISIS FINAL
#
# TÍTULO:
# FORMALIDAD LABORAL E INGRESO MENSUAL EN UNA MUESTRA
# DE LA EPEN 2024
#
# Asignatura : Ofimática para Economistas
# Docente    : Mirko Smith Caja Ventura
# Alumno     : Ramos Romero Fernando
# Semestre   : V
# Lugar      : Huancayo - Perú
# Año        : 2026
#======================================================================


# 1. CARGA DEL PAQUETE -------------------------------------------------

library(ggplot2)


# 2. IMPORTACIÓN DE LA BASE LIMPIA ------------------------------------

datos <- read.csv(
  "data/epen_2024_limpio.csv",
  header = TRUE,
  stringsAsFactors = FALSE,
  fileEncoding = "UTF-8"
)


# 3. PREGUNTA DE ANÁLISIS ----------------------------------------------

pregunta <- paste(
  "¿Qué diferencia existe en el ingreso mensual",
  "entre los trabajadores formales e informales",
  "de la muestra EPEN 2024?"
)

cat("\n========================================\n")
cat("PREGUNTA DE ANÁLISIS\n")
cat("========================================\n")

cat(pregunta, "\n")


# 4. SELECCIÓN DE LOS TRABAJADORES OCUPADOS ---------------------------

ocupados_final <- datos[
  datos$condicion_actividad == "Ocupado" &
    !is.na(datos$condicion_actividad) &
    !is.na(datos$formalidad) &
    datos$formalidad != "" &
    !is.na(datos$ingreso_mensual),
]


cat("\nNúmero de trabajadores analizados:\n")
print(nrow(ocupados_final))


# 5. ESTADÍSTICAS SEGÚN FORMALIDAD ------------------------------------

grupos_formalidad <- split(
  ocupados_final$ingreso_mensual,
  ocupados_final$formalidad
)


resultado_formalidad <- data.frame(
  
  formalidad = names(grupos_formalidad),
  
  trabajadores = as.numeric(
    sapply(grupos_formalidad, length)
  ),
  
  ingreso_promedio = as.numeric(
    sapply(grupos_formalidad, mean)
  ),
  
  ingreso_mediano = as.numeric(
    sapply(grupos_formalidad, median)
  ),
  
  desviacion_estandar = as.numeric(
    sapply(grupos_formalidad, sd)
  ),
  
  ingreso_minimo = as.numeric(
    sapply(grupos_formalidad, min)
  ),
  
  ingreso_maximo = as.numeric(
    sapply(grupos_formalidad, max)
  ),
  
  row.names = NULL
)


cat("\n========================================\n")
cat("RESULTADOS SEGÚN FORMALIDAD\n")
cat("========================================\n")

print(resultado_formalidad)


# 6. EXTRAER LOS RESULTADOS -------------------------------------------

promedio_formal <- resultado_formalidad$ingreso_promedio[
  resultado_formalidad$formalidad == "Formal"
]

promedio_informal <- resultado_formalidad$ingreso_promedio[
  resultado_formalidad$formalidad == "Informal"
]

mediana_formal <- resultado_formalidad$ingreso_mediano[
  resultado_formalidad$formalidad == "Formal"
]

mediana_informal <- resultado_formalidad$ingreso_mediano[
  resultado_formalidad$formalidad == "Informal"
]


# 7. CALCULAR LAS BRECHAS DE INGRESO ----------------------------------

brecha_promedio <- promedio_formal - promedio_informal

brecha_porcentual <- (
  promedio_formal / promedio_informal - 1
) * 100

brecha_mediana <- mediana_formal - mediana_informal

brecha_mediana_porcentual <- (
  mediana_formal / mediana_informal - 1
) * 100


tabla_brechas <- data.frame(
  
  indicador = c(
    "Brecha del ingreso promedio",
    "Brecha porcentual del ingreso promedio",
    "Brecha del ingreso mediano",
    "Brecha porcentual del ingreso mediano"
  ),
  
  valor = c(
    brecha_promedio,
    brecha_porcentual,
    brecha_mediana,
    brecha_mediana_porcentual
  )
)


cat("\n========================================\n")
cat("BRECHAS DE INGRESO\n")
cat("========================================\n")

print(tabla_brechas)


# 8. PREPARAR LOS DATOS DEL GRÁFICO -----------------------------------

resultado_largo <- rbind(
  
  data.frame(
    formalidad = resultado_formalidad$formalidad,
    estadistico = "Promedio",
    ingreso = resultado_formalidad$ingreso_promedio
  ),
  
  data.frame(
    formalidad = resultado_formalidad$formalidad,
    estadistico = "Mediana",
    ingreso = resultado_formalidad$ingreso_mediano
  )
)


formato_soles <- function(x) {
  
  paste0(
    "S/ ",
    format(
      round(x, 2),
      big.mark = ",",
      decimal.mark = ".",
      nsmall = 2,
      scientific = FALSE,
      trim = TRUE
    )
  )
}


# 9. GRÁFICO DEL ANÁLISIS FINAL ---------------------------------------

grafico_final <- ggplot(
  resultado_largo,
  aes(
    x = formalidad,
    y = ingreso,
    fill = estadistico
  )
) +
  geom_col(
    position = position_dodge(width = 0.80),
    width = 0.70
  ) +
  geom_text(
    aes(label = formato_soles(ingreso)),
    position = position_dodge(width = 0.80),
    vjust = -0.40,
    size = 4
  ) +
  expand_limits(
    y = max(resultado_largo$ingreso) * 1.20
  ) +
  scale_y_continuous(
    labels = formato_soles
  ) +
  labs(
    title = "Los trabajadores formales presentan mayores ingresos",
    subtitle = "Comparación del ingreso mensual promedio y mediano",
    x = "Situación laboral",
    y = "Ingreso mensual",
    fill = "Estadístico",
    caption = "Fuente: INEI - EPEN 2024. Elaboración propia."
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(face = "bold"),
    legend.position = "bottom"
  )


print(grafico_final)


# 10. GUARDAR EL GRÁFICO FINAL ----------------------------------------

ggsave(
  filename = "figures/grafico_05_analisis_final.png",
  plot = grafico_final,
  width = 10,
  height = 7,
  dpi = 300
)


# 11. REDACTAR LA CONCLUSIÓN ------------------------------------------

conclusion <- paste0(
  
  "En la muestra analizada, el ingreso mensual promedio de los ",
  "trabajadores formales fue de ",
  formato_soles(promedio_formal),
  
  ", mientras que el ingreso promedio de los trabajadores ",
  "informales fue de ",
  formato_soles(promedio_informal),
  
  ". La diferencia fue de ",
  formato_soles(brecha_promedio),
  
  ", equivalente a ",
  round(brecha_porcentual, 2),
  
  "% respecto al ingreso promedio informal. ",
  
  "Asimismo, la mediana del ingreso formal superó a la mediana ",
  "del ingreso informal en ",
  formato_soles(brecha_mediana),
  
  ". Estos resultados muestran una asociación entre la formalidad ",
  "laboral y mayores niveles de ingreso dentro de la muestra. ",
  
  "Sin embargo, los resultados no demuestran causalidad y no deben ",
  "generalizarse automáticamente a todo el Perú."
)


cat("\n========================================\n")
cat("CONCLUSIÓN FINAL\n")
cat("========================================\n")

cat(conclusion, "\n")


# 12. GUARDAR LOS RESULTADOS ------------------------------------------

write.csv(
  resultado_formalidad,
  "data/resultado_analisis_final.csv",
  row.names = FALSE,
  fileEncoding = "UTF-8"
)

write.csv(
  tabla_brechas,
  "data/brechas_ingreso.csv",
  row.names = FALSE,
  fileEncoding = "UTF-8"
)


cat("\n========================================\n")
cat("PARTE 2 FINALIZADA CORRECTAMENTE\n")
cat("========================================\n")

cat("\nGráfico guardado en:\n")
cat("figures/grafico_05_analisis_final.png\n")