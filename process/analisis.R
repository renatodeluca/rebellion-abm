# Renato De Luca Escobar y Elena Yañez Rodríguez
# Análisis resultados ABM
# Se busca desglosar el código para facilitar la reproducibilidad a lo largo de este archivo.
library(tidyverse)

set.seed(123)  # aleatorización de boxplots con semilla reproducible
dir.create("output", showWarnings = FALSE)

# ordenar y cargar bbdd
archivo <- file.path("input", "abm",
                     "sindicatos-chile-huelgas-KH experiment 2-spreadsheet.csv")

raw <- read.csv(archivo, header = FALSE, skip = 6, fill = TRUE,
                colClasses = "character", na.strings = "",
                col.names = paste0("V", 1:1321))

fila <- function(nombre) {
  as.character(unlist(raw[which(raw$V1 == nombre)[1], -1]))
}

datos <- tibble(
  run      = as.integer(fila("[run number]")),
  reporter = fila("[reporter]"),
  valor    = as.numeric(fila("[final]")),
  wd       = as.numeric(fila("wage-dispersion")),
  tagging  = as.numeric(fila("tagging")),
  prot     = as.numeric(fila("union-protection"))
) %>%
  group_by(run) %>%
  mutate(across(c(wd, tagging, prot), ~ first(na.omit(.x)))) %>%
  ungroup() %>%
  filter(reporter %in% c("events", "max-peak", "avg-strength",
                         "avg-duration", "firms-on-strike")) %>%
  pivot_wider(names_from = reporter, values_from = valor) %>%
  rename(max_peak = `max-peak`, avg_strength = `avg-strength`,
         avg_duration = `avg-duration`, firms_on_strike = `firms-on-strike`)

# Tabla con decriptivos
tabla <- datos %>%
  group_by(wd, tagging, prot) %>%
  summarise(n = n(),
            across(c(events, max_peak, avg_strength, avg_duration, firms_on_strike),
                   list(media = mean, de = sd), .names = "{.col}_{.fn}"),
            .groups = "drop") %>%
  mutate(across(where(is.numeric), ~ round(.x, 3)))

write.csv(tabla, file.path("output", "tabla_descriptiva.csv"), row.names = FALSE)

# boxplots
vars <- c(events = "Frecuencia de eventos",
          max_peak = "Pico máximo",
          avg_strength = "Fuerza promedio",
          avg_duration = "Duración promedio",
          firms_on_strike = "Firmas en huelga")

for (v in names(vars)) {
  p <- ggplot(datos, aes(x = factor(tagging), y = .data[[v]], fill = factor(wd))) +
    geom_boxplot(outlier.shape = NA, alpha = 0.7) +
    geom_point(position = position_jitterdodge(jitter.width = 0.15),
               size = 1, alpha = 0.5) +
    facet_wrap(~ prot, labeller = labeller(prot = function(x) paste("Protección sindical =", x))) +
    scale_fill_brewer(palette = "Set2", name = "Dispersión salarial") +
    labs(x = "Tagging (%)", y = vars[[v]], title = vars[[v]]) +
    theme_minimal(base_size = 12) +
    theme(legend.position = "bottom")

  ggsave(file.path("output", paste0("boxplot_", v, ".png")), p,
         width = 8, height = 5, dpi = 300, bg = "white")
}

#registro de la sesión para la reproducibilidad
writeLines(capture.output(sessionInfo()), file.path("output", "session_info.txt"))

sessionInfo()
