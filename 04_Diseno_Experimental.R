## ---- 4. Información de muestras (diseño) ------------------------------------
sampleInfo <- pData(gsedat) %>%
  select(grupo = source_name_ch1, paciente = characteristics_ch1.1) %>%
  mutate(
    paciente = factor(gsub("patient:\\s*", "", paciente)),
    grupo    = factor(trimws(tolower(grupo)),
                      levels = c("normal", "tumor"),
                      labels = c("normal", "tumoral"))
  )

# VERIFICACIÓN: las columnas de exdat y filas de sampleInfo deben coincidir.
stopifnot(identical(colnames(exdat), rownames(sampleInfo)))

table(sampleInfo$grupo)      # ¿balanceado?
table(sampleInfo$paciente)   # ¿2 muestras por paciente (par tumor/normal)?