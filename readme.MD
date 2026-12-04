# ABM en base al Modelo de Protestas.

En el siguiente repositorio se encuentra un modelo basado en agentes (ABM), realizado en el software [NetLogo](https://www.netlogo.org/) en el marco del curso "Introducción a la Ciencia Social Computacional", realizado por el [Dr. Mauricio Salgado](https://facso.uchile.cl/sociologia/cuerpo-academico/mauricio-salgado)

El trabajo ha sido realizado por

- Renato De Luca Escobar
- Elena Yañez Rodríguez

El modelo intenta aplicar el mecanismo formulado por Kim y Hanneman (2011)

## Working tree

```text
social-architecture-capitalism/
├── .Rprofile                       # Configuración de R
├── informe.qmd                     # Documento fuente Quarto del informe
├── informe.pdf                     # Informe renderizado (raíz)
├── README.md
├── input/
│   ├── Pauta_Proyecto_Final.pdf    # Enunciado/pauta del proyecto
│   ├── coleman1.png
│   ├── coleman2.png
│   └── abm/
│       ├── sindicatos-chile-huelgas-KH.nlogox
│       ├── sindicatos-chile-huelgas-KH experiment 2-spreadsheet.csv
│       └── sindicatos-chile-huelgas-KH experiment 2-stats.csv
├── process/
│   └── analisis.R                  # Script de análisis en R
├── output/
│   ├── informe.pdf                 # Informe final renderizado
│   ├── avg_duration.png
│   ├── avg_strength.png
│   ├── events.png
│   ├── firms_on_strike.png
│   ├── max_peak.png
│   ├── session_info.txt
│   └── tabla_descriptiva.csv
├── refs/
│   ├── apa.csl                     # Estilo de citas APA
│   └── bib.bib                     # Base bibliográfica
├── readme_files/                   # Recursos generados al renderizar el README
├── readme.html                     # README renderizado
├── renv/                           # Entorno de renv (paquete para reproducibilidad de R)
└── renv.lock                       # Lockfile de dependencias de R
```

## Descripción de carpetas

- **`input/`**: materiales de entrada (pauta del proyecto).
- **`process/`**: scripts de procesamiento y análisis.
- **`output/`**: productos generados (informe PDF, CSVs de BehaviorSpace, etc.).
- **`refs/`**: referencias bibliográficas y estilo de citación.

# Repositorio

El trabajo se almacena en el siguiente enlace de [GitHub](https://github.com/renatodeluca/social-architecture-capitalism)


# Referencias

Kim, J., & Hanneman, R. (2011). A Computational Model of Worker Protest.Journal of Artificial Socie-ties and Social Simulation,14(3), 1.https://doi.org/10.18564/jasss.1770