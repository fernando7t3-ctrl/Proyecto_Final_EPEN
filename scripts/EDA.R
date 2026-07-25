#======================================================================
#              UNIVERSIDAD NACIONAL DEL CENTRO DEL PERÚ
#                         FACULTAD DE ECONOMÍA
#
#                       PROYECTO FINAL DE RSTUDIO
#
# TÍTULO:
# ANÁLISIS EXPLORATORIO DEL EMPLEO, LA INFORMALIDAD Y LOS INGRESOS
# EN UNA MUESTRA DE LA EPEN 2024
#
# Institución de los datos:
# Instituto Nacional de Estadística e Informática (INEI)
#
# Asignatura : Ofimática para Economistas
# Docente    : Mirko Smith Caja Ventura
# Alumno     : Ramos Romero Fernando
# Semestre   : V
# Lugar      : Huancayo - Perú
# Año        : 2026
#======================================================================


# 1. IMPORTACIÓN DE LA BASE DE DATOS -----------------------------------

df <- read.csv(
  "data/EPEN_2024_BD_Publicacion_Dpto.csv",
  header = TRUE,
  stringsAsFactors = FALSE,
  check.names = FALSE,
  na.strings = c("", "NA")
)


# 2. EXPLORACIÓN INICIAL ------------------------------------------------

# Abrir la base en una tabla
View(df)

# Cantidad de filas y columnas
dim(df)

# Nombres de las primeras 30 variables
names(df)[1:30]

# Primeras seis observaciones
head(df)

# Estructura general
str(df)

# Cantidad de filas duplicadas
sum(duplicated(df))

# 3. LIMPIEZA Y PREPARACIÓN DE LOS DATOS -------------------------------

datos <- data.frame(
  
  anio = as.integer(trimws(df$ANIO)),
  
  mes = as.integer(trimws(df$MES)),
  
  codigo_departamento = trimws(df$CCDD),
  
  area = ifelse(
    trimws(df$AREA) == "1", "Urbana",
    ifelse(trimws(df$AREA) == "2", "Rural", NA)
  ),
  
  residente = ifelse(
    trimws(df$RESIDENT) == "1", "Sí",
    ifelse(
      trimws(df$RESIDENT) == "0", "No",
      ifelse(trimws(df$RESIDENT) == "9", "Omisión", NA)
    )
  ),
  
  sexo = ifelse(
    trimws(df$C207) == "1", "Hombre",
    ifelse(trimws(df$C207) == "2", "Mujer", NA)
  ),
  
  edad = suppressWarnings(
    as.numeric(trimws(df$C208))
  ),
  
  condicion_actividad = ifelse(
    trimws(df$OCUP300) == "1", "Ocupado",
    ifelse(
      trimws(df$OCUP300) == "2", "Desocupado abierto",
      ifelse(
        trimws(df$OCUP300) == "3", "Desocupado oculto",
        ifelse(trimws(df$OCUP300) == "4", "Inactivo", NA)
      )
    )
  ),
  
  ingreso_mensual = suppressWarnings(
    as.numeric(trimws(df$INGTOT))
  ),
  
  formalidad = ifelse(
    trimws(df$Informal_P) == "1", "Informal",
    ifelse(trimws(df$Informal_P) == "2", "Formal", NA)
  ),
  
  stringsAsFactors = FALSE
)


# Crear grupos de edad

datos$grupo_edad <- cut(
  datos$edad,
  breaks = c(-Inf, 13, 24, 44, 64, Inf),
  labels = c(
    "Menor de 14 años",
    "14 a 24 años",
    "25 a 44 años",
    "45 a 64 años",
    "65 años a más"
  )
)


# Seleccionar población con información laboral válida

datos_laborales <- datos[
  datos$residente == "Sí" &
    !is.na(datos$residente) &
    datos$edad >= 14 &
    !is.na(datos$edad) &
    !is.na(datos$condicion_actividad),
]


# Seleccionar solamente personas ocupadas

ocupados <- datos_laborales[
  datos_laborales$condicion_actividad == "Ocupado",
]


# 4. COMPROBACIÓN DE LA LIMPIEZA ---------------------------------------

# Dimensiones de la base limpia
dim(datos)

# Personas con información laboral válida
dim(datos_laborales)

# Personas ocupadas
dim(ocupados)

# Valores faltantes
colSums(is.na(datos))

# Distribución por sexo
table(datos$sexo, useNA = "ifany")

# Condición de actividad
table(datos_laborales$condicion_actividad)

# Formalidad de las personas ocupadas
table(ocupados$formalidad)

