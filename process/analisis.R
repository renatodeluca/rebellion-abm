# Renato De Luca Escobar y Elena Yañez Rodríguez
# Análisis resultados ABM
# Se busca desglosar el código para facilitar la reproducibilidad a lo largo de este archivo.
# Ciertas partes del código fueron realizadas con opencode modelo BigPickle (IA dentro del IDE).

library(tidyverse)

set.seed(123)

dir.create("output", showWarnings = FALSE)

# cargar dato
archivo <- file.path("input", "abm",
                     "sindicatos-chile-huelgas-KH experiment 2-spreadsheet.csv")

raw <- read.csv(archivo, header = FALSE, skip = 6, fill = TRUE,
                colClasses = "character", na.strings = "",
                col.names = paste0("V", 1:1321))

fila <- function(nombre) {
  as.character(unlist(raw[which(raw$V1 == nombre)[1], -1]))
}

# preparar bbdd
datos <- tibble(
  run = as.integer(fila("[run number]")),
  reporter = fila("[reporter]"),
  valor = as.numeric(fila("[final]")),
  wd = as.numeric(fila("wage-dispersion")),
  tagging = as.numeric(fila("tagging")),
  prot = as.numeric(fila("union-protection"))
) %>%
  group_by(run) %>%
  mutate(across(c(wd, tagging, prot), ~ first(na.omit(.x)))) %>%
  ungroup() %>%
  filter(reporter %in% c("events", "max-peak", "avg-strength",
                         "avg-duration", "firms-on-strike")) %>%
  pivot_wider(names_from = reporter, values_from = valor) %>%
  rename(max_peak = `max-peak`,
         avg_strength = `avg-strength`,
         avg_duration = `avg-duration`,
         firms_on_strike = `firms-on-strike`)

#variables de resultado
vars <- c(
  events = "Frecuencia de eventos",
  max_peak = "Pico máximo",
  avg_strength = "Fuerza promedio",
  avg_duration = "Duración promedio",
  firms_on_strike = "Firmas en huelga"
)

# Media y dispersión por configuración
tabla <- datos %>%
  group_by(wd, tagging, prot) %>%
  summarise(
    across(all_of(names(vars)),
           list(media = ~mean(.x, na.rm = TRUE),
                de = ~sd(.x, na.rm = TRUE)),
           .names = "{.col}_{.fn}"),
    n = n(),
    .groups = "drop"
  )

write.csv(tabla, "output/tabla_descriptiva.csv", row.names = FALSE)

# gráficos: corridas individuales, media y desviación estándar
for (v in names(vars)) {
  p <- ggplot(datos, aes(x = factor(tagging), y = .data[[v]],
                         color = factor(wd),
                         group = interaction(wd, tagging))) +
    geom_point(position = position_jitterdodge(
      jitter.width = 0.12, dodge.width = 0.7),
      alpha = 0.5, size = 1.5) +
    stat_summary(fun.data = mean_sdl, fun.args = list(mult = 1),
                 geom = "errorbar", position = position_dodge(0.7),
                 width = 0.15, color = "black") +
    stat_summary(fun = mean, geom = "point",
                 position = position_dodge(0.7),
                 shape = 18, size = 4, color = "black") +
    facet_wrap(~prot) +
    scale_color_brewer(palette = "Set2", name = "Dispersión salarial") +
    labs(x = "Tagging (%)", y = vars[[v]], title = vars[[v]],
         subtitle = "Puntos: corridas individuales | Rombo: media | Barras: ±1 DE") +
    theme_minimal() +
    theme(legend.position = "bottom")

  ggsave(paste0("output/", v, ".png"), p,
         width = 9, height = 5.5, dpi = 300)
}

# reproducibilidad
writeLines(capture.output(sessionInfo()), "output/session_info.txt")
sessionInfo()
