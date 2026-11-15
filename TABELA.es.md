# Qué tamaño cabe en mi PC

En el modo normal, elige según la **RAM: especialistas + unos 10 GB para el sistema y los programas**. Una tarjeta más grande acelera, pero no reduce esa RAM fuera del modo de poca RAM. RAM + VRAM sirve solo como referencia; la memoria unificada se cuenta una sola vez.
**Elige el tamaño más grande que quepa holgadamente en la RAM**. La tabla agrupa las estimaciones de la documentación por rango; no garantiza que funcione.
Los pesos del modelo no lo incluyen todo: deja espacio para el sistema, el contexto (el texto que el modelo tiene en cuenta a la vez) y otras aplicaciones.

Q2_0, IQ2_XS, IQ3_XXS, IQ3_S son tamaños (paquetes) del mismo modelo; ISTA-DASLab y Unsloth son quienes prepararon cada paquete.

| Memoria total / equipo | Qué considerar | Velocidad relativa y calidad |
|---|---|---|
| 32 GB en total | 32 GB en total (RAM + VRAM) no alcanzan para ninguno de los cuatro paquetes originales completos. No lo confundas con 32 GB de RAM más una tarjeta, que es el caso de la fila siguiente. | La suma por sí sola no confirma que otro modelo funcione; consulta los requisitos de RAM y de la tarjeta. |
| 40–47 GB en total — PC gamer común (p. ej.: 12 GB de tarjeta + 32 GB de RAM = 44 GB) | Con 32 GB de RAM y una tarjeta de 12–16 GB, considera **Gyro-S para uso general** (27,6 GB sumando RAM y tarjeta; descarga de 58,5 GB) o **Coder para código**, en el modo de poca RAM. Gyro es una forma de comprimir que usa menos memoria y es más lenta. Una tarjeta de 16 GB eleva la suma a 48 GB, pero sigue siendo este caso. | Gyro-S es el más pequeño, tiene menor calidad y es más lento. Coder está orientado al código; con una tarjeta pequeña, la lectura del SSD lo hace mucho más lento. |
| Alternativa: Qwen3.6-35B-A3B | De 32 a 52 GB de RAM, según el paquete; es un requisito de RAM, no de la suma de RAM + VRAM. | Modelo más pequeño; no extrapoles la velocidad de los paquetes Qwen3.8. |
| Alternativa: DeepSeek V4.1-Flash | Tarjeta de 12 GB o más + 46–64 GB de RAM + 257 GB de disco para el paquete 2.00 bpw (bits por peso del modelo). El README distingue entre descarga y espacio libre: unos 265 GB libres. | RTX 3060 12 GB + 46 GB de RAM: de 9 a 11 tokens/s de respuesta en el README, Strata 0.2.5. |
| 48 GB de RAM | Q2_0: 34 GB para expertos + 10 GB; IQ2_XS: 35,5 GB + 10 GB. Margen = RAM leída − expertos − 10 GB. Con 46 GB leídos: 2 GB / 0,5 GB. Si es inferior a 3 GB: cabe justo: prefiere el más pequeño o cierra programas. | Q2_0: más rápido, buena. IQ2_XS: rápido, mejor. |
| 64 GB de RAM | IQ3_XXS: 43 GB para expertos + 10 GB; IQ3_S: 50 GB + 10 GB. Margen = RAM leída − expertos − 10 GB. Con 62,5 GB leídos: 9,5 GB / 2,5 GB. Si es inferior a 3 GB: cabe justo: prefiere el más pequeño o cierra programas. IQ3_S con pocas cosas abiertas. | IQ3_XXS: más lento, excelente. IQ3_S: el más lento, el mejor. |
| 96 GB de RAM | Los cuatro ISTA-DASLab son candidatos. Unsloth UD-IQ4_XS pide ~72 GB de RAM; UD-Q4_K_XL, ~88 GB de RAM. La suma no sustituye este requisito. | En la R9700 de 32 GB: UD-Q4_K_XL alcanza 63 tokens/s en narrativa y 87 en código; IQ3_S en la misma tarjeta: 75 y 95. UD-IQ4_XS no tiene una línea de velocidad en esta tabla. Mediciones históricas, motores anteriores a 0.1.45.3 (MODELS.md); no son una promesa para un PC de 96 GB. |
| 128+ GB de RAM | ISTA-DASLab con más espacio para el sistema. Compara Unsloth según la RAM real: Q8_0 todavía pide ~136 GB de RAM; no basta con tener 128 GB en total. | IQ3_S empata con el modelo completo en las pruebas publicadas; no es una garantía para todas las tareas. |
| DGX Spark | 128 GB unificados, contados una sola vez. IQ3_S o NVFP4 (formato de 4 bits de NVIDIA para tarjetas nuevas); solo terminal. DGX Spark es un ordenador compacto de NVIDIA con 128 GB de memoria unificada. Q2_0 y Gyro no funcionan en Linux ARM64 (arquitectura de procesador ARM de 64 bits). | IQ3_S: unos 46 tokens/s, medidos por el proyecto en ese equipo. |
| Mac Apple Silicon | La memoria unificada se cuenta una sola vez. macOS 15 o posterior; consulta el paquete compatible y el plan. El paquete para Mac no admite Mac Intel. | No traslades al Mac la velocidad de una tarjeta NVIDIA. |

La documentación dice literalmente: With 64 GB of RAM every size fits (IQ3_S with little else open). With 48 GB, Q2_0 and IQ2_XS fit. (MODELS.md).

## La división importa