# Visualizar base limpia
View(datos)

# 5. ESTADÍSTICAS DESCRIPTIVAS -----------------------------------------


# 5.1 Tabla de frecuencia por sexo

tabla_sexo <- as.data.frame(
  table(
    datos$sexo[
      datos$residente == "Sí" &
        !is.na(datos$residente)
    ]
  )
)

names(tabla_sexo) <- c(
  "sexo",
  "cantidad"
)

tabla_sexo$porcentaje <- round(
  tabla_sexo$cantidad /
    sum(tabla_sexo$cantidad) *
    100,
  2
)

tabla_sexo


# 5.2 Tabla de condición de actividad

tabla_actividad <- as.data.frame(
  table(
    datos_laborales$condicion_actividad
  )
)

names(tabla_actividad) <- c(
  "condicion_actividad",
  "cantidad"
)

tabla_actividad$porcentaje <- round(
  tabla_actividad$cantidad /
    sum(tabla_actividad$cantidad) *
    100,
  2
)

tabla_actividad <- tabla_actividad[
  order(
    tabla_actividad$cantidad,
    decreasing = TRUE
  ),
]

tabla_actividad


# 5.3 Tabla de formalidad laboral

tabla_formalidad <- as.data.frame(
  table(
    ocupados$formalidad
  )
)

names(tabla_formalidad) <- c(
  "formalidad",
  "cantidad"
)

tabla_formalidad$porcentaje <- round(
  tabla_formalidad$cantidad /
    sum(tabla_formalidad$cantidad) *
    100,
  2
)

tabla_formalidad <- tabla_formalidad[
  order(
    tabla_formalidad$cantidad,
    decreasing = TRUE
  ),
]

tabla_formalidad


# 5.4 Estadísticas descriptivas de la edad

resumen_edad <- data.frame(
  
  observaciones = sum(
    !is.na(datos$edad)
  ),
  
  promedio = mean(
    datos$edad,
    na.rm = TRUE
  ),
  
  mediana = median(
    datos$edad,
    na.rm = TRUE
  ),
  
  desviacion_estandar = sd(
    datos$edad,
    na.rm = TRUE
  ),
  
  minimo = min(
    datos$edad,
    na.rm = TRUE
  ),
  
  maximo = max(
    datos$edad,
    na.rm = TRUE
  )
)

resumen_edad


# 5.5 Estadísticas descriptivas del ingreso

resumen_ingreso <- data.frame(
  
  trabajadores = sum(
    !is.na(ocupados$ingreso_mensual)
  ),
  
  ingreso_promedio = mean(
    ocupados$ingreso_mensual,
    na.rm = TRUE
  ),
  
  ingreso_mediano = median(
    ocupados$ingreso_mensual,
    na.rm = TRUE
  ),
  
  desviacion_estandar = sd(
    ocupados$ingreso_mensual,
    na.rm = TRUE
  ),
  
  ingreso_minimo = min(
    ocupados$ingreso_mensual,
    na.rm = TRUE
  ),
  
  ingreso_maximo = max(
    ocupados$ingreso_mensual,
    na.rm = TRUE
  )
)

resumen_ingreso


# 5.6 Ingreso mensual según sexo

ingreso_sexo <- aggregate(
  
  ingreso_mensual ~ sexo,
  
  data = ocupados,
  
  FUN = function(x) {
    
    c(
      trabajadores = length(x),
      promedio = mean(x),
      mediana = median(x),
      desviacion = sd(x),
      minimo = min(x),
      maximo = max(x)
    )
  }
)

ingreso_sexo <- data.frame(
  
  sexo = ingreso_sexo$sexo,
  
  trabajadores =
    ingreso_sexo$ingreso_mensual[, "trabajadores"],
  
  ingreso_promedio =
    ingreso_sexo$ingreso_mensual[, "promedio"],
  
  ingreso_mediano =
    ingreso_sexo$ingreso_mensual[, "mediana"],
  
  desviacion_estandar =
    ingreso_sexo$ingreso_mensual[, "desviacion"],
  
  ingreso_minimo =
    ingreso_sexo$ingreso_mensual[, "minimo"],
  
  ingreso_maximo =
    ingreso_sexo$ingreso_mensual[, "maximo"]
)

ingreso_sexo


# 5.7 Ingreso mensual según formalidad laboral

ingreso_formalidad <- aggregate(
  
  ingreso_mensual ~ formalidad,
  
  data = ocupados,
  
  FUN = function(x) {
    
    c(
      trabajadores = length(x),
      promedio = mean(x),
      mediana = median(x),
      desviacion = sd(x),
      minimo = min(x),
      maximo = max(x)
    )
  }
)

