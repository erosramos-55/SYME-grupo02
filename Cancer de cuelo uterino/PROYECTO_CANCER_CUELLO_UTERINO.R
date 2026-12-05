
# PROYECTO: CANCER DE CUELLO UTERINO
# Base de datos simulada de 200 mujeres

set.seed(123)

# Crear carpetas para organizar el proyecto
dir.create("datos", showWarnings = FALSE)
dir.create("scripts", showWarnings = FALSE)
dir.create("graficos", showWarnings = FALSE)
dir.create("resultados", showWarnings = FALSE)

# Cantidad de participantes
n <- 200

# Generar edades
edad <- sample(20:65, n, replace = TRUE)

# Procedencia
procedencia <- sample(
  c("Urbana", "Rural"),
  n,
  replace = TRUE,
  prob = c(0.75, 0.25)
)

# Edad de inicio de vida sexual
inicio_vida_sexual <- sample(
  14:28,
  n,
  replace = TRUE
)

# Vacunacion contra el VPH
vacunacion_vph <- sample(
  c("Si", "No"),
  n,
  replace = TRUE,
  prob = c(0.40, 0.60)
)

# Tabaquismo
tabaquismo <- sample(
  c("Si", "No"),
  n,
  replace = TRUE,
  prob = c(0.20, 0.80)
)

# Antecedentes familiares
antecedentes_familiares <- sample(
  c("Si", "No"),
  n,
  replace = TRUE,
  prob = c(0.15, 0.85)
)

# Realizacion de prueba de VPH
prueba_vph <- sample(
  c("Positivo", "Negativo", "No realizada"),
  n,
  replace = TRUE,
  prob = c(0.25, 0.55, 0.20)
)

# Resultado de Papanicolaou
papanicolaou <- sample(
  c("Normal", "Anormal", "No realizado"),
  n,
  replace = TRUE,
  prob = c(0.65, 0.20, 0.15)
)

# Resultado citologico simulado
lesion_cervical <- sample(
  c("Con lesion", "Sin lesion"),
  n,
  replace = TRUE,
  prob = c(0.25, 0.75)
)

# Crear base de datos
datos <- data.frame(
  ID = 1:n,
  Edad = edad,
  Procedencia = procedencia,
  Inicio_vida_sexual = inicio_vida_sexual,
  Vacunacion_VPH = vacunacion_vph,
  Tabaquismo = tabaquismo,
  Antecedentes_familiares = antecedentes_familiares,
  Prueba_VPH = prueba_vph,
  Papanicolaou = papanicolaou,
  Lesion_cervical = lesion_cervical
)

# Guardar archivo CSV
write.csv(
  datos,
  "datos/base_datos_cancer_cuello_uterino.csv",
  row.names = FALSE
)

# Mostrar los primeros registros
head(datos)

# Verificar cantidad de participantes
dim(datos)

# Mostrar estructura de la base de datos
str(datos)

# Confirmar que el archivo se creo correctamente
cat("ARCHIVO CSV CREADO CORRECTAMENTE\n")
cat("Cantidad de mujeres:", nrow(datos), "\n")
