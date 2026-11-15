# Qué tamaño cabe en mi PC

Elige según la RAM detectada. La suma de RAM + VRAM es solo una referencia; la memoria unificada se cuenta una sola vez. Los rangos son contiguos: 30–45,9 significa 30 ≤ RAM < 46, e incluye lecturas como 45,99. Son agrupaciones conservadoras del kit, no nuevos requisitos oficiales.

| Memoria | RAM detectada | Opciones (texto idéntico al script en portugués) |
|---|---|---|
| RAM + tarjeta gráfica dedicada | <30 GB | Sem indicação automática segura |
| RAM + tarjeta gráfica dedicada | 30–45,9 GB | Gyro-S; Coder |
| RAM + tarjeta gráfica dedicada | 46–61,9 GB | Q2_0; IQ2_XS |
| RAM + tarjeta gráfica dedicada | 62–93,9 GB | IQ3_XXS; IQ3_S |
| RAM + tarjeta gráfica dedicada | 94–125,9 GB | Q2_0; IQ2_XS; IQ3_XXS; IQ3_S; UD-IQ4_XS; UD-Q4_K_XL |
| RAM + tarjeta gráfica dedicada | ≥126 GB | Q2_0; IQ2_XS; IQ3_XXS; IQ3_S; UD-IQ4_XS; UD-Q4_K_XL; UD-Q5_K_XL; UD-Q6_K_XL |
| Unificada: Mac / DGX Spark | <30 GB | Sem indicação automática segura |
| Unificada: Mac / DGX Spark | 30–45,9 GB | Sem indicação automática segura |
| Unificada: Mac / DGX Spark | 46–61,9 GB | IQ2_XS (Mac) |
| Unificada: Mac / DGX Spark | 62–93,9 GB | IQ3_XXS (Mac); IQ3_S (Mac) |
| Unificada: Mac / DGX Spark | 94–125,9 GB | IQ3_S (Mac ou DGX Spark de 128 GB); NVFP4 (somente DGX Spark de 128 GB) |
| Unificada: Mac / DGX Spark | ≥126 GB | IQ3_S (Mac ou DGX Spark de 128 GB); NVFP4 (somente DGX Spark de 128 GB) |

Margen estimado: RAM detectada − expertos − 10 GB. Expertos: Q2_0 34; IQ2_XS 35,5; IQ3_XXS 43; IQ3_S 50; Coder 23; Unsloth UD-IQ4_XS 72, UD-Q4_K_XL 88, UD-Q5_K_XL 108 y UD-Q6_K_XL 118 GB. Margen inferior a 3 GB: “cabe justo”; un valor negativo no cabe en el modo normal. En el rango 30–45,9 se necesita una GPU compatible de al menos 12 GB; Coder usa poca RAM y espacio en SSD, con pérdida de velocidad. Para Gyro-S, la documentación solo indica la memoria conjunta: margen de referencia = RAM + VRAM − 27,6 − 10 GB; esto no confirma cómo se divide entre las dos memorias.

Memoria unificada: los mismos rangos, sin sumar VRAM. Mac requiere Apple Silicon y macOS 15+; comprueba el paquete en el plan. Las opciones Spark solo se aplican al DGX Spark documentado de 128 GB nominales, aunque el sistema lea 125 GB. No se ha confirmado para otros sistemas ARM. En Spark, NVFP4 usa un archivo de expertos de 68 GB con mmap: RAM − 68 − 10 es solo una referencia, porque el contexto, la caché y la tabla también compiten por la memoria. Q2_0 y Gyro no funcionan en Spark.

Disco: Q2_0, IQ2_XS e IQ3_XXS tienen un rango de descarga conjunto de 66–76 GB; el script compara con 76 GB. IQ3_S: 84 GB es una referencia para DGX Spark, no una cifra universal para x86; confirma con --plan después de instalar. Gyro-S: 58,5 GB. Coder: ~58,6 GB, estimación del kit (29,6 + ~29). Unsloth: 94/111/158/169 GB en el orden de la lista; NVFP4: 128 GB. Reserva espacio adicional para archivos auxiliares y preparación. IQ3_S requiere tener pocas cosas abiertas; Q8_0 no está en la lista automática: ~136 GB solo para expertos.

Fontes / Sources / Fuentes: [MODELS.md](docs-oficiais/MODELS.md), [DGX_SPARK_LINUX.md](docs-oficiais/DGX_SPARK_LINUX.md), [FATOS.md](FATOS.md).