ingreso_formalidad <- data.frame(
  
  formalidad = ingreso_formalidad$formalidad,
  
  trabajadores =
    ingreso_formalidad$ingreso_mensual[, "trabajadores"],
  
  ingreso_promedio =
    ingreso_formalidad$ingreso_mensual[, "promedio"],
  
  ingreso_mediano =
    ingreso_formalidad$ingreso_mensual[, "mediana"],
  
  desviacion_estandar =
    ingreso_formalidad$ingreso_mensual[, "desviacion"],
  
  ingreso_minimo =
    ingreso_formalidad$ingreso_mensual[, "minimo"],
  
  ingreso_maximo =
    ingreso_formalidad$ingreso_mensual[, "maximo"]
)

ingreso_formalidad

# 6. VISUALIZACIÓN DE DATOS --------------------------------------------


# Instalar ggplot2 solo si no está instalado

if (!requireNamespace("ggplot2", quietly = TRUE)) {
  install.packages("ggplot2")
}

library(ggplot2)


# Crear carpeta para guardar gráficos

dir.create(
  "figures",
  showWarnings = FALSE
)


# Función para mostrar cantidades en soles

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


# 6.1 Gráfico de condición de actividad

grafico_1 <- ggplot(
  tabla_actividad,
  aes(
    x = reorder(
      condicion_actividad,
      cantidad
    ),
    y = cantidad,
    fill = condicion_actividad
  )
) +
  geom_col(
    show.legend = FALSE
  ) +
  geom_text(
    aes(
      label = paste0(
        cantidad,
        " (",
        porcentaje,
        "%)"
      )
    ),
    hjust = -0.10,
    size = 4
  ) +
  coord_flip() +
  expand_limits(
    y = max(tabla_actividad$cantidad) * 1.30
  ) +
  labs(
    title = "Condición de actividad de la población analizada",
    subtitle = "Residentes de 14 años a más con información laboral válida",
    x = "Condición de actividad",
    y = "Número de personas",
    caption = "Fuente: INEI - EPEN 2024. Elaboración propia."
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(
      face = "bold"
    ),
    legend.position = "none"
  )

print(grafico_1)


# 6.2 Gráfico de ingreso promedio según sexo

grafico_2 <- ggplot(
  ingreso_sexo,
  aes(
    x = sexo,
    y = ingreso_promedio,
    fill = sexo
  )
) +
  geom_col(
    show.legend = FALSE
  ) +
  geom_text(
    aes(
      label = formato_soles(
        ingreso_promedio
      )
    ),
    vjust = -0.40,
    size = 4
  ) +
  expand_limits(
    y = max(ingreso_sexo$ingreso_promedio) * 1.20
  ) +
  scale_y_continuous(
    labels = formato_soles
  ) +
  labs(
    title = "Ingreso mensual promedio según sexo",
    subtitle = "Personas ocupadas de la muestra EPEN 2024",
    x = "Sexo",
    y = "Ingreso mensual promedio",
    caption = "Fuente: INEI - EPEN 2024. Elaboración propia."
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(
      face = "bold"
    ),
    legend.position = "none"
  )

print(grafico_2)


# 6.3 Gráfico de formalidad laboral

grafico_3 <- ggplot(
  tabla_formalidad,
  aes(
    x = formalidad,
    y = cantidad,
    fill = formalidad
  )
) +
  geom_col(
    show.legend = FALSE
  ) +
  geom_text(
    aes(
      label = paste0(
        cantidad,
        " (",
        porcentaje,
        "%)"
      )
    ),
    vjust = -0.40,
    size = 4
  ) +
  expand_limits(
    y = max(tabla_formalidad$cantidad) * 1.25
  ) +
  labs(
    title = "Situación de formalidad de las personas ocupadas",
    subtitle = "Comparación entre empleo formal e informal",
    x = "Situación laboral",
    y = "Número de trabajadores",
    caption = "Fuente: INEI - EPEN 2024. Elaboración propia."
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(
      face = "bold"
    ),
    legend.position = "none"
  )

print(grafico_3)


# 6.4 Preparar datos para el cuarto gráfico

ingreso_formalidad_largo <- rbind(
  
  data.frame(
    formalidad = ingreso_formalidad$formalidad,
    estadistico = "Promedio",
    ingreso = ingreso_formalidad$ingreso_promedio
  ),
  
  data.frame(
    formalidad = ingreso_formalidad$formalidad,
    estadistico = "Mediana",
    ingreso = ingreso_formalidad$ingreso_mediano
  )
)


