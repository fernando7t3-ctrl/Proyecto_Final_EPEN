<div align="center">

# UNIVERSIDAD NACIONAL DEL CENTRO DEL PERÚ

## FACULTAD DE ECONOMÍA

### PROYECTO FINAL DE RSTUDIO

# ANÁLISIS EXPLORATORIO DEL EMPLEO, LA INFORMALIDAD Y LOS INGRESOS EN UNA MUESTRA DE LA EPEN 2024

**Asignatura:** Ofimática para Economistas  
**Docente:** Mirko Smith Caja Ventura  
**Alumno:** Ramos Romero Fernando  
**Semestre:** V  
**Lugar:** Huancayo - Perú  
**Año:** 2026

</div>

---

## 1. Contexto del conjunto de datos

El presente proyecto utiliza una muestra oficial de la Encuesta Permanente de Empleo Nacional (EPEN) correspondiente al año 2024.

La institución encargada de proporcionar los datos es el Instituto Nacional de Estadística e Informática (INEI). La encuesta tiene como finalidad generar información relacionada con el empleo, desempleo, informalidad e ingresos de la población.

La base original contiene 200 observaciones y 132 variables. Para el análisis se seleccionaron las variables relacionadas con sexo, edad, condición de actividad, ingreso mensual y formalidad laboral.

## 2. Objetivo

Desarrollar un análisis exploratorio de datos para describir las principales características laborales de la muestra e identificar diferencias en la condición de actividad, la informalidad y los ingresos.

## 3. Fuente de datos

- **Institución:** Instituto Nacional de Estadística e Informática (INEI).
- **Encuesta:** Encuesta Permanente de Empleo Nacional (EPEN).
- **Año:** 2024.
- **Formato original:** CSV.
- **Origen:** Plataforma Nacional de Datos Abiertos del Estado Peruano.

## 4. Variables analizadas

| Variable original | Variable creada | Descripción |
|---|---|---|
| `C207` | `sexo` | Sexo de la persona |
| `C208` | `edad` | Edad en años cumplidos |
| `OCUP300` | `condicion_actividad` | Condición laboral de la persona |
| `INGTOT` | `ingreso_mensual` | Ingreso mensual total |
| `Informal_P` | `formalidad` | Empleo formal o informal |
| `RESIDENT` | `residente` | Condición de residencia habitual |

## 5. Limpieza y preparación

Durante la preparación de la base se realizaron las siguientes operaciones:

- Selección de variables relevantes.
- Cambio de nombres de variables.
- Conversión de edad e ingreso a formato numérico.
- Recodificación de variables categóricas.
- Creación de grupos de edad.
- Filtrado de residentes de 14 años a más.
- Selección de personas con información laboral válida.
- Identificación de valores faltantes.

## 6. Estadísticas descriptivas

Los principales resultados obtenidos fueron:

- 139 personas presentaron información laboral válida.
- 80 personas se encontraban ocupadas.
- 45 personas fueron clasificadas como inactivas.
- 7 personas fueron clasificadas como desocupadas abiertas.
- 7 personas fueron clasificadas como desocupadas ocultas.
- 54 trabajadores presentaron empleo informal.
- 26 trabajadores presentaron empleo formal.
- La informalidad representó el 67.50% de los trabajadores ocupados analizados.
- El ingreso mensual promedio general fue aproximadamente S/ 1,431.01.
- El ingreso promedio de los hombres fue aproximadamente S/ 1,634.32.
- El ingreso promedio de las mujeres fue aproximadamente S/ 1,141.45.

## 7. Visualizaciones del EDA

El collage contiene cuatro gráficos relacionados con condición de actividad, ingreso según sexo, formalidad laboral e ingreso según formalidad.

![Collage de gráficos](figures/collage_graficos.png)

## 8. Pregunta de análisis final

**¿Qué diferencia existe en el ingreso mensual entre los trabajadores formales e informales de la muestra EPEN 2024?**

## 9. Resultados del análisis final

El ingreso mensual promedio de los trabajadores formales fue aproximadamente S/ 2,161.38, mientras que el ingreso promedio de los trabajadores informales fue aproximadamente S/ 1,079.35.

La diferencia fue aproximadamente S/ 1,082.03. Esto significa que el ingreso promedio formal fue alrededor de 100.25% mayor que el ingreso promedio informal dentro de la muestra.

La mediana del ingreso formal también fue superior a la mediana del ingreso informal.

![Gráfico del análisis final](figures/grafico_05_analisis_final.png)

## 10. Conclusiones

1. La condición de ocupado fue la categoría laboral con mayor frecuencia dentro de la población analizada.
2. La informalidad laboral predominó entre los trabajadores ocupados de la muestra.
3. Los hombres presentaron un ingreso mensual promedio superior al de las mujeres.
4. Los trabajadores formales presentaron ingresos promedio y medianos superiores a los trabajadores informales.
5. Los resultados muestran una asociación entre formalidad laboral y mayores ingresos, pero no demuestran causalidad.
6. Las conclusiones corresponden únicamente a la muestra utilizada y no deben generalizarse automáticamente a todo el Perú.

## 11. Estructura del proyecto

```text
Proyecto_Final_EPEN/
│
├── data/
│   ├── EPEN_2024_BD_Publicacion_Dpto.csv
│   ├── epen_2024_limpio.csv
│   ├── tabla_actividad.csv
│   ├── tabla_formalidad.csv
│   ├── ingreso_sexo.csv
│   └── ingreso_formalidad.csv
│
├── figures/
│   ├── collage_graficos.png
│   ├── grafico_01_actividad.png
│   ├── grafico_02_ingreso_sexo.png
│   ├── grafico_03_formalidad.png
│   ├── grafico_04_ingreso_formalidad.png
│   └── grafico_05_analisis_final.png
│
├── scripts/
│   ├── EDA.R
│   └── 04_analisis_final.R
│
└── README.md
```

## 12. Autor

**Ramos Romero Fernando**  
Estudiante de Economía - V semestre  
Universidad Nacional del Centro del Perú