| Paquete | Especialistas en la RAM | RAM con ~10 GB de margen |
|---|---:|---:|
| Q2_0 | 34 GB | ~44 GB |
| IQ2_XS | 35,5 GB | ~45,5 GB |
| IQ3_XXS | 43 GB | ~53 GB |
| IQ3_S | 50 GB | ~60 GB |
| Coder | 23 GB | ~33 GB |

Estos umbrales también orientan el script entre los rangos de 48/64 GB; 32 GB con una GPU adecuada es el caso especial de poca RAM de Coder.
La documentación pide unos 10 GB adicionales a los especialistas para el sistema y los programas. Una tarjeta más grande acelera, pero no reduce esa RAM fuera del modo de poca RAM.
Por eso, tener 48 GB sumados no equivale a tener 48 GB de RAM. La escala de velocidad de arriba compara los paquetes originales entre sí, no los equipos.

## Unsloth: más bits, más RAM

Cuantizar consiste en guardar los números del modelo con menos bits (unidades de información). Más bits pueden preservar mejor los números, pero ocupan más memoria.
La recomendación de la documentación empieza por ISTA-DASLab, luego Unsloth, Gyro y otros, según la compatibilidad. El setup puede seleccionar otra opción.

| Paquete | Descarga | RAM para todos los especialistas | Misma primera opción de token que Q8_0 |
|---|---:|---:|---:|
| UD-IQ4_XS | 94 GB | ~72 GB | 88,9% |
| UD-Q4_K_XL | 111 GB | ~88 GB | 93,1% |
| UD-Q5_K_XL | 158 GB | ~108 GB | 94,6% |
| UD-Q6_K_XL | 169 GB | ~118 GB | 94,6% |
| Q8_0 | 188 GB | ~136 GB | 100% |

Un token es un fragmento de texto. El porcentaje mide la concordancia en la primera opción de token, no una puntuación general de inteligencia.
IQ3_S marca 87,7% en esta comparación; Q8_0 es la referencia.

## Modo de poca RAM

Con 32 GB de RAM y una GPU de 24 GB, la documentación describe Q2_0, IQ2_XS y Coder. Con 32 GB de RAM y una GPU de 12–16 GB, describe Coder.
El setup mantiene en la RAM lo que no está en la tarjeta y lee los archivos según los necesita. Con una tarjeta pequeña, más especialistas vienen del SSD y el proceso se vuelve mucho más lento.
El setup elige este modo. **No existe el flag `--low-ram` en `strata launch`.**

## El disco no es memoria

SSD es almacenamiento; NVMe es una interfaz rápida de SSD. No confundas los 37,6 GB de memoria de Q2_0 con el tamaño de la descarga.
Los tres paquetes originales más pequeños requieren descargas de 66–76 GB, sin contar los archivos auxiliares; IQ3_S en el DGX Spark requiere una descarga de 84 GB. Unsloth llega a 188 GB.
Deja espacio adicional para la preparación y los archivos auxiliares; la documentación no fija un margen universal para el disco.

Descarga en un PC x86: para IQ3_S/IQ3_XXS, --plan muestra el tamaño de la descarga. MODELS.md indica 66–76 GB como rango conjunto de los tres paquetes originales más pequeños, sin fijar una cifra individual para IQ3_XXS. Los 84 GB de IQ3_S son una referencia del DGX Spark. Reserva espacio adicional para auxiliares y preparación.

Si la memoria compartida no se reconoce, usa `QT_UNIFICADA=1 bash ferramentas/qual_tamanho.sh` para contar la RAM una vez.

Fuentes: [docs-oficiais/MODELS.md](https://github.com/inematds/strata-no-seu-pc/blob/main/docs-oficiais/MODELS.md) (Pick by memory, Will it fit?, Unsloth), [docs-oficiais/INSTALL.md](https://github.com/inematds/strata-no-seu-pc/blob/main/docs-oficiais/INSTALL.md), [docs-oficiais/DGX_SPARK_LINUX.md](https://github.com/inematds/strata-no-seu-pc/blob/main/docs-oficiais/DGX_SPARK_LINUX.md) y [FATOS.md](https://github.com/inematds/strata-no-seu-pc/blob/main/FATOS.md). Son cifras medidas por el proyecto y su comunidad, no por nosotros.

Margen del kit para MemTotal (la memoria que ve el sistema, algo menor que la instalada): ≥30 corresponde a la categoría de 32 GB de la tabla; ≥46 a la de 48; ≥62 a la de 64; ≥94 a la de 96; ≥126 a la de 128. La categoría organiza las opciones; el margen usa la RAM leída. En Linux ARM con memoria unificada, 125 GB leídos pueden corresponder a un Spark de 128 GB: confirma el equipo.

Menos de 30 GB de RAM detectados — Por debajo del mínimo de la documentación (32 GB nominales con una GPU adecuada). No hay una recomendación automática segura. — Sumar VRAM no resuelve este mínimo.

30–43,9 GB de RAM detectados — Con una GPU de al menos 12 GB, Gyro-S o Coder; con una GPU de 24 GB, Q2_0/IQ2_XS también en el modo de poca RAM. Con una GPU de menos de 12 GB (p. ej., 40 GB de RAM + 8 GB de VRAM), no hay una recomendación automática segura. — Las lecturas del SSD son más lentas; compruebe la compatibilidad.

El script muestra las dos opciones de la categoría: Q2_0/IQ2_XS en 48 GB e IQ3_XXS/IQ3_S en 64 GB. Margen estimado = RAM leída − expertos − 10 GB. Si el margen es inferior a 3 GB: “cabe justo: prefiere el más pequeño o cierra programas”. En la categoría de 64 GB: IQ3_S con pocas cosas abiertas. El margen es una estimación, no la memoria libre medida.