# Gráfico de ingreso según formalidad

grafico_4 <- ggplot(
  ingreso_formalidad_largo,
  aes(
    x = formalidad,
    y = ingreso,
    fill = estadistico
  )
) +
  geom_col(
    position = position_dodge(
      width = 0.80
    ),
    width = 0.70
  ) +
  geom_text(
    aes(
      label = formato_soles(
        ingreso
      )
    ),
    position = position_dodge(
      width = 0.80
    ),
    vjust = -0.40,
    size = 3.5
  ) +
  expand_limits(
    y = max(ingreso_formalidad_largo$ingreso) * 1.20
  ) +
  scale_y_continuous(
    labels = formato_soles
  ) +
  labs(
    title = "Ingreso mensual según formalidad laboral",
    subtitle = "Comparación del ingreso promedio y mediano",
    x = "Situación laboral",
    y = "Ingreso mensual",
    fill = "Estadístico",
    caption = "Fuente: INEI - EPEN 2024. Elaboración propia."
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(
      face = "bold"
    ),
    legend.position = "bottom"
  )

print(grafico_4)


# 7. GUARDAR LOS GRÁFICOS ----------------------------------------------


ggsave(
  filename = "figures/grafico_01_actividad.png",
  plot = grafico_1,
  width = 9,
  height = 6,
  dpi = 300
)

ggsave(
  filename = "figures/grafico_02_ingreso_sexo.png",
  plot = grafico_2,
  width = 9,
  height = 6,
  dpi = 300
)

ggsave(
  filename = "figures/grafico_03_formalidad.png",
  plot = grafico_3,
  width = 9,
  height = 6,
  dpi = 300
)

ggsave(
  filename = "figures/grafico_04_ingreso_formalidad.png",
  plot = grafico_4,
  width = 9,
  height = 6,
  dpi = 300
)


# 8. CREAR EL COLLAGE --------------------------------------------------


crear_collage <- function() {
  
  grid::grid.newpage()
  
  grid::pushViewport(
    grid::viewport(
      layout = grid::grid.layout(
        2,
        2
      )
    )
  )
  
  print(
    grafico_1,
    vp = grid::viewport(
      layout.pos.row = 1,
      layout.pos.col = 1
    )
  )
  
  print(
    grafico_2,
    vp = grid::viewport(
      layout.pos.row = 1,
      layout.pos.col = 2
    )
  )
  
  print(
    grafico_3,
    vp = grid::viewport(
      layout.pos.row = 2,
      layout.pos.col = 1
    )
  )
  
  print(
    grafico_4,
    vp = grid::viewport(
      layout.pos.row = 2,
      layout.pos.col = 2
    )
  )
  
  grid::popViewport()
}


# Mostrar collage en RStudio

crear_collage()


# Guardar collage

png(
  filename = "figures/collage_graficos.png",
  width = 4500,
  height = 3000,
  res = 300
)

crear_collage()

dev.off()


# Mensaje de confirmación

cat("\n========================================\n")
cat("GRÁFICOS GUARDADOS CORRECTAMENTE\n")
cat("========================================\n")

list.files("figures")

# 9. GUARDAR BASE LIMPIA Y TABLAS --------------------------------------


# Guardar la base preparada

write.csv(
  datos,
  "data/epen_2024_limpio.csv",
  row.names = FALSE,
  fileEncoding = "UTF-8"
)


# Guardar las tablas descriptivas

write.csv(
  tabla_sexo,
  "data/tabla_sexo.csv",
  row.names = FALSE,
  fileEncoding = "UTF-8"
)

write.csv(
  tabla_actividad,
  "data/tabla_actividad.csv",
  row.names = FALSE,
  fileEncoding = "UTF-8"
)

write.csv(
  tabla_formalidad,
  "data/tabla_formalidad.csv",
  row.names = FALSE,
  fileEncoding = "UTF-8"
)

write.csv(
  ingreso_sexo,
  "data/ingreso_sexo.csv",
  row.names = FALSE,
  fileEncoding = "UTF-8"
)

write.csv(
  ingreso_formalidad,
  "data/ingreso_formalidad.csv",
  row.names = FALSE,
  fileEncoding = "UTF-8"
)


cat("\n========================================\n")
cat("PARTE 1 FINALIZADA CORRECTAMENTE\n")
cat("========================================\n")

cat("\nArchivos guardados en data:\n")
print(list.files("data"))

cat("\nArchivos guardados en figures:\n")
print(list.files("figures"))
